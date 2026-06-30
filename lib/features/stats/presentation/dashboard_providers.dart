import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../workout/domain/workout.dart';
import '../../workout/presentation/workout_providers.dart';
import '../domain/period_stats.dart';

/// All dashboard stats derive from the SAME underlying workout
/// stream (`watchWorkouts` with no filters) rather than each stat
/// running its own separate DB query. This means today's stats,
/// this week's stats, and the recent-workouts list all update
/// together, in lockstep, off one reactive source — exactly the
/// behavior you want for a dashboard that's supposed to refresh
/// automatically per the spec.
final _allWorkoutsProvider = StreamProvider<List<Workout>>((ref) {
  final repo = ref.watch(workoutRepositoryProvider);
  return repo.watchWorkouts();
}, name: 'allWorkoutsProvider');

final todayStatsProvider = Provider<PeriodStats>((ref) {
  final workoutsAsync = ref.watch(_allWorkoutsProvider);
  final workouts = workoutsAsync.valueOrNull;
  if (workouts == null) return PeriodStats.empty;

  final now = DateTime.now();
  final from = startOfDay(now);
  final to = from.add(const Duration(days: 1));
  return computePeriodStats(workouts: workouts, from: from, to: to);
}, name: 'todayStatsProvider');

final weekStatsProvider = Provider<PeriodStats>((ref) {
  final workoutsAsync = ref.watch(_allWorkoutsProvider);
  final workouts = workoutsAsync.valueOrNull;
  if (workouts == null) return PeriodStats.empty;

  final now = DateTime.now();
  final from = startOfWeek(now);
  final to = from.add(const Duration(days: 7));
  return computePeriodStats(workouts: workouts, from: from, to: to);
}, name: 'weekStatsProvider');

/// Most recent workouts for the dashboard's "Recent workouts" list.
/// Capped client-side rather than via a separate narrower DB query
/// — reuses `_allWorkoutsProvider`'s already-sorted (newest first)
/// stream rather than issuing another query for what's effectively
/// the same data with a LIMIT.
final recentWorkoutsProvider = Provider<List<Workout>>((ref) {
  final workoutsAsync = ref.watch(_allWorkoutsProvider);
  final workouts = workoutsAsync.valueOrNull ?? const [];
  return workouts.take(5).toList();
}, name: 'recentWorkoutsProvider');

/// Whether the underlying workout stream has loaded at least once.
/// The dashboard uses this to distinguish "loading" from
/// "loaded and genuinely zero workouts" — both look like empty
/// PeriodStats otherwise, but should render differently (spinner
/// vs. "no workouts yet" messaging).
final dashboardDataReadyProvider = Provider<bool>((ref) {
  return ref.watch(_allWorkoutsProvider).hasValue;
}, name: 'dashboardDataReadyProvider');
