import 'package:drift/drift.dart';

import '../../features/workout/data/workout_dao.dart';
import '../../features/profile/data/profile_dao.dart';
import '../sync/sync_queue_dao.dart';

part 'app_database.g.dart';

// ============================================================
// Local (drift/SQLite) schema — offline source of truth.
//
// Design principles:
// - Every syncable table mirrors its Supabase counterpart's
//   columns, PLUS local-only sync bookkeeping:
//     * syncStatus: synced | pending | pendingDelete
//     * localUpdatedAt: when this row last changed on-device
//   The app ALWAYS writes here first, then the sync engine
//   pushes to Supabase asynchronously. The UI never waits on
//   network.
// - Primary keys are client-generated UUIDs (text), matching
//   the `uuid_generate_v4()` default on the server tables, so
//   a row created offline never needs an ID remapped later.
// - We do NOT mirror Row Level Security here — locally there's
//   only ever one user's data (the logged-in user), enforced by
//   only ever querying/writing the locally cached session's data.
// ============================================================

enum SyncStatus { synced, pending, pendingDelete }

class SyncStatusConverter extends TypeConverter<SyncStatus, String> {
  const SyncStatusConverter();

  @override
  SyncStatus fromSql(String fromDb) => SyncStatus.values.byName(fromDb);

  @override
  String toSql(SyncStatus value) => value.name;
}

// ---------------------------------------------------------
// Profile (single row — the logged-in user's cached profile)
// ---------------------------------------------------------
class LocalProfiles extends Table {
  TextColumn get id => text()(); // == auth user id
  TextColumn get displayName => text().nullable()();
  TextColumn get avatarUrl => text().nullable()();
  RealColumn get weightKg => real().nullable()();
  TextColumn get units => text().withDefault(const Constant('metric'))();
  TextColumn get theme => text().withDefault(const Constant('system'))();
  TextColumn get language => text().withDefault(const Constant('en'))();
  DateTimeColumn get updatedAt => dateTime()();

  TextColumn get syncStatus =>
      text().map(const SyncStatusConverter()).withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------
// Workout types — read-only reference data, seeded once,
// synced down from Supabase but never synced up.
// ---------------------------------------------------------
class LocalWorkoutTypes extends Table {
  TextColumn get id => text()();
  TextColumn get label => text()();
  RealColumn get metValue => real()();
  BoolColumn get supportsGps => boolean().withDefault(const Constant(true))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------
// Workouts
// ---------------------------------------------------------
class LocalWorkouts extends Table {
  TextColumn get id => text()(); // client-generated UUID, == server id
  TextColumn get userId => text()();
  TextColumn get workoutTypeId => text()();

  TextColumn get name => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();

  // 'in_progress' | 'paused' | 'completed' | 'discarded'
  TextColumn get status => text().withDefault(const Constant('completed'))();

  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  IntColumn get durationSeconds => integer().nullable()();

  RealColumn get distanceMeters => real().nullable()();
  RealColumn get calories => real().nullable()();
  RealColumn get avgSpeedMps => real().nullable()();
  RealColumn get avgPaceSecondsPerKm => real().nullable()();
  RealColumn get elevationGainMeters => real().nullable()();

  BoolColumn get hasRoute => boolean().withDefault(const Constant(false))();

  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get syncStatus =>
      text().map(const SyncStatusConverter()).withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------
// Route points
// ---------------------------------------------------------
// NOTE: unlike the server (PostGIS `geography`), we store plain
// lat/lng columns locally — no geo extension needed on-device,
// and it keeps drift's generated code simple. Conversion to/from
// PostGIS `POINT` happens in the sync layer.
class LocalRoutePoints extends Table {
  IntColumn get localId => integer().autoIncrement()(); // local-only rowid
  TextColumn get workoutId => text()();
  TextColumn get userId => text()();

  IntColumn get sequenceIndex => integer()();
  DateTimeColumn get recordedAt => dateTime()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get altitudeMeters => real().nullable()();
  RealColumn get accuracyMeters => real().nullable()();
  RealColumn get speedMps => real().nullable()();

  TextColumn get syncStatus =>
      text().map(const SyncStatusConverter()).withDefault(const Constant('pending'))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {workoutId, sequenceIndex},
      ];
}

// ---------------------------------------------------------
// Workout photos
// ---------------------------------------------------------
// `localPath` holds the on-device file path immediately after
// capture (works fully offline). `storagePath` is filled in once
// the sync engine has uploaded the file to Supabase Storage.
class LocalWorkoutPhotos extends Table {
  TextColumn get id => text()();
  TextColumn get workoutId => text()();
  TextColumn get userId => text()();
  TextColumn get localPath => text().nullable()();
  TextColumn get storagePath => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get syncStatus =>
      text().map(const SyncStatusConverter()).withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------
// Goals
// ---------------------------------------------------------
class LocalGoals extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get goalType => text()();
  RealColumn get targetValue => real()();
  DateTimeColumn get effectiveFrom => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get syncStatus =>
      text().map(const SyncStatusConverter()).withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------
// Daily step counts
// ---------------------------------------------------------
class LocalDailySteps extends Table {
  TextColumn get userId => text()();
  DateTimeColumn get day => dateTime()(); // stored at midnight, local date
  IntColumn get steps => integer().withDefault(const Constant(0))();
  TextColumn get source => text().withDefault(const Constant('pedometer'))();
  RealColumn get estimatedCalories => real().nullable()();
  RealColumn get estimatedDistanceMeters => real().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  TextColumn get syncStatus =>
      text().map(const SyncStatusConverter()).withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {userId, day};
}

// ---------------------------------------------------------
// Sync queue — append-only log of pending mutations.
// ---------------------------------------------------------
// Why a separate queue table rather than just scanning every
// table for syncStatus == pending: ordering. Mutations must be
// pushed in the order they happened (e.g. create workout, THEN
// its route points, THEN mark it completed) or the server will
// briefly see inconsistent state / FK violations on a slow link.
class SyncQueueEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityTable => text()(); // e.g. 'workouts'
  TextColumn get entityId => text()();
  TextColumn get operation => text()(); // 'upsert' | 'delete'
  DateTimeColumn get queuedAt => dateTime()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
}

@DriftDatabase(
  tables: [
    LocalProfiles,
    LocalWorkoutTypes,
    LocalWorkouts,
    LocalRoutePoints,
    LocalWorkoutPhotos,
    LocalGoals,
    LocalDailySteps,
    SyncQueueEntries,
  ],
  daos: [ProfileDao, WorkoutDao, SyncQueueDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;
}
