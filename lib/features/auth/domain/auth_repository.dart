/// Abstraction over "however we authenticate users."
///
/// Kept Supabase-agnostic on purpose: the rest of the app depends
/// on this interface, not on `supabase_flutter` directly. If you
/// ever needed to swap auth providers, only the data layer
/// implementation changes.
abstract class AuthRepository {
  Stream<AppAuthState> authStateChanges();

  AppAuthState get currentState;

  Future<void> signUpWithEmail({required String email, required String password});

  Future<void> signInWithEmail({required String email, required String password});

  Future<void> signInAnonymously();

  Future<void> signOut();

  Future<void> sendPasswordResetEmail(String email);

  /// Future-ready: architecture supports a password-recovery flow
  /// (per spec) even though the UI for it isn't built in Phase 1.
  Future<void> updatePassword(String newPassword);

  Future<void> deleteAccount();
}

class AppAuthState {
  final bool isAuthenticated;
  final String? userId;
  final String? email;

  const AppAuthState({
    required this.isAuthenticated,
    this.userId,
    this.email,
  });

  static const unauthenticated = AppAuthState(isAuthenticated: false);
}
