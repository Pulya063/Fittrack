import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/sync/sync_engine.dart';
import '../../../core/sync/sync_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../stats/domain/period_stats.dart';
import '../../stats/presentation/dashboard_providers.dart';
import '../../workout/domain/workout.dart';
import '../../workout/presentation/workout_form_screen.dart';

/// Phase-1 dashboard: today's stats, this week's summary, and
/// recent workouts — all real, all derived live from the workout
/// stream (see stats/presentation/dashboard_providers.dart).
///
/// Per the build decision to ship only real data: there's
/// deliberately no steps/calories-from-steps card and no goal
/// progress bar here yet, since neither Steps nor Goals exist as
/// features. Faking those with placeholder numbers would be worse
/// than just not showing them — add the cards back in when the
/// underlying features land, not before.
///
/// This is also where the sync trigger gets started. It needs an
/// authenticated user id (see syncEngineProvider), and this is the
/// first screen reached only once auth has resolved — main.dart
/// can't safely start it earlier since the router may still be
/// showing the login screen at that point.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watching (not just reading) keeps the trigger alive for as
    // long as this screen is in the widget tree, and keeps the
    // status bar below reactive to engine state changes.
    final syncStatus = ref.watch(syncStatusProvider).valueOrNull;
    final isReady = ref.watch(dashboardDataReadyProvider);
    final today = ref.watch(todayStatsProvider);
    final week = ref.watch(weekStatsProvider);
    final recent = ref.watch(recentWorkoutsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FitTrack'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
          ),
        ],
      ),
      body: Column(
        children: [
          if (syncStatus != null) _SyncStatusBanner(status: syncStatus),
          Expanded(
            child: !isReady
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: () => ref.read(syncEngineProvider).syncNow(),
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Text('Today', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        _TodayStatsRow(stats: today),
                        const SizedBox(height: 24),
                        Text('This week', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        _WeekSummaryCard(stats: week),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Recent workouts',
                                style: Theme.of(context).textTheme.titleMedium),
                            TextButton(
                              onPressed: () => context.go('/workouts'),
                              child: const Text('See all'),
                            ),
                          ],
                        ),
                        if (recent.isEmpty)
                          const _NoRecentWorkouts()
                        else
                          ...recent.map((w) => _RecentWorkoutTile(workout: w)),
                        const SizedBox(height: 28),
                        Text('Explore',
                            style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 12),
                        const _ExploreGrid(),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const WorkoutFormScreen()),
        ),
        tooltip: 'Log a workout',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TodayStatsRow extends StatelessWidget {
  final PeriodStats stats;

  const _TodayStatsRow({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.local_fire_department,
            label: 'Calories',
            value: stats.totalCalories > 0 ? stats.totalCalories.round().toString() : '0',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.straighten,
            label: 'Distance',
            value: stats.totalDistanceMeters > 0
                ? '${(stats.totalDistanceMeters / 1000).toStringAsFixed(1)} km'
                : '0 km',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.fitness_center,
            label: 'Workouts',
            value: stats.workoutCount.toString(),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatCard({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(value, style: Theme.of(context).textTheme.titleLarge),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _WeekSummaryCard extends StatelessWidget {
  final PeriodStats stats;

  const _WeekSummaryCard({required this.stats});

  String _formatDuration(int seconds) {
    final d = Duration(seconds: seconds);
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _WeekStat(label: 'Workouts', value: stats.workoutCount.toString()),
            _WeekStat(
              label: 'Active time',
              value: _formatDuration(stats.totalDurationSeconds),
            ),
            _WeekStat(
              label: 'Distance',
              value: '${(stats.totalDistanceMeters / 1000).toStringAsFixed(1)} km',
            ),
            _WeekStat(label: 'Calories', value: stats.totalCalories.round().toString()),
          ],
        ),
      ),
    );
  }
}

class _WeekStat extends StatelessWidget {
  final String label;
  final String value;

  const _WeekStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.titleMedium),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _RecentWorkoutTile extends StatelessWidget {
  final Workout workout;

  const _RecentWorkoutTile({required this.workout});

  String _formatDuration(int? seconds) {
    if (seconds == null) return '--';
    final d = Duration(seconds: seconds);
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  String _relativeDay(DateTime date) {
    final now = DateTime.now();
    final today = startOfDay(now);
    final day = startOfDay(date);
    final diff = today.difference(day).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    if (diff < 7) return '$diff days ago';
    return '${date.month}/${date.day}';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(workout.isFavorite ? Icons.star : Icons.fitness_center),
        ),
        title: Text(workout.name?.isNotEmpty == true ? workout.name! : workout.workoutTypeId),
        subtitle: Text(
          '${_relativeDay(workout.startedAt)} · ${_formatDuration(workout.durationSeconds)}'
          '${workout.distanceMeters != null ? ' · ${(workout.distanceMeters! / 1000).toStringAsFixed(2)} km' : ''}',
        ),
      ),
    );
  }
}

class _NoRecentWorkouts extends StatelessWidget {
  const _NoRecentWorkouts();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Text(
            'No workouts yet. Tap + to log your first one.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

/// Small status strip showing sync state. Deliberately unobtrusive
/// — most of the time this should show nothing or a quiet
/// "Synced" so it doesn't nag the user, but should surface clearly
/// when there's a real problem (repeated failures) since silent
/// sync failures are exactly the kind of bug that erodes trust in
/// an offline-first app ("where did my workout go?").
class _SyncStatusBanner extends StatelessWidget {
  final SyncEngineStatus status;

  const _SyncStatusBanner({required this.status});

  @override
  Widget build(BuildContext context) {
    switch (status.phase) {
      case SyncPhase.idle:
        if (status.pendingCount > 0) {
          return _banner(
            context,
            icon: Icons.cloud_queue,
            text: '${status.pendingCount} change(s) waiting to sync',
            color: Theme.of(context).colorScheme.secondaryContainer,
          );
        }
        return const SizedBox.shrink();
      case SyncPhase.syncing:
        return _banner(
          context,
          icon: Icons.sync,
          text: 'Syncing...',
          color: Theme.of(context).colorScheme.secondaryContainer,
        );
      case SyncPhase.error:
        return _banner(
          context,
          icon: Icons.cloud_off,
          text: 'Sync paused — will retry automatically',
          color: Theme.of(context).colorScheme.errorContainer,
        );
    }
  }

  Widget _banner(BuildContext context,
      {required IconData icon, required String text, required Color color}) {
    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 8),
          Text(text, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// Grid of shortcut cards for new features.
class _ExploreGrid extends StatelessWidget {
  const _ExploreGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.15,
      children: const [
        _ExploreCard(
          title: 'GPS Трекер',
          subtitle: 'Відстежуй маршрут\nта темп',
          icon: Icons.map_rounded,
          route: '/gps-tracker',
          gradientColors: [Color(0xFF1A3A4A), Color(0xFF0D6E5A)],
          accentColor: Color(0xFF00E5CC),
        ),
        _ExploreCard(
          title: 'Харчування',
          subtitle: 'Фото їжі\nAI-калорії',
          icon: Icons.restaurant_menu_rounded,
          route: '/nutrition',
          gradientColors: [Color(0xFF2A3A1A), Color(0xFF4A5C1A)],
          accentColor: Color(0xFF8BC34A),
        ),
        _ExploreCard(
          title: 'AI-тренер',
          subtitle: 'Поради, план\nта аналіз',
          icon: Icons.psychology_rounded,
          route: '/ai-coach',
          gradientColors: [Color(0xFF1A1A4A), Color(0xFF2D1A5C)],
          accentColor: Color(0xFF7C4DFF),
        ),
        _ExploreCard(
          title: 'Тренування',
          subtitle: 'Всі записи\nта фільтри',
          icon: Icons.fitness_center_rounded,
          route: '/workouts',
          gradientColors: [Color(0xFF3A1A1A), Color(0xFF5C2A1A)],
          accentColor: Color(0xFFFF6D00),
        ),
      ],
    );
  }
}

class _ExploreCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final List<Color> gradientColors;
  final Color accentColor;

  const _ExploreCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.gradientColors,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: accentColor.withAlpha(60)),
          boxShadow: [
            BoxShadow(
              color: accentColor.withAlpha(30),
              blurRadius: 12,
              spreadRadius: 1,
            ),
          ],
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accentColor.withAlpha(30),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accentColor, size: 22),
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              style: TextStyle(
                color: Colors.white.withAlpha(140),
                fontSize: 11,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
