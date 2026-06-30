import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// GPS Tracker screen — full stub, no real location permissions needed.
/// Simulates a running workout with animated route and live stats.
class GpsTrackerScreen extends StatefulWidget {
  const GpsTrackerScreen({super.key});

  @override
  State<GpsTrackerScreen> createState() => _GpsTrackerScreenState();
}

enum _TrackerState { idle, running, paused, finished }

class _GpsTrackerScreenState extends State<GpsTrackerScreen>
    with TickerProviderStateMixin {
  _TrackerState _state = _TrackerState.idle;

  // Simulated stats
  Duration _elapsed = Duration.zero;
  double _distanceKm = 0;
  double _calories = 0;

  // Timer tick count for simulation
  int _ticks = 0;

  late AnimationController _pulseController;
  late AnimationController _routeController;
  late Animation<double> _routeAnimation;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _routeController = AnimationController(
      vsync: this,
      duration: const Duration(minutes: 5),
    );
    _routeAnimation =
        Tween<double>(begin: 0, end: 1).animate(_routeController);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _routeController.dispose();
    super.dispose();
  }

  void _start() {
    setState(() => _state = _TrackerState.running);
    _routeController.forward();
    _simulateTick();
  }

  void _pause() {
    setState(() => _state = _TrackerState.paused);
    _routeController.stop();
  }

  void _resume() {
    setState(() => _state = _TrackerState.running);
    _routeController.forward();
    _simulateTick();
  }

  void _stop() {
    setState(() => _state = _TrackerState.finished);
    _routeController.stop();
  }

  void _reset() {
    setState(() {
      _state = _TrackerState.idle;
      _elapsed = Duration.zero;
      _distanceKm = 0;
      _calories = 0;
      _ticks = 0;
    });
    _routeController.reset();
  }

  void _simulateTick() {
    if (_state != _TrackerState.running) return;
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted || _state != _TrackerState.running) return;
      setState(() {
        _elapsed += const Duration(seconds: 1);
        _ticks++;
        // Simulate ~10 km/h running speed with slight variation
        final speedKmH = 9.5 + (math.sin(_ticks * 0.3) * 1.5);
        _distanceKm += speedKmH / 3600;
        // ~7 kcal/min for running
        _calories += 7.0 / 60.0;
      });
      _simulateTick();
    });
  }

  String _formatElapsed(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (h > 0) return '$h:$m:$s';
    return '$m:$s';
  }

  String get _pace {
    if (_distanceKm < 0.001) return '--:--';
    final secsPerKm = _elapsed.inSeconds / _distanceKm;
    final m = (secsPerKm ~/ 60).toString().padLeft(2, '0');
    final s = (secsPerKm % 60).round().toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: Stack(
        children: [
          // Map background
          _FakeMapBackground(routeAnimation: _routeAnimation),

          // Top bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  _GlassButton(
                    icon: Icons.arrow_back,
                    onTap: () => context.go('/'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'GPS Трекер',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  // GPS pulse indicator
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, _) => Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _state == _TrackerState.running
                            ? Colors.greenAccent
                            : Colors.white30,
                        boxShadow: _state == _TrackerState.running
                            ? [
                                BoxShadow(
                                  color: Colors.greenAccent
                                      .withAlpha((_pulseController.value * 180).toInt()),
                                  blurRadius: 10 * _pulseController.value,
                                  spreadRadius: 3 * _pulseController.value,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _state == _TrackerState.running ? 'GPS' : 'Очікування',
                    style: TextStyle(
                      color: _state == _TrackerState.running
                          ? Colors.greenAccent
                          : Colors.white30,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom stats panel
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _StatsPanel(
              state: _state,
              elapsed: _elapsed,
              distanceKm: _distanceKm,
              calories: _calories,
              pace: _pace,
              formatElapsed: _formatElapsed,
              onStart: _start,
              onPause: _pause,
              onResume: _resume,
              onStop: _stop,
              onReset: _reset,
            ),
          ),
        ],
      ),
    );
  }
}

/// Fake map with animated route line using CustomPainter.
class _FakeMapBackground extends StatelessWidget {
  final Animation<double> routeAnimation;

  const _FakeMapBackground({required this.routeAnimation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: routeAnimation,
      builder: (context, _) {
        return CustomPaint(
          painter: _MapPainter(progress: routeAnimation.value),
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF1A2340), Color(0xFF0D1520)],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MapPainter extends CustomPainter {
  final double progress;

  _MapPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    // Draw fake grid (street lines)
    final gridPaint = Paint()
      ..color = Colors.white.withAlpha(12)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Draw "streets"
    final streetPaint = Paint()
      ..color = Colors.white.withAlpha(22)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    final streets = [
      [Offset(0, size.height * 0.3), Offset(size.width, size.height * 0.3)],
      [Offset(0, size.height * 0.6), Offset(size.width, size.height * 0.6)],
      [Offset(size.width * 0.25, 0), Offset(size.width * 0.25, size.height)],
      [Offset(size.width * 0.65, 0), Offset(size.width * 0.65, size.height)],
    ];
    for (final s in streets) {
      canvas.drawLine(s[0], s[1], streetPaint);
    }

    if (progress == 0) return;

    // Draw route path
    final routePoints = _generateRoute(size);
    final totalPoints = routePoints.length;
    final visibleCount = (totalPoints * progress).round().clamp(2, totalPoints);

    // Shadow
    final shadowPaint = Paint()
      ..color = Colors.greenAccent.withAlpha(60)
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final routePaint = Paint()
      ..color = Colors.greenAccent
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(routePoints[0].dx, routePoints[0].dy);
    for (int i = 1; i < visibleCount; i++) {
      path.lineTo(routePoints[i].dx, routePoints[i].dy);
    }

    canvas.drawPath(path, shadowPaint);
    canvas.drawPath(path, routePaint);

    // Draw current position dot
    if (visibleCount > 0) {
      final pos = routePoints[visibleCount - 1];
      canvas.drawCircle(
        pos,
        10,
        Paint()..color = Colors.greenAccent.withAlpha(60),
      );
      canvas.drawCircle(
        pos,
        6,
        Paint()..color = Colors.greenAccent,
      );
      canvas.drawCircle(
        pos,
        3,
        Paint()..color = Colors.white,
      );
    }

    // Start marker
    canvas.drawCircle(
      routePoints[0],
      7,
      Paint()..color = Colors.blueAccent,
    );
  }

  List<Offset> _generateRoute(Size size) {
    // Generate a pre-defined looping route that looks like a real run
    final cx = size.width * 0.5;
    final cy = size.height * 0.4;
    final points = <Offset>[];
    const steps = 300;
    for (int i = 0; i < steps; i++) {
      final t = i / steps;
      final angle = t * 2 * math.pi;
      final rx = size.width * 0.35;
      final ry = size.height * 0.28;
      // Lemniscate-like shape for interesting route
      final x = cx + rx * math.cos(angle) +
          15 * math.sin(angle * 3) +
          20 * math.cos(angle * 2);
      final y = cy + ry * math.sin(angle) * math.cos(angle) +
          10 * math.sin(angle * 4);
      points.add(Offset(x, y));
    }
    return points;
  }

  @override
  bool shouldRepaint(_MapPainter old) => progress != old.progress;
}

class _StatsPanel extends StatelessWidget {
  final _TrackerState state;
  final Duration elapsed;
  final double distanceKm;
  final double calories;
  final String pace;
  final String Function(Duration) formatElapsed;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onStop;
  final VoidCallback onReset;

  const _StatsPanel({
    required this.state,
    required this.elapsed,
    required this.distanceKm,
    required this.calories,
    required this.pace,
    required this.formatElapsed,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onStop,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000A0E1A), Color(0xFF0A0E1A), Color(0xFF0A0E1A)],
        ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          border: Border.all(color: Colors.white.withAlpha(15)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white30,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),

            // Timer
            Text(
              formatElapsed(elapsed),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 52,
                fontWeight: FontWeight.w200,
                fontFeatures: [FontFeature.tabularFigures()],
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              state == _TrackerState.idle
                  ? 'Готовий до старту'
                  : state == _TrackerState.running
                      ? '🏃 Біжите!'
                      : state == _TrackerState.paused
                          ? '⏸ Пауза'
                          : '✅ Завершено',
              style: TextStyle(
                color: state == _TrackerState.running
                    ? Colors.greenAccent
                    : Colors.white54,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 24),

            // Stats row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatItem(
                  label: 'Відстань',
                  value: distanceKm.toStringAsFixed(2),
                  unit: 'км',
                  color: Colors.cyanAccent,
                ),
                _StatItem(
                  label: 'Темп',
                  value: pace,
                  unit: 'хв/км',
                  color: Colors.purpleAccent,
                ),
                _StatItem(
                  label: 'Калорії',
                  value: calories.round().toString(),
                  unit: 'ккал',
                  color: Colors.orangeAccent,
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Controls
            if (state == _TrackerState.idle)
              _BigButton(
                label: 'СТАРТ',
                color: Colors.greenAccent,
                icon: Icons.play_arrow_rounded,
                onTap: onStart,
              )
            else if (state == _TrackerState.running)
              Row(
                children: [
                  Expanded(
                    child: _BigButton(
                      label: 'ПАУЗА',
                      color: Colors.orangeAccent,
                      icon: Icons.pause_rounded,
                      onTap: onPause,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _BigButton(
                      label: 'СТОП',
                      color: Colors.redAccent,
                      icon: Icons.stop_rounded,
                      onTap: onStop,
                    ),
                  ),
                ],
              )
            else if (state == _TrackerState.paused)
              Row(
                children: [
                  Expanded(
                    child: _BigButton(
                      label: 'ПРОДОВЖИТИ',
                      color: Colors.greenAccent,
                      icon: Icons.play_arrow_rounded,
                      onTap: onResume,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _BigButton(
                      label: 'СТОП',
                      color: Colors.redAccent,
                      icon: Icons.stop_rounded,
                      onTap: onStop,
                    ),
                  ),
                ],
              )
            else ...[
              _BigButton(
                label: 'Зберегти тренування',
                color: Colors.greenAccent,
                icon: Icons.check_rounded,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '✅ Тренування збережено! ${distanceKm.toStringAsFixed(2)} км, ${calories.round()} ккал'),
                      backgroundColor: const Color(0xFF1A3A2A),
                    ),
                  );
                  onReset();
                },
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: onReset,
                child: const Text('Скинути', style: TextStyle(color: Colors.white38)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          unit,
          style: const TextStyle(color: Colors.white38, fontSize: 11),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}

class _BigButton extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _BigButton({
    required this.label,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withAlpha(160)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withAlpha(80),
              blurRadius: 12,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black87, size: 22),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GlassButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(20),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withAlpha(30)),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
