import 'workout.dart';

/// What the rest of the app can do with workouts, with no
/// reference to *how* (drift locally, Supabase remotely, sync
/// queue in between). The implementation lives in
/// `data/workout_repository_impl.dart`.
abstract class WorkoutRepository {
  /// Live stream of the current user's workouts (excludes
  /// soft-deleted rows), newest first. UI watches this directly —
  /// no manual refresh needed after create/edit/delete since
  /// drift's stream queries emit automatically on local writes.
  Stream<List<Workout>> watchWorkouts({
    String? searchText,
    String? workoutTypeId,
    bool favoritesOnly = false,
    DateTime? from,
    DateTime? to,
  });

  Stream<Workout?> watchWorkout(String id);

  Future<List<WorkoutType>> getWorkoutTypes();

  /// Creates a new completed (manually-logged) workout. Returns
  /// the created workout's id immediately — the write is local
  /// and synchronous from the UI's perspective; sync to Supabase
  /// happens in the background via the sync queue.
  Future<String> createWorkout({
    required String workoutTypeId,
    required DateTime startedAt,
    required DateTime endedAt,
    String? name,
    String? notes,
    double? distanceMeters,
    double? calories,
  });

  Future<void> addWorkoutPhoto(String workoutId, String localPath);

  Future<void> removeWorkoutPhoto(String photoId);

  Stream<List<WorkoutPhoto>> watchWorkoutPhotos(String workoutId);

  Future<void> updateWorkout(
    String id, {
    String? name,
    String? notes,
    String? workoutTypeId,
    DateTime? startedAt,
    DateTime? endedAt,
    double? distanceMeters,
    double? calories,
  });

  Future<void> setFavorite(String id, bool isFavorite);

  /// Soft-deletes locally (so the row stays around long enough to
  /// sync the delete to the server) and enqueues a delete sync op.
  Future<void> deleteWorkout(String id);

  /// Creates a new workout that's a copy of [id]: same type, name
  /// (suffixed), notes, and metrics, but a fresh id/timestamps and
  /// status reset to completed (a duplicate is a template for a
  /// new session, not a re-run of the old one in progress).
  Future<String> duplicateWorkout(String id);
}
