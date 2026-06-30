import 'package:equatable/equatable.dart';

enum WorkoutStatus { inProgress, paused, completed, discarded }

extension WorkoutStatusX on WorkoutStatus {
  String get value => switch (this) {
        WorkoutStatus.inProgress => 'in_progress',
        WorkoutStatus.paused => 'paused',
        WorkoutStatus.completed => 'completed',
        WorkoutStatus.discarded => 'discarded',
      };

  static WorkoutStatus fromValue(String value) => switch (value) {
        'in_progress' => WorkoutStatus.inProgress,
        'paused' => WorkoutStatus.paused,
        'discarded' => WorkoutStatus.discarded,
        _ => WorkoutStatus.completed,
      };
}

/// A workout type, sourced from the `workout_types` lookup table
/// (seeded server-side, cached locally). Carrying [metValue] here
/// means calorie estimation logic lives in one place rather than
/// being duplicated wherever a calorie needs computing.
class WorkoutType extends Equatable {
  final String id;
  final String label;
  final double metValue;
  final bool supportsGps;

  const WorkoutType({
    required this.id,
    required this.label,
    required this.metValue,
    required this.supportsGps,
  });

  @override
  List<Object?> get props => [id, label, metValue, supportsGps];
}

class WorkoutPhoto extends Equatable {
  final String id;
  final String workoutId;
  final String userId;
  final String? localPath;
  final String? storagePath;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime? deletedAt;
  final String syncStatus;

  const WorkoutPhoto({
    required this.id,
    required this.workoutId,
    required this.userId,
    this.localPath,
    this.storagePath,
    required this.sortOrder,
    required this.createdAt,
    this.deletedAt,
    required this.syncStatus,
  });

  @override
  List<Object?> get props => [
        id,
        workoutId,
        userId,
        localPath,
        storagePath,
        sortOrder,
        createdAt,
        deletedAt,
        syncStatus,
      ];
}

/// Core workout entity used throughout the app — UI, repositories,
/// stats calculations all speak this type. Never expose drift's
/// generated `LocalWorkout` row class or Supabase's raw JSON map
/// outside their respective data-layer files.
class Workout extends Equatable {
  final String id;
  final String userId;
  final String workoutTypeId;

  final String? name;
  final String? notes;
  final bool isFavorite;
  final WorkoutStatus status;

  final DateTime startedAt;
  final DateTime? endedAt;
  final int? durationSeconds;

  final double? distanceMeters;
  final double? calories;
  final double? avgSpeedMps;
  final double? avgPaceSecondsPerKm;
  final double? elevationGainMeters;

  final bool hasRoute;
  final DateTime updatedAt;

  const Workout({
    required this.id,
    required this.userId,
    required this.workoutTypeId,
    this.name,
    this.notes,
    this.isFavorite = false,
    this.status = WorkoutStatus.completed,
    required this.startedAt,
    this.endedAt,
    this.durationSeconds,
    this.distanceMeters,
    this.calories,
    this.avgSpeedMps,
    this.avgPaceSecondsPerKm,
    this.elevationGainMeters,
    this.hasRoute = false,
    required this.updatedAt,
  });

  Workout copyWith({
    String? name,
    String? notes,
    bool? isFavorite,
    WorkoutStatus? status,
    DateTime? endedAt,
    int? durationSeconds,
    double? distanceMeters,
    double? calories,
    double? avgSpeedMps,
    double? avgPaceSecondsPerKm,
    double? elevationGainMeters,
    bool? hasRoute,
    DateTime? updatedAt,
  }) {
    return Workout(
      id: id,
      userId: userId,
      workoutTypeId: workoutTypeId,
      name: name ?? this.name,
      notes: notes ?? this.notes,
      isFavorite: isFavorite ?? this.isFavorite,
      status: status ?? this.status,
      startedAt: startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      calories: calories ?? this.calories,
      avgSpeedMps: avgSpeedMps ?? this.avgSpeedMps,
      avgPaceSecondsPerKm: avgPaceSecondsPerKm ?? this.avgPaceSecondsPerKm,
      elevationGainMeters: elevationGainMeters ?? this.elevationGainMeters,
      hasRoute: hasRoute ?? this.hasRoute,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        workoutTypeId,
        name,
        notes,
        isFavorite,
        status,
        startedAt,
        endedAt,
        durationSeconds,
        distanceMeters,
        calories,
        avgSpeedMps,
        avgPaceSecondsPerKm,
        elevationGainMeters,
        hasRoute,
        updatedAt,
      ];
}
