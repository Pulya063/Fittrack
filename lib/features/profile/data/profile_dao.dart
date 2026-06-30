import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/profile.dart';

part 'profile_dao.g.dart';

/// Data access for user profile (single row per user, cached locally).
@DriftAccessor(tables: [LocalProfiles])
class ProfileDao extends DatabaseAccessor<AppDatabase> with _$ProfileDaoMixin {
  ProfileDao(super.db);

  /// Stream the logged-in user's profile. Should be watched whenever
  /// profile data is needed (settings screen, calorie calculations).
  Stream<Profile?> watchProfileByUserId(String userId) {
    return (select(localProfiles)..where((p) => p.id.equals(userId)))
        .watchSingleOrNull()
        .map((row) => row == null ? null : _toDomain(row));
  }

  /// One-time read.
  Future<Profile?> getProfileByUserId(String userId) async {
    final row = await (select(localProfiles)..where((p) => p.id.equals(userId)))
        .getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  /// Upsert (create or update) the user's profile.
  Future<void> upsertProfile(LocalProfile row) async {
    await into(localProfiles).insertOnConflictUpdate(row);
  }

  /// Soft update (some fields only, for form submissions).
  Future<void> updateProfileRow(
    String userId,
    LocalProfilesCompanion companion,
  ) async {
    await (update(localProfiles)..where((p) => p.id.equals(userId)))
        .write(companion);
  }

  Profile _toDomain(LocalProfile row) {
    return Profile(
      id: row.id,
      displayName: row.displayName,
      avatarUrl: row.avatarUrl,
      weightKg: row.weightKg,
      units: row.units,
      theme: row.theme,
      language: row.language,
      updatedAt: row.updatedAt,
    );
  }
}
