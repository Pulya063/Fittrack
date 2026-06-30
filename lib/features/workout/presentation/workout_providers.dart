import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/core_providers.dart';
import '../../../core/sync/sync_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../domain/workout.dart';
import '../domain/workout_repository.dart';
import '../data/workout_repository_impl.dart';

/// Builds a [WorkoutRepository] scoped to the current user.
///
/// Depends on [authStateProvider] rather than reading
/// `Supabase.instance.client.auth.currentUser` directly — if
/// there's no authenticated user yet, this provider throws, and
/// any UI watching it will naturally show a loading/error state
/// instead of silently querying for a null user id.
final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  final authState = ref.watch(authStateProvider).valueOrNull;
  final userId = authState?.userId;
  if (userId == null) {
    throw StateError('workoutRepositoryProvider read before user is authenticated');
  }
  final db = ref.watch(appDatabaseProvider);
  return WorkoutRepositoryImpl(db.workoutDao, userId);
}, name: 'workoutRepositoryProvider');

/// Thin wrapper around [WorkoutRepository] that nudges the sync
/// trigger after every mutating call.
///
/// Why not put this inside [WorkoutRepositoryImpl] itself: the
/// repository is the domain-level abstraction and deliberately
/// knows nothing about sync internals (see workout_repository.dart's
/// docs) — keeping that boundary means the repository stays
/// trivially testable without a sync engine in the picture. UI
/// code should call mutations through this facade rather than
/// `workoutRepositoryProvider` directly, so a write reaches the
/// server promptly instead of waiting for the next periodic sync
/// tick (see SyncTrigger.triggerSoon's debounce).
class SyncAwareWorkoutActions {
  final WorkoutRepository _repo;
  final void Function() _nudgeSync;

  SyncAwareWorkoutActions(this._repo, this._nudgeSync);

  Future<String> createWorkout({
    required String workoutTypeId,
    required DateTime startedAt,
    required DateTime endedAt,
    String? name,
    String? notes,
    double? distanceMeters,
    double? calories,
  }) async {
    final id = await _repo.createWorkout(
      workoutTypeId: workoutTypeId,
      startedAt: startedAt,
      endedAt: endedAt,
      name: name,
      notes: notes,
      distanceMeters: distanceMeters,
      calories: calories,
    );
    _nudgeSync();
    return id;
  }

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
    await _repo.updateWorkout(
      id,
      name: name,
      notes: notes,
      workoutTypeId: workoutTypeId,
      startedAt: startedAt,
      endedAt: endedAt,
      distanceMeters: distanceMeters,
      calories: calories,
    );
    _nudgeSync();
  }

  Future<void> setFavorite(String id, bool isFavorite) async {
    await _repo.setFavorite(id, isFavorite);
    _nudgeSync();
  }

  Future<void> deleteWorkout(String id) async {
    await _repo.deleteWorkout(id);
    _nudgeSync();
  }

  Future<void> addWorkoutPhoto(String workoutId, String localPath) async {
    await _repo.addWorkoutPhoto(workoutId, localPath);
    _nudgeSync();
  }

  Future<void> removeWorkoutPhoto(String photoId) async {
    await _repo.removeWorkoutPhoto(photoId);
    _nudgeSync();
  }

  Future<String> duplicateWorkout(String id) async {
    final newId = await _repo.duplicateWorkout(id);
    _nudgeSync();
    return newId;
  }
}

final workoutActionsProvider = Provider<SyncAwareWorkoutActions>((ref) {
  final repo = ref.watch(workoutRepositoryProvider);
  final trigger = ref.watch(syncTriggerProvider);
  return SyncAwareWorkoutActions(repo, trigger.triggerSoon);
}, name: 'workoutActionsProvider');

/// Filter/search state for the workout list screen. Kept as a
/// small immutable value class + a single provider rather than
/// several independent providers, since the filters are always
/// read together when constructing the underlying SQL query.
class WorkoutListFilter {
  final String? searchText;
  final String? workoutTypeId;
  final bool favoritesOnly;
  final DateTime? from;
  final DateTime? to;

  const WorkoutListFilter({
    this.searchText,
    this.workoutTypeId,
    this.favoritesOnly = false,
    this.from,
    this.to,
  });

  WorkoutListFilter copyWith({
    String? searchText,
    String? workoutTypeId,
    bool? favoritesOnly,
    DateTime? from,
    DateTime? to,
    bool clearWorkoutTypeId = false,
    bool clearDateRange = false,
  }) {
    return WorkoutListFilter(
      searchText: searchText ?? this.searchText,
      workoutTypeId: clearWorkoutTypeId ? null : (workoutTypeId ?? this.workoutTypeId),
      favoritesOnly: favoritesOnly ?? this.favoritesOnly,
      from: clearDateRange ? null : (from ?? this.from),
      to: clearDateRange ? null : (to ?? this.to),
    );
  }
}

class WorkoutListFilterNotifier extends Notifier<WorkoutListFilter> {
  @override
  WorkoutListFilter build() => const WorkoutListFilter();

  void setSearchText(String? text) => state = state.copyWith(searchText: text);
  void setWorkoutType(String? typeId) =>
      state = state.copyWith(workoutTypeId: typeId, clearWorkoutTypeId: typeId == null);
  void setFavoritesOnly(bool value) => state = state.copyWith(favoritesOnly: value);
  void setDateRange(DateTime? from, DateTime? to) =>
      state = state.copyWith(from: from, to: to, clearDateRange: from == null && to == null);
  void clear() => state = const WorkoutListFilter();
}

final workoutListFilterProvider =
    NotifierProvider<WorkoutListFilterNotifier, WorkoutListFilter>(
  WorkoutListFilterNotifier.new,
  name: 'workoutListFilterProvider',
);

/// The reactive workout list, re-queried whenever filters change
/// (Riverpod automatically rebuilds this when
/// `workoutListFilterProvider` changes) and automatically updated
/// whenever the underlying drift table changes (the repository's
/// `watchWorkouts` is a drift stream query under the hood).
final workoutListProvider = StreamProvider<List<Workout>>((ref) {
  final repo = ref.watch(workoutRepositoryProvider);
  final filter = ref.watch(workoutListFilterProvider);
  return repo.watchWorkouts(
    searchText: filter.searchText,
    workoutTypeId: filter.workoutTypeId,
    favoritesOnly: filter.favoritesOnly,
    from: filter.from,
    to: filter.to,
  );
}, name: 'workoutListProvider');

final workoutDetailProvider = StreamProvider.family<Workout?, String>((ref, id) {
  final repo = ref.watch(workoutRepositoryProvider);
  return repo.watchWorkout(id);
}, name: 'workoutDetailProvider');

final workoutPhotosProvider = StreamProvider.family<List<WorkoutPhoto>, String>((ref, workoutId) {
  final repo = ref.watch(workoutRepositoryProvider);
  return repo.watchWorkoutPhotos(workoutId);
}, name: 'workoutPhotosProvider');

final workoutTypesProvider = FutureProvider<List<WorkoutType>>((ref) async {
  await ref.watch(localSeedReadyProvider.future);
  final repo = ref.watch(workoutRepositoryProvider);
  return repo.getWorkoutTypes();
}, name: 'workoutTypesProvider');
