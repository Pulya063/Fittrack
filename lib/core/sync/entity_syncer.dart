/// One [EntitySyncer] exists per syncable table (workouts, goals,
/// route_points, ...). The sync engine itself
/// (`sync_engine.dart`) is entirely generic — it just asks
/// "here's a queue entry for table X, entity Y, operation Z; does
/// anyone know how to push that?" and delegates to whichever
/// syncer is registered for that table.
///
/// This indirection is what lets adding a new syncable feature
/// (e.g. goals) mean "write one new EntitySyncer," not "modify the
/// sync engine's core loop."
abstract class EntitySyncer {
  /// The `entityTable` value (as stored in `SyncQueueEntries`)
  /// this syncer handles, e.g. 'workouts'.
  String get tableName;

  /// Pushes the given entity's current local state to the server.
  /// Implementations should be idempotent (an upsert, not an
  /// insert) since the same entity can legitimately be pushed more
  /// than once (e.g. a retry after a dropped connection).
  ///
  /// Should throw on failure (network error, server rejection) —
  /// the engine catches and records it via `SyncQueueDao.recordFailure`.
  Future<void> pushUpsert(String entityId);

  /// Pushes a delete for the given entity to the server.
  Future<void> pushDelete(String entityId);

  /// Pulls remote changes since [since] and reconciles them into
  /// the local drift tables using last-write-wins on `updated_at`.
  /// Returns the latest `updated_at` seen, to checkpoint the next
  /// pull's `since` cursor.
  Future<DateTime?> pullChangesSince(DateTime? since);
}
