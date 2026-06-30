import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/workout.dart';
import 'workout_providers.dart';
import 'workout_form_screen.dart';

class WorkoutListScreen extends ConsumerWidget {
  const WorkoutListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workoutsAsync = ref.watch(workoutListProvider);
    final filter = ref.watch(workoutListFilterProvider);
    final typesAsync = ref.watch(workoutTypesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workouts'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'На головну',
          onPressed: () => context.go('/'),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search workouts...',
                prefixIcon: Icon(Icons.search),
                isDense: true,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
              ),
              onChanged: (text) =>
                  ref.read(workoutListFilterProvider.notifier).setSearchText(text),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          _FilterChipsRow(filter: filter, typesAsync: typesAsync),
          Expanded(
            child: workoutsAsync.when(
              data: (workouts) {
                if (workouts.isEmpty) {
                  return const _EmptyState();
                }
                return ListView.builder(
                  itemCount: workouts.length,
                  itemBuilder: (context, index) {
                    final workout = workouts[index];
                    return _WorkoutListTile(workout: workout);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(child: Text('Error loading workouts: $error')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const WorkoutFormScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _FilterChipsRow extends ConsumerWidget {
  final WorkoutListFilter filter;
  final AsyncValue<List<WorkoutType>> typesAsync;

  const _FilterChipsRow({required this.filter, required this.typesAsync});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(workoutListFilterProvider.notifier);

    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          FilterChip(
            label: const Text('Favorites'),
            avatar: const Icon(Icons.star, size: 16),
            selected: filter.favoritesOnly,
            onSelected: notifier.setFavoritesOnly,
          ),
          const SizedBox(width: 8),
          ...typesAsync.maybeWhen(
            data: (types) => types.map((type) {
              final selected = filter.workoutTypeId == type.id;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(type.label),
                  selected: selected,
                  onSelected: (value) => notifier.setWorkoutType(value ? type.id : null),
                ),
              );
            }),
            orElse: () => const Iterable<Widget>.empty(),
          ),
        ],
      ),
    );
  }
}

class _WorkoutListTile extends ConsumerWidget {
  final Workout workout;

  const _WorkoutListTile({required this.workout});

  String _formatDuration(int? seconds) {
    if (seconds == null) return '--';
    final d = Duration(seconds: seconds);
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Dismissible(
      key: ValueKey(workout.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Theme.of(context).colorScheme.errorContainer,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: Theme.of(context).colorScheme.onErrorContainer),
      ),
      confirmDismiss: (_) async {
        return await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Delete workout?'),
                content: const Text('This can\'t be undone.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text('Delete'),
                  ),
                ],
              ),
            ) ??
            false;
      },
      onDismissed: (_) {
        ref.read(workoutActionsProvider).deleteWorkout(workout.id);
      },
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(workout.isFavorite ? Icons.star : Icons.fitness_center),
        ),
        title: Text(workout.name?.isNotEmpty == true ? workout.name! : workout.workoutTypeId),
        subtitle: Text(
          '${_formatDuration(workout.durationSeconds)}'
          '${workout.distanceMeters != null ? ' · ${(workout.distanceMeters! / 1000).toStringAsFixed(2)} km' : ''}'
          '${workout.calories != null ? ' · ${workout.calories!.round()} cal' : ''}',
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            final actions = ref.read(workoutActionsProvider);
            switch (value) {
              case 'favorite':
                actions.setFavorite(workout.id, !workout.isFavorite);
              case 'duplicate':
                actions.duplicateWorkout(workout.id);
              case 'edit':
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => WorkoutFormScreen(workoutId: workout.id),
                  ),
                );
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'favorite',
              child: Text(workout.isFavorite ? 'Unfavorite' : 'Mark favorite'),
            ),
            const PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
            const PopupMenuItem(value: 'edit', child: Text('Edit')),
          ],
        ),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => WorkoutFormScreen(workoutId: workout.id)),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.fitness_center, size: 48, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              'No workouts yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap + to log your first workout.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
