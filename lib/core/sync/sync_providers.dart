import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/auth_providers.dart';
import '../../features/workout/data/workout_entity_syncer.dart';
import '../../features/profile/data/profile_entity_syncer.dart';
import '../network/core_providers.dart';
import 'sync_engine.dart';
import 'sync_trigger.dart';

/// Builds the [SyncEngine] with all registered [EntitySyncer]s.
/// Adding a new syncable feature (goals, route_points, ...) means
/// adding its syncer to this list — nothing else in the sync layer
/// needs to change.
///
/// Scoped to the current authenticated user, same as
/// [workoutRepositoryProvider] — re-created if the user changes
/// (e.g. sign out / sign in as someone else), so a stale engine
/// never pushes one user's queued writes under another user's
/// session.
final syncEngineProvider = Provider<SyncEngine>((ref) {
  final authState = ref.watch(authStateProvider).valueOrNull;
  final userId = authState?.userId;
  if (userId == null) {
    throw StateError('syncEngineProvider read before user is authenticated');
  }

  final db = ref.watch(appDatabaseProvider);
  final client = ref.watch(supabaseClientProvider);

  final engine = SyncEngine(
    queueDao: db.syncQueueDao,
    syncers: [
      WorkoutEntitySyncer(client, db.workoutDao, db, userId),
      ProfileEntitySyncer(client, db.profileDao, db, userId),
      // Add new EntitySyncer implementations here as features land:
      // GoalEntitySyncer(...), RoutePointEntitySyncer(...), etc.
    ],
  );
  ref.onDispose(engine.dispose);
  return engine;
}, name: 'syncEngineProvider');

/// Starts the connectivity-aware trigger as soon as this provider
/// is first read, and keeps it running for the provider's
/// lifetime. `keepAlive`-style usage: read this once near app
/// startup (see main.dart) so it isn't torn down when no widget
/// happens to be watching it at a given moment.
final syncTriggerProvider = Provider<SyncTrigger>((ref) {
  final engine = ref.watch(syncEngineProvider);
  final trigger = SyncTrigger(engine: engine);
  trigger.start();
  ref.onDispose(trigger.dispose);
  return trigger;
}, name: 'syncTriggerProvider');

/// UI-facing sync status (for a "syncing.../synced/error" indicator
/// somewhere in the app shell). Wraps the engine's raw status
/// stream in a StreamProvider so widgets can `ref.watch` it like
/// any other reactive value.
final syncStatusProvider = StreamProvider<SyncEngineStatus>((ref) {
  final engine = ref.watch(syncEngineProvider);
  // Ensure the trigger (and therefore periodic/connectivity-driven
  // syncing) is actually running whenever something is watching
  // status — without this, reading syncStatusProvider alone
  // wouldn't guarantee syncTriggerProvider was ever initialized.
  ref.watch(syncTriggerProvider);
  return engine.statusStream;
}, name: 'syncStatusProvider');
