import 'dart:async';

import 'package:logger/logger.dart';

import 'entity_syncer.dart';
import 'sync_queue_dao.dart';

enum SyncPhase { idle, syncing, error }

class SyncEngineStatus {
  final SyncPhase phase;
  final DateTime? lastSuccessAt;
  final String? lastError;
  final int pendingCount;

  const SyncEngineStatus({
    required this.phase,
    this.lastSuccessAt,
    this.lastError,
    this.pendingCount = 0,
  });

  static const initial = SyncEngineStatus(phase: SyncPhase.idle);
}

/// Drains the local sync queue by pushing each pending entity to
/// Supabase via its registered [EntitySyncer], then runs a pull
/// pass to bring down anything changed remotely (other devices,
/// or server-side changes).
///
/// This class knows NOTHING about workouts, goals, or any other
/// specific feature — it only knows "there's a queue of
/// (table, id, operation) triples, and a syncer registered per
/// table that knows how to push/pull that table." Adding a new
/// syncable feature means registering a new [EntitySyncer], not
/// touching this file.
class SyncEngine {
  final SyncQueueDao _queueDao;
  final Map<String, EntitySyncer> _syncers;
  final Logger _logger;

  /// In-memory pull cursor (latest `updated_at` seen per table).
  /// Kept in memory rather than persisted for this phase — on a
  /// cold app restart we re-pull from the beginning of the user's
  /// data, which is correct but not maximally efficient. A
  /// follow-up could persist this in drift to avoid a full re-pull
  /// every launch; flagged rather than silently left out.
  final Map<String, DateTime?> _pullCursors = {};

  final _statusController = StreamController<SyncEngineStatus>.broadcast();
  Stream<SyncEngineStatus> get statusStream => _statusController.stream;
  SyncEngineStatus _currentStatus = SyncEngineStatus.initial;

  bool _isSyncing = false;

  SyncEngine({
    required SyncQueueDao queueDao,
    required List<EntitySyncer> syncers,
    Logger? logger,
  })  : _queueDao = queueDao,
        _syncers = {for (final s in syncers) s.tableName: s},
        _logger = logger ?? Logger();

  void _emit(SyncEngineStatus status) {
    _currentStatus = status;
    _statusController.add(status);
  }

  /// Runs one full sync pass: drain the push queue, then pull.
  /// Safe to call repeatedly/concurrently — re-entrant calls while
  /// a sync is already running are no-ops, since the periodic
  /// timer, the connectivity listener, and a manual "sync now"
  /// button could all trigger this around the same time.
  Future<void> syncNow() async {
    if (_isSyncing) return;
    _isSyncing = true;
    await refreshPendingCount();
    _emit(SyncEngineStatus(phase: SyncPhase.syncing, pendingCount: _currentStatus.pendingCount));

    try {
      await _drainPushQueue();
      await _pullAll();
      await refreshPendingCount();
      _emit(SyncEngineStatus(
        phase: SyncPhase.idle,
        lastSuccessAt: DateTime.now(),
        pendingCount: _currentStatus.pendingCount,
      ));
    } catch (e, stackTrace) {
      _logger.e('Sync pass failed', error: e, stackTrace: stackTrace);
      await refreshPendingCount();
      _emit(SyncEngineStatus(
        phase: SyncPhase.error,
        lastError: e.toString(),
        pendingCount: _currentStatus.pendingCount,
      ));
    } finally {
      _isSyncing = false;
    }
  }

  Future<void> _drainPushQueue() async {
    // Looping batches (rather than one giant batch) bounds memory
    // and lets a very large backlog (e.g. first sync after weeks
    // offline) make steady progress instead of one all-or-nothing
    // attempt that has to restart entirely on any single failure.
    while (true) {
      final batch = await _queueDao.getPendingBatch(limit: 50);
      if (batch.isEmpty) return;

      for (final entry in batch) {
        final syncer = _syncers[entry.entityTable];
        if (syncer == null) {
          _logger.w('No syncer registered for table "${entry.entityTable}" — skipping entry');
          await _queueDao.clearEntriesFor(entry.entityTable, entry.entityId);
          continue;
        }

        try {
          if (entry.operation == 'delete') {
            await syncer.pushDelete(entry.entityId);
          } else {
            await syncer.pushUpsert(entry.entityId);
          }
          await _queueDao.clearEntriesFor(entry.entityTable, entry.entityId);
        } catch (e) {
          await _queueDao.recordFailure(entry.id, e.toString());
          // Don't rethrow: one failing entity (e.g. a transient
          // network blip on that specific request) shouldn't block
          // every other queued entity in this batch from syncing.
          _logger.w('Failed to sync ${entry.entityTable}/${entry.entityId}: $e');
        }
      }

      // If this batch was smaller than the page size, we've
      // drained everything currently pending — stop rather than
      // loop again on an empty next batch.
      if (batch.length < 50) return;
    }
  }

  Future<void> _pullAll() async {
    for (final syncer in _syncers.values) {
      final since = _pullCursors[syncer.tableName];
      try {
        final latest = await syncer.pullChangesSince(since);
        _pullCursors[syncer.tableName] = latest;
      } catch (e) {
        _logger.w('Pull failed for ${syncer.tableName}: $e');
        // Continue pulling other tables even if one fails — a
        // transient error on one table shouldn't block sync for
        // unrelated data.
      }
    }
  }

  Future<void> refreshPendingCount() async {
    final count = await _queueDao.countPending();
    _emit(SyncEngineStatus(
      phase: _currentStatus.phase,
      lastSuccessAt: _currentStatus.lastSuccessAt,
      lastError: _currentStatus.lastError,
      pendingCount: count,
    ));
  }

  void dispose() {
    _statusController.close();
  }
}
