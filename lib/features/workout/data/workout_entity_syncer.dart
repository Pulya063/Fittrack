import 'package:supabase_flutter/supabase_flutter.dart' as supa;

import '../../../core/sync/entity_syncer.dart';
import '../../../core/database/app_database.dart';
import 'workout_dao.dart';

/// Pushes/pulls the `workouts` table between local drift storage
/// and Supabase's `public.workouts` table.
///
/// Supabase's PostgREST client speaks raw JSON with the database's
/// actual (snake_case) column names — there's no automatic
/// camelCase<->snake_case translation like some ORMs do — so the
/// maps built here use snake_case keys deliberately, matching
/// `supabase/001_core_schema.sql` exactly.
class WorkoutEntitySyncer implements EntitySyncer {
  final supa.SupabaseClient _client;
  final WorkoutDao _dao;
  final AppDatabase _db;
  final String _userId;

  WorkoutEntitySyncer(this._client, this._dao, this._db, this._userId);

  @override
  String get tableName => 'workouts';

  Map<String, dynamic> _toSupabaseRow(LocalWorkout w) {
    return {
      'id': w.id,
      'user_id': w.userId,
      'workout_type_id': w.workoutTypeId,
      'name': w.name,
      'notes': w.notes,
      'is_favorite': w.isFavorite,
      'status': w.status,
      'started_at': w.startedAt.toUtc().toIso8601String(),
      'ended_at': w.endedAt?.toUtc().toIso8601String(),
      'duration_seconds': w.durationSeconds,
      'distance_meters': w.distanceMeters,
      'calories': w.calories,
      'avg_speed_mps': w.avgSpeedMps,
      'avg_pace_seconds_per_km': w.avgPaceSecondsPerKm,
      'elevation_gain_meters': w.elevationGainMeters,
      'has_route': w.hasRoute,
      // NOTE: updated_at is deliberately omitted — the server
      // trigger (`workouts_set_updated_at` in 001_core_schema.sql)
      // sets it from `now()` on every upsert. Trusting the server
      // clock here, not the device clock, is what keeps
      // last-write-wins conflict resolution meaningful across
      // devices with potentially-skewed clocks.
    };
  }

  @override
  Future<void> pushUpsert(String entityId) async {
    final row = await _dao.getWorkout(entityId);
    if (row == null) {
      // Row was deleted locally after being queued but before
      // syncing — nothing to push. Not an error.
      return;
    }
    await _client.from('workouts').upsert(_toSupabaseRow(row));
  }

  @override
  Future<void> pushDelete(String entityId) async {
    // Soft-delete on the server too: set deleted_at rather than
    // an actual DELETE, mirroring the local soft-delete. This
    // means other devices pulling changes will see the delete as
    // an ordinary row update (deleted_at became non-null) rather
    // than the row vanishing, which is what makes the "pull since
    // timestamp" approach work for deletes at all — a hard DELETE
    // would be invisible to a query filtered by updated_at.
    await _client
        .from('workouts')
        .update({'deleted_at': DateTime.now().toUtc().toIso8601String()})
        .eq('id', entityId);
  }

  @override
  Future<DateTime?> pullChangesSince(DateTime? since) async {
    var query = _client.from('workouts').select().eq('user_id', _userId);
    if (since != null) {
      query = query.gt('updated_at', since.toUtc().toIso8601String());
    }
    final rows = await query.order('updated_at', ascending: true);

    DateTime? latestSeen = since;

    for (final remote in rows) {
      final remoteUpdatedAt = DateTime.parse(remote['updated_at'] as String).toUtc();
      final remoteDeletedAt =
          remote['deleted_at'] != null ? DateTime.parse(remote['deleted_at'] as String) : null;

      if (latestSeen == null || remoteUpdatedAt.isAfter(latestSeen)) {
        latestSeen = remoteUpdatedAt;
      }

      final id = remote['id'] as String;
      final local = await _dao.getWorkout(id);

      // Last-write-wins: only apply the remote row if it's newer
      // than (or there's no) local version. This protects an
      // unsynced local edit from being clobbered by a pull that
      // races with the push of that same edit.
      if (local != null && !local.updatedAt.toUtc().isBefore(remoteUpdatedAt)) {
        continue;
      }

      await _db.into(_db.localWorkouts).insertOnConflictUpdate(
            LocalWorkout(
              id: id,
              userId: remote['user_id'] as String,
              workoutTypeId: remote['workout_type_id'] as String,
              name: remote['name'] as String?,
              notes: remote['notes'] as String?,
              isFavorite: remote['is_favorite'] as bool,
              status: remote['status'] as String,
              startedAt: DateTime.parse(remote['started_at'] as String),
              endedAt:
                  remote['ended_at'] != null ? DateTime.parse(remote['ended_at'] as String) : null,
              durationSeconds: remote['duration_seconds'] as int?,
              distanceMeters: (remote['distance_meters'] as num?)?.toDouble(),
              calories: (remote['calories'] as num?)?.toDouble(),
              avgSpeedMps: (remote['avg_speed_mps'] as num?)?.toDouble(),
              avgPaceSecondsPerKm: (remote['avg_pace_seconds_per_km'] as num?)?.toDouble(),
              elevationGainMeters: (remote['elevation_gain_meters'] as num?)?.toDouble(),
              hasRoute: remote['has_route'] as bool,
              updatedAt: remoteUpdatedAt,
              deletedAt: remoteDeletedAt,
              syncStatus: SyncStatus.synced,
            ),
          );
    }

    return latestSeen;
  }
}
