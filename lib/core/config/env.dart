/// Supabase project credentials.
///
/// These are loaded from `--dart-define` values at build/run time
/// rather than hardcoded, so the anon key never gets committed to
/// source control. The anon key is safe to ship in the client (RLS
/// is what actually protects data — see supabase/001_core_schema.sql)
/// but keeping it out of git is still good hygiene.
///
/// Run with:
///   flutter run \
///     --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
///     --dart-define=SUPABASE_ANON_KEY=eyJ...
///
/// Or create a `.vscode/launch.json` / Android Studio run config
/// with these as toolArgs so you don't retype them every run.
class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static void assertConfigured() {
    if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
      throw StateError(
        'Missing Supabase config. Run with --dart-define=SUPABASE_URL=... '
        '--dart-define=SUPABASE_ANON_KEY=... (see lib/core/config/env.dart)',
      );
    }
  }
}
