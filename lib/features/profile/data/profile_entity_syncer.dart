import 'package:supabase_flutter/supabase_flutter.dart' as supa;

import '../../../core/sync/entity_syncer.dart';
import '../../../core/database/app_database.dart';
import 'profile_dao.dart';

/// Pushes/pulls the `profiles` table between local drift storage
/// and Supabase's `public.profiles` table.
///
/// Note: Unlike workouts, there's only ONE profile row per user (single row,
/// not a collection), so pull logic is simpler — just fetch the user's own
/// profile and merge with local.
class ProfileEntitySyncer implements EntitySyncer {
  final supa.SupabaseClient _client;
  final ProfileDao _dao;
  final AppDatabase _db; // Needed for insertOnConflictUpdate
  final String _userId;

  ProfileEntitySyncer(this._client, this._dao, this._db, this._userId);

  @override
  String get tableName => 'profiles';

  Map<String, dynamic> _toSupabaseRow(LocalProfile p) {
    return {
      'id': p.id,
      'display_name': p.displayName,
      'avatar_url': p.avatarUrl,
      'weight_kg': p.weightKg,
      'units': p.units,
      'theme': p.theme,
      'language': p.language,
      // NOTE: updated_at is deliberately omitted — server trigger
      // sets it on every upsert, trusting the server clock for
      // last-write-wins conflict resolution.
    };
  }

  @override
  Future<void> pushUpsert(String entityId) async {
    // entityId here is the user_id (profile PK)
    final profile = await _dao.getProfileByUserId(entityId);
    if (profile == null) {
      return; // Profile row doesn't exist locally — nothing to push.
    }

    // Get the database row directly to send to Supabase.
    final dbRow = await (_db.select(_db.localProfiles)
          ..where((p) => p.id.equals(entityId)))
        .getSingleOrNull();
    if (dbRow == null) return;

    await _client.from('profiles').upsert(_toSupabaseRow(dbRow));
  }

  @override
  Future<void> pushDelete(String entityId) async {
    // Profiles are never hard-deleted in this implementation —
    // only soft-deleted (which would be by setting fields to null).
    // For now, a deleted profile is just an edge case; in a real
    // app you'd decide whether to preserve the row or cascade-delete
    // all of the user's data (nuclear option). For MVP, treat as no-op.
    return;
  }

  @override
  Future<DateTime?> pullChangesSince(DateTime? since) async {
    // Single-row table: just fetch the user's own profile.
    // If `since` is set, only pull if the server's version is newer.
    try {
      final response = await _client.from('profiles').select().eq('id', _userId);

      if (response.isEmpty) {
        // User has no profile on the server yet (or hasn't synced up).
        // That's fine — on next sign-in, the trigger in
        // 001_core_schema.sql will auto-create one.
        return since;
      }

      final remote = response.first;
      final remoteUpdatedAt = DateTime.parse(remote['updated_at'] as String).toUtc();

      // Last-write-wins: only apply if remote is newer than local.
      final local = await _dao.getProfileByUserId(_userId);
      if (local != null && !local.updatedAt.toUtc().isBefore(remoteUpdatedAt)) {
        return since ?? remoteUpdatedAt;
      }

      // Insert or update locally.
      await _dao.upsertProfile(
        LocalProfile(
          id: remote['id'] as String,
          displayName: remote['display_name'] as String?,
          avatarUrl: remote['avatar_url'] as String?,
          weightKg: (remote['weight_kg'] as num?)?.toDouble(),
          units: remote['units'] as String,
          theme: remote['theme'] as String,
          language: remote['language'] as String,
          updatedAt: remoteUpdatedAt,
          syncStatus: SyncStatus.synced,
        ),
      );

      return remoteUpdatedAt;
    } catch (e) {
      // Treat a 404 (no profile yet) as non-fatal.
      if (e.toString().contains('404')) {
        return since;
      }
      rethrow;
    }
  }
}
