import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/core_providers.dart';
import '../data/profile_repository_impl.dart';
import '../domain/profile.dart';
import '../domain/profile_repository.dart';
import '../../auth/presentation/auth_providers.dart';

/// Provides the current user's profile repository, scoped to the
/// authenticated user. Re-created if the user changes (sign out / sign in).
final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final authState = ref.watch(authStateProvider).valueOrNull;
  final userId = authState?.userId;
  if (userId == null) {
    throw StateError('profileRepositoryProvider read before user is authenticated');
  }

  final db = ref.watch(appDatabaseProvider);
  return ProfileRepositoryImpl(db.profileDao, userId);
}, name: 'profileRepositoryProvider');

/// Streams the current user's profile, watching for updates
/// (local changes or sync pulls from the server).
final profileProvider = StreamProvider<Profile?>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return repo.watchProfile();
}, name: 'profileProvider');

/// One-time, non-streaming read of the profile (useful for forms).
final profileAsyncProvider = FutureProvider<Profile?>((ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  return repo.getProfile();
}, name: 'profileAsyncProvider');
