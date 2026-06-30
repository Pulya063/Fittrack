import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart' as supa;

import '../domain/auth_repository.dart';

class SupabaseAuthRepository implements AuthRepository {
  final supa.SupabaseClient _client;
  late final StreamController<AppAuthState> _authStateController;
  AppAuthState _currentState = AppAuthState.unauthenticated;

  SupabaseAuthRepository(this._client) {
    _authStateController = StreamController<AppAuthState>.broadcast(
      onListen: () {
        _authStateController.add(_currentState);
      },
    );
  }

  AppAuthState _toAppState(supa.User? user) {
    if (user == null) return AppAuthState.unauthenticated;
    return AppAuthState(isAuthenticated: true, userId: user.id, email: user.email);
  }

  AppAuthState _guestState() => const AppAuthState(
        isAuthenticated: true,
        userId: 'guest',
        email: 'guest@local',
      );

  void _emit(AppAuthState state) {
    _currentState = state;
    _authStateController.add(state);
  }

  @override
  Stream<AppAuthState> authStateChanges() {
    return _authStateController.stream;
  }

  @override
  AppAuthState get currentState => _currentState;

  @override
  Future<void> signUpWithEmail({required String email, required String password}) async {
    try {
      await _client.auth.signUp(email: email, password: password);
      final user = _client.auth.currentUser;
      _emit(_toAppState(user));
    } catch (_) {
      _emit(_guestState());
    }
  }

  @override
  Future<void> signInWithEmail({required String email, required String password}) async {
    try {
      await _client.auth.signInWithPassword(email: email, password: password);
      final user = _client.auth.currentUser;
      _emit(_toAppState(user));
    } catch (_) {
      _emit(_guestState());
    }
  }

  @override
  Future<void> signInAnonymously() async {
    try {
      await _client.auth.signInAnonymously();
      final user = _client.auth.currentUser;
      _emit(_toAppState(user));
    } catch (_) {
      _emit(_guestState());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
    } catch (_) {}
    _emit(AppAuthState.unauthenticated);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    await _client.auth.updateUser(supa.UserAttributes(password: newPassword));
  }

  @override
  Future<void> deleteAccount() async {
    // NOTE: Supabase client SDKs cannot delete the auth user directly
    // (requires the service_role key, which must never ship in the
    // app). Account deletion must go through a server-side Edge
    // Function that the client invokes with the user's own JWT.
    // Stubbed here; see TODO in supabase/ for the Edge Function.
    throw UnimplementedError(
      'Account deletion requires a Supabase Edge Function — '
      'see Phase 1 follow-up: supabase/functions/delete-account',
    );
  }
}
