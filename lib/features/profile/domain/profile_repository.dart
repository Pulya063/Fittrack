import 'profile.dart';

/// Contract for profile access (read/write, both local and remote).
abstract class ProfileRepository {
  /// Current user's profile, streaming updates.
  Stream<Profile?> watchProfile();

  /// Update profile fields (name, weight, theme, etc.).
  /// Writes locally first, then syncs to Supabase.
  Future<void> updateProfile({
    String? displayName,
    double? weightKg,
    String? units,
    String? theme,
    String? language,
  });

  /// One-time read (not streaming).
  Future<Profile?> getProfile();
}
