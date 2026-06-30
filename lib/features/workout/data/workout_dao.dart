import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

part 'workout_dao.g.dart';

/// All local SQLite access for workouts lives here. Nothing
/// outside the `data/` layer should import drift types directly —
/// `WorkoutRepositoryImpl` is the only consumer of this DAO, and
/// it translates `LocalWorkout` rows into the plain `Workout`
/// domain model before handing anything to the rest of the app.
@DriftAccessor(tables: [LocalWorkouts, LocalWorkoutTypes, LocalWorkoutPhotos, SyncQueueEntries])
class WorkoutDao extends DatabaseAccessor<AppDatabase> with _$WorkoutDaoMixin {
  WorkoutDao(super.db);

  /// Reactive query: emits a new list whenever any matching row
  /// changes. Filtering happens in SQL, not in Dart after the
  /// fact, so this stays efficient as workout history grows into
  /// the thousands of rows.
  Stream<List<LocalWorkout>> watchWorkouts({
    required String userId,
    String? searchText,
    String? workoutTypeId,
    bool favoritesOnly = false,
    DateTime? from,
    DateTime? to,
  }) {
    final query = select(localWorkouts)
      ..where((w) => w.userId.equals(userId) & w.deletedAt.isNull());

    if (searchText != null && searchText.trim().isNotEmpty) {
      final pattern = '%${searchText.trim()}%';
      query.where((w) => w.name.like(pattern) | w.notes.like(pattern));
    }
    if (workoutTypeId != null) {
      query.where((w) => w.workoutTypeId.equals(workoutTypeId));
    }
    if (favoritesOnly) {
      query.where((w) => w.isFavorite.equals(true));
    }
    if (from != null) {
      query.where((w) => w.startedAt.isBiggerOrEqualValue(from));
    }
    if (to != null) {
      query.where((w) => w.startedAt.isSmallerOrEqualValue(to));
    }

    query.orderBy([(w) => OrderingTerm.desc(w.startedAt)]);

    return query.watch();
  }

  Stream<LocalWorkout?> watchWorkout(String id) {
    return (select(localWorkouts)..where((w) => w.id.equals(id)))
        .watchSingleOrNull();
  }

  Future<LocalWorkout?> getWorkout(String id) {
    return (select(localWorkouts)..where((w) => w.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<LocalWorkoutType>> getWorkoutTypes() {
    return (select(localWorkoutTypes)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  /// Inserts a workout row AND its sync-queue entry in one
  /// transaction, so we never end up with a workout that exists
  /// locally but was never queued to sync (or vice versa) if the
  /// app crashes mid-write.
  Future<void> insertWorkout(LocalWorkout workout) async {
    await transaction(() async {
      await into(localWorkouts).insert(workout);
      await into(syncQueueEntries).insert(
        SyncQueueEntriesCompanion.insert(
          entityTable: 'workouts',
          entityId: workout.id,
          operation: 'upsert',
          queuedAt: DateTime.now(),
        ),
      );
    });
  }

  Future<void> updateWorkoutRow(String id, LocalWorkoutsCompanion companion) async {
    await transaction(() async {
      await (update(localWorkouts)..where((w) => w.id.equals(id))).write(companion);
      await into(syncQueueEntries).insert(
        SyncQueueEntriesCompanion.insert(
          entityTable: 'workouts',
          entityId: id,
          operation: 'upsert',
          queuedAt: DateTime.now(),
        ),
      );
    });
  }

  /// Soft-delete: set deletedAt + mark pendingDelete, rather than
  /// an actual SQL DELETE. The row needs to survive locally until
  /// the sync engine confirms the server has processed the delete
  /// (see core/sync — built separately). A hard local delete before
  /// that point would mean a flaky connection drops the delete
  /// entirely with no record it was ever supposed to happen.
  Future<void> softDeleteWorkout(String id) async {
    await transaction(() async {
      await (update(localWorkouts)..where((w) => w.id.equals(id))).write(
        LocalWorkoutsCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pendingDelete),
          updatedAt: Value(DateTime.now()),
        ),
      );
      await into(syncQueueEntries).insert(
        SyncQueueEntriesCompanion.insert(
          entityTable: 'workouts',
          entityId: id,
          operation: 'delete',
          queuedAt: DateTime.now(),
        ),
      );
    });
  }

  Stream<List<LocalWorkoutPhoto>> watchWorkoutPhotos(String workoutId) {
    final query = (select(attachedDatabase.localWorkoutPhotos)
          ..where((p) => p.workoutId.equals(workoutId) & p.deletedAt.isNull())
          ..orderBy([(p) => OrderingTerm.asc(p.sortOrder)]))
        .watch();
    return query;
  }

  Future<int> getWorkoutPhotoCount(String workoutId) {
    return (select(attachedDatabase.localWorkoutPhotos)
          ..where((p) => p.workoutId.equals(workoutId) & p.deletedAt.isNull()))
        .get()
        .then((rows) => rows.length);
  }

  Future<void> insertWorkoutPhoto(LocalWorkoutPhoto photo) async {
    await transaction(() async {
      await into(attachedDatabase.localWorkoutPhotos).insert(photo);
      await into(syncQueueEntries).insert(
        SyncQueueEntriesCompanion.insert(
          entityTable: 'workout_photos',
          entityId: photo.id,
          operation: 'upsert',
          queuedAt: DateTime.now(),
        ),
      );
    });
  }

  Future<void> softDeleteWorkoutPhoto(String photoId) async {
    await transaction(() async {
      await (update(localWorkoutPhotos)..where((p) => p.id.equals(photoId))).write(
        LocalWorkoutPhotosCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pendingDelete),
        ),
      );
      await into(syncQueueEntries).insert(
        SyncQueueEntriesCompanion.insert(
          entityTable: 'workout_photos',
          entityId: photoId,
          operation: 'delete',
          queuedAt: DateTime.now(),
        ),
      );
    });
  }
}
