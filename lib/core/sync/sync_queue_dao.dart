import 'package:drift/drift.dart';

import '../database/app_database.dart';

part 'sync_queue_dao.g.dart';

/// Generic access to the sync queue. Unlike `WorkoutDao` (which
/// knows about workout-specific columns), this DAO only ever deals
/// in `(entityTable, entityId, operation)` triples — it has no idea
/// what a "workout" is. That's deliberate: every feature's data
/// layer enqueues its own entries (see `WorkoutDao.insertWorkout`
/// etc.), and this DAO is purely the queue mechanics shared by all
/// of them.
@DriftAccessor(tables: [SyncQueueEntries])
class SyncQueueDao extends DatabaseAccessor<AppDatabase> with _$SyncQueueDaoMixin {
  SyncQueueDao(super.db);

  /// Returns the queue collapsed to one entry per
  /// (entityTable, entityId): the most recently queued operation
  /// for that row. If a workout was edited three times before sync
  /// ran, only the latest queued entry needs pushing — the earlier
  /// ones are redundant since the row's current state already
  /// reflects all those edits.
  ///
  /// Deletes always win over upserts for the same entity: if a row
  /// was edited then deleted before syncing, what should reach the
  /// server is the delete, not a resurrected upsert.
  Future<List<SyncQueueEntry>> getPendingBatch({int limit = 50}) async {
    final all = await (select(syncQueueEntries)
          ..orderBy([(e) => OrderingTerm.asc(e.queuedAt)]))
        .get();

    final latestByEntity = <String, SyncQueueEntry>{};
    for (final entry in all) {
      final key = '${entry.entityTable}:${entry.entityId}';
      final current = latestByEntity[key];
      if (current == null) {
        latestByEntity[key] = entry;
      } else if (entry.operation == 'delete') {
        // Delete wins regardless of timestamp ordering between
        // the two entries for this entity.
        latestByEntity[key] = entry;
      } else if (current.operation != 'delete') {
        // Neither is a delete — keep the later one.
        latestByEntity[key] = entry;
      }
    }

    final deduped = latestByEntity.values.toList()
      ..sort((a, b) => a.queuedAt.compareTo(b.queuedAt));

    return deduped.take(limit).toList();
  }

  /// Removes ALL queue rows for this entity (not just the one
  /// passed in) — once an entity's latest state has synced
  /// successfully, every older redundant queue entry for it is
  /// also resolved.
  Future<void> clearEntriesFor(String entityTable, String entityId) async {
    await (delete(syncQueueEntries)
          ..where((e) => e.entityTable.equals(entityTable) & e.entityId.equals(entityId)))
        .go();
  }

  /// Increments retryCount and records the error in one atomic
  /// statement (raw SQL, since drift's typed update API doesn't
  /// have a clean "increment by 1" without reading first — and a
  /// read-then-write here risks a lost update if sync somehow ran
  /// concurrently).
  Future<void> recordFailure(int queueEntryId, String error) async {
    await customStatement(
      'UPDATE sync_queue_entries SET retry_count = retry_count + 1, last_error = ? WHERE id = ?',
      [error, queueEntryId],
    );
  }

  Future<int> countPending() async {
    final all = await select(syncQueueEntries).get();
    return all.length;
  }

  /// Entries that have failed repeatedly are surfaced to the UI
  /// (e.g. a "sync issue" indicator) rather than retried forever
  /// silently. Doesn't remove them — a human or a later app update
  /// may need to inspect `lastError`.
  Future<List<SyncQueueEntry>> getStuckEntries({int retryThreshold = 5}) {
    return (select(syncQueueEntries)
          ..where((e) => e.retryCount.isBiggerOrEqualValue(retryThreshold)))
        .get();
  }
}
