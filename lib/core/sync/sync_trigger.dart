import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import 'sync_engine.dart';

/// Decides *when* [SyncEngine.syncNow] should run. Kept separate
/// from [SyncEngine] itself so the engine's push/pull logic can be
/// tested without dealing with real connectivity events or timers.
///
/// Triggers sync on three occasions:
/// 1. Connectivity regained (the obvious case — we were offline,
///    now we're not, drain whatever queued up).
/// 2. A periodic timer while online, as a safety net — connectivity
///    change events are not always reliable across platforms (e.g.
///    a captive portal Wi-Fi that reports "connected" but has no
///    real internet), so we don't want sync to depend solely on
///    that event firing correctly.
/// 3. On demand (e.g. right after a local write, debounced — see
///    `triggerSoon`), so changes reach the server quickly during
///    normal use rather than waiting for the next periodic tick.
class SyncTrigger {
  final SyncEngine _engine;
  final Connectivity _connectivity;
  final Duration periodicInterval;
  final Duration debounceDuration;

  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  Timer? _periodicTimer;
  Timer? _debounceTimer;

  SyncTrigger({
    required SyncEngine engine,
    Connectivity? connectivity,
    this.periodicInterval = const Duration(minutes: 5),
    this.debounceDuration = const Duration(seconds: 2),
  })  : _engine = engine,
        _connectivity = connectivity ?? Connectivity();

  void start() {
    _connectivitySub = _connectivity.onConnectivityChanged.listen((results) {
      final isOnline = results.any((r) => r != ConnectivityResult.none);
      if (isOnline) {
        _engine.syncNow();
      }
    });

    _periodicTimer = Timer.periodic(periodicInterval, (_) async {
      final results = await _connectivity.checkConnectivity();
      final isOnline = results.any((r) => r != ConnectivityResult.none);
      if (isOnline) {
        _engine.syncNow();
      }
    });

    // Attempt one sync immediately on start (e.g. app launch) —
    // don't wait for the first periodic tick or a connectivity
    // change event that may never fire if we were already online
    // before this trigger started listening.
    _engine.syncNow();
  }

  /// Call after a local write to nudge a sync soon, without
  /// hammering the network on every keystroke-level change (e.g.
  /// editing a workout's notes field). Debounced: rapid repeated
  /// calls collapse into a single sync attempt after the
  /// debounce window elapses.
  void triggerSoon() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(debounceDuration, () => _engine.syncNow());
  }

  void dispose() {
    _connectivitySub?.cancel();
    _periodicTimer?.cancel();
    _debounceTimer?.cancel();
  }
}
