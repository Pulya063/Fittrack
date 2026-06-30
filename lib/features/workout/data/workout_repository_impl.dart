import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../domain/workout.dart';
import '../domain/workout_repository.dart';
import 'workout_dao.dart';

const _uuid = Uuid();

class WorkoutRepositoryImpl implements WorkoutRepository {
  final WorkoutDao _dao;
  final String _userId;

  WorkoutRepositoryImpl(this._dao, this._userId);

  // ---------------------------------------------------------
  // Mapping: LocalWorkout (drift row) <-> Workout (domain model)
  // ---------------------------------------------------------
  Workout _toDomain(LocalWorkout row) {
    return Workout(
      id: row.id,
      userId: row.userId,
      workoutTypeId: row.workoutTypeId,
      name: row.name,
      notes: row.notes,
      isFavorite: row.isFavorite,
      status: WorkoutStatusX.fromValue(row.status),
      startedAt: row.startedAt,
      endedAt: row.endedAt,
      durationSeconds: row.durationSeconds,
      distanceMeters: row.distanceMeters,
      calories: row.calories,
      avgSpeedMps: row.avgSpeedMps,
      avgPaceSecondsPerKm: row.avgPaceSecondsPerKm,
      elevationGainMeters: row.elevationGainMeters,
      hasRoute: row.hasRoute,
      updatedAt: row.updatedAt,
    );
  }

  WorkoutType _typeToDomain(LocalWorkoutType row) {
    return WorkoutType(
      id: row.id,
      label: row.label,
      metValue: row.metValue,
      supportsGps: row.supportsGps,
    );
  }

  WorkoutPhoto _photoToDomain(LocalWorkoutPhoto row) {
    return WorkoutPhoto(
      id: row.id,
      workoutId: row.workoutId,
      userId: row.userId,
      localPath: row.localPath,
      storagePath: row.storagePath,
      sortOrder: row.sortOrder,
      createdAt: row.createdAt,
      deletedAt: row.deletedAt,
      syncStatus: row.syncStatus.name,
    );
  }

  @override
  Stream<List<Workout>> watchWorkouts({
    String? searchText,
    String? workoutTypeId,
    bool favoritesOnly = false,
    DateTime? from,
    DateTime? to,
  }) {
    return _dao
        .watchWorkouts(
          userId: _userId,
          searchText: searchText,
          workoutTypeId: workoutTypeId,
          favoritesOnly: favoritesOnly,
          from: from,
          to: to,
        )
        .map((rows) => rows.map(_toDomain).toList());
  }

  @override
  Stream<Workout?> watchWorkout(String id) {
    return _dao.watchWorkout(id).map((row) => row == null ? null : _toDomain(row));
  }

  @override
  Future<List<WorkoutType>> getWorkoutTypes() async {
    final rows = await _dao.getWorkoutTypes();
    return rows.map(_typeToDomain).toList();
  }

  @override
  Stream<List<WorkoutPhoto>> watchWorkoutPhotos(String workoutId) {
    return _dao.watchWorkoutPhotos(workoutId).map(
          (rows) => rows.map(_photoToDomain).toList(),
        );
  }

  @override
  Future<void> addWorkoutPhoto(String workoutId, String localPath) async {
    final count = await _dao.getWorkoutPhotoCount(workoutId);
    final newPhoto = LocalWorkoutPhoto(
      id: _uuid.v4(),
      workoutId: workoutId,
      userId: _userId,
      localPath: localPath,
      storagePath: null,
      sortOrder: count,
      createdAt: DateTime.now(),
      deletedAt: null,
      syncStatus: SyncStatus.pending,
    );
    await _dao.insertWorkoutPhoto(newPhoto);
  }

  @override
  Future<void> removeWorkoutPhoto(String photoId) async {
    await _dao.softDeleteWorkoutPhoto(photoId);
  }

  /// Calorie estimate: MET formula, calories = MET * weight_kg * hours.
  /// We don't have the user's weight wired in yet (that lives on
  /// the profile, not built in this slice), so default to a
  /// population-average 70kg until profile data is available —
  /// this keeps the dashboard from showing nothing while remaining
  /// honestly approximate. Revisit once profile.weight_kg exists.
  double _estimateCalories({
    required double metValue,
    required Duration duration,
    double assumedWeightKg = 70,
  }) {
    final hours = duration.inSeconds / 3600;
    return metValue * assumedWeightKg * hours;
  }

  @override
  Future<String> createWorkout({
    required String workoutTypeId,
    required DateTime startedAt,
    required DateTime endedAt,
    String? name,
    String? notes,
    double? distanceMeters,
    double? calories,
  }) async {
    final id = _uuid.v4();
    final duration = endedAt.difference(startedAt);

    double? finalCalories = calories;
    if (finalCalories == null) {
      final types = await _dao.getWorkoutTypes();
      LocalWorkoutType? type;
      for (final t in types) {
        if (t.id == workoutTypeId) {
          type = t;
          break;
        }
      }
      if (type != null) {
        finalCalories = _estimateCalories(metValue: type.metValue, duration: duration);
      }
    }

    double? avgSpeed;
    if (distanceMeters != null && duration.inSeconds > 0) {
      avgSpeed = distanceMeters / duration.inSeconds;
    }
    double? avgPace;
    if (distanceMeters != null && distanceMeters > 0) {
      avgPace = duration.inSeconds / (distanceMeters / 1000);
    }

    final now = DateTime.now();
    await _dao.insertWorkout(
      LocalWorkout(
        id: id,
        userId: _userId,
        workoutTypeId: workoutTypeId,
        name: name,
        notes: notes,
        isFavorite: false,
        status: WorkoutStatus.completed.value,
        startedAt: startedAt,
        endedAt: endedAt,
        durationSeconds: duration.inSeconds,
        distanceMeters: distanceMeters,
        calories: finalCalories,
        avgSpeedMps: avgSpeed,
        avgPaceSecondsPerKm: avgPace,
        elevationGainMeters: null,
        hasRoute: false,
        updatedAt: now,
        deletedAt: null,
        syncStatus: SyncStatus.pending,
      ),
    );
    return id;
  }

  @override
  Future<void> updateWorkout(
    String id, {
    String? name,
    String? notes,
    String? workoutTypeId,
    DateTime? startedAt,
    DateTime? endedAt,
    double? distanceMeters,
    double? calories,
  }) async {
    final existing = await _dao.getWorkout(id);
    if (existing == null) {
      throw ArgumentError('Workout $id not found locally');
    }

    final newStartedAt = startedAt ?? existing.startedAt;
    final newEndedAt = endedAt ?? existing.endedAt;
    int? durationSeconds = existing.durationSeconds;
    if (newEndedAt != null) {
      durationSeconds = newEndedAt.difference(newStartedAt).inSeconds;
    }

    await _dao.updateWorkoutRow(
      id,
      LocalWorkoutsCompanion(
        name: name != null ? Value(name) : const Value.absent(),
        notes: notes != null ? Value(notes) : const Value.absent(),
        workoutTypeId:
            workoutTypeId != null ? Value(workoutTypeId) : const Value.absent(),
        startedAt: startedAt != null ? Value(startedAt) : const Value.absent(),
        endedAt: endedAt != null ? Value(endedAt) : const Value.absent(),
        durationSeconds: Value(durationSeconds),
        distanceMeters:
            distanceMeters != null ? Value(distanceMeters) : const Value.absent(),
        calories: calories != null ? Value(calories) : const Value.absent(),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value(SyncStatus.pending),
      ),
    );
  }

  @override
  Future<void> setFavorite(String id, bool isFavorite) async {
    await _dao.updateWorkoutRow(
      id,
      LocalWorkoutsCompanion(
        isFavorite: Value(isFavorite),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value(SyncStatus.pending),
      ),
    );
  }

  @override
  Future<void> deleteWorkout(String id) async {
    await _dao.softDeleteWorkout(id);
  }

  @override
  Future<String> duplicateWorkout(String id) async {
    final source = await _dao.getWorkout(id);
    if (source == null) {
      throw ArgumentError('Workout $id not found locally');
    }

    final newId = _uuid.v4();
    final now = DateTime.now();
    await _dao.insertWorkout(
      LocalWorkout(
        id: newId,
        userId: _userId,
        workoutTypeId: source.workoutTypeId,
        name: source.name == null ? null : '${source.name} (copy)',
        notes: source.notes,
        isFavorite: false,
        status: WorkoutStatus.completed.value,
        startedAt: now,
        endedAt: now,
        durationSeconds: source.durationSeconds,
        distanceMeters: source.distanceMeters,
        calories: source.calories,
        avgSpeedMps: source.avgSpeedMps,
        avgPaceSecondsPerKm: source.avgPaceSecondsPerKm,
        elevationGainMeters: source.elevationGainMeters,
        hasRoute: false, // duplicating a route-based workout doesn't copy GPS points
        updatedAt: now,
        deletedAt: null,
        syncStatus: SyncStatus.pending,
      ),
    );
    return newId;
  }
}
