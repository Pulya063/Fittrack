import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/core_providers.dart';
import '../data/supabase_auth_repository.dart';
import '../domain/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return SupabaseAuthRepository(client);
}, name: 'authRepositoryProvider');

/// Streams auth state changes app-wide. go_router's redirect logic
/// (see core/router.dart) watches this to decide whether to show
/// the login screen or the main app shell.
final authStateProvider = StreamProvider<AppAuthState>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.authStateChanges();
}, name: 'authStateProvider');
