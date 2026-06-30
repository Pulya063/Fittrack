import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../database/app_database.dart';
import '../database/connection.dart';
import '../database/seed_workout_types.dart';

/// The single drift database instance for the app's lifetime.
///
/// `keepAlive: true` because closing/reopening the SQLite
/// connection mid-session would be both pointless and dangerous
/// (in-flight writes could be lost). This provider should never
/// be disposed while the app is running.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(openConnection());
  ref.onDispose(db.close);
  return db;
}, name: 'appDatabaseProvider');

/// Gate provider: resolves once the one-time local seed data
/// (currently just workout types) has been written. Anything that
/// needs seed data to exist — e.g. the workout type dropdown —
/// should `await ref.watch(localSeedReadyProvider.future)` or
/// otherwise depend on this, rather than reading
/// [appDatabaseProvider] and querying immediately, which would
/// race the seed insert on a fresh install.
final localSeedReadyProvider = FutureProvider<void>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  await seedWorkoutTypesIfEmpty(db);
}, name: 'localSeedReadyProvider');

/// The Supabase client, initialized once in main() before
/// runApp(). This provider just exposes the already-initialized
/// singleton to the rest of the app via Riverpod, so features
/// don't import `supabase_flutter` directly and can be unit
/// tested against a fake.
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
}, name: 'supabaseClientProvider');
