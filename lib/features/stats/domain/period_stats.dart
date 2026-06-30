import 'package:equatable/equatable.dart';

import '../../workout/domain/workout.dart';

/// Aggregated stats over a period (today, this week, ...).
/// Deliberately just the numbers a dashboard needs — full
/// statistics (by-type breakdowns, longest workout, most active
/// day, etc. per the spec's Statistics section) get their own
/// richer model later; this one stays minimal on purpose.
class PeriodStats extends Equatable {
  final int workoutCount;
  final int totalDurationSeconds;
  final double totalDistanceMeters;
  final double totalCalories;

  const PeriodStats({
    this.workoutCount = 0,
    this.totalDurationSeconds = 0,
    this.totalDistanceMeters = 0,
    this.totalCalories = 0,
  });

  static const empty = PeriodStats();

  @override
  List<Object?> get props =>
      [workoutCount, totalDurationSeconds, totalDistanceMeters, totalCalories];
}

/// Pure function: given a list of workouts and a time window,
/// computes totals. Kept as a free function (not a method on a
/// repository) so it's trivially unit-testable with plain lists —
/// no database, no mocking, just data in and data out.
///
/// Only counts `completed` workouts — an in-progress or discarded
/// workout shouldn't count toward today's calorie total.
PeriodStats computePeriodStats({
  required List<Workout> workouts,
  required DateTime from,
  required DateTime to,
}) {
  var count = 0;
  var durationSeconds = 0;
  var distanceMeters = 0.0;
  var calories = 0.0;

  for (final w in workouts) {
    if (w.status != WorkoutStatus.completed) continue;
    if (w.startedAt.isBefore(from) || !w.startedAt.isBefore(to)) continue;

    count += 1;
    durationSeconds += w.durationSeconds ?? 0;
    distanceMeters += w.distanceMeters ?? 0;
    calories += w.calories ?? 0;
  }

  return PeriodStats(
    workoutCount: count,
    totalDurationSeconds: durationSeconds,
    totalDistanceMeters: distanceMeters,
    totalCalories: calories,
  );
}

/// Start-of-day in the device's local timezone. Stats are
/// "today"/"this week" relative to the user, not UTC — a workout
/// logged at 11pm shouldn't fall into "yesterday" just because UTC
/// has already rolled over.
DateTime startOfDay(DateTime date) => DateTime(date.year, date.month, date.day);

/// Start of the current week, Monday as day 1 (ISO-ish convention).
/// Spec calls for a "weekly summary" without specifying which day
/// a week starts on — Monday is the more common convention
/// outside the US; revisit if the user base skews US/Sunday-start
/// and this should become a user setting instead of a constant.
DateTime startOfWeek(DateTime date) {
  final dayStart = startOfDay(date);
  return dayStart.subtract(Duration(days: dayStart.weekday - DateTime.monday));
}
