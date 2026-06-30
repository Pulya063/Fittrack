import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/profile.dart';
import '../domain/profile_repository.dart';
import 'profile_dao.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileDao _dao;
  final String _userId;

  ProfileRepositoryImpl(this._dao, this._userId);

  @override
  Stream<Profile?> watchProfile() {
    return _dao.watchProfileByUserId(_userId);
  }

  @override
  Future<Profile?> getProfile() {
    return _dao.getProfileByUserId(_userId);
  }

  @override
  Future<void> updateProfile({
    String? displayName,
    double? weightKg,
    String? units,
    String? theme,
    String? language,
  }) async {
    final now = DateTime.now();
    await _dao.updateProfileRow(
      _userId,
      LocalProfilesCompanion(
        displayName: displayName != null ? Value(displayName) : const Value.absent(),
        weightKg: weightKg != null ? Value(weightKg) : const Value.absent(),
        units: units != null ? Value(units) : const Value.absent(),
        theme: theme != null ? Value(theme) : const Value.absent(),
        language: language != null ? Value(language) : const Value.absent(),
        updatedAt: Value(now),
        syncStatus: const Value(SyncStatus.pending),
      ),
    );
  }
}
