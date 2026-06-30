import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../domain/workout.dart';
import 'workout_providers.dart';

/// Single screen for both creating and editing a workout.
/// Pass [workoutId] to edit an existing one; omit it to create new.
class WorkoutFormScreen extends ConsumerStatefulWidget {
  final String? workoutId;

  const WorkoutFormScreen({super.key, this.workoutId});

  bool get isEditing => workoutId != null;

  @override
  ConsumerState<WorkoutFormScreen> createState() => _WorkoutFormScreenState();
}

class _WorkoutFormScreenState extends ConsumerState<WorkoutFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  final _distanceController = TextEditingController();

  String? _selectedTypeId;
  DateTime _startedAt = DateTime.now().subtract(const Duration(minutes: 30));
  DateTime _endedAt = DateTime.now();
  bool _isSubmitting = false;
  bool _initializedFromExisting = false;
  final List<String> _pendingPhotoPaths = [];

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    _distanceController.dispose();
    super.dispose();
  }

  void _initializeFromExisting(Workout w) {
    if (_initializedFromExisting) return;
    _initializedFromExisting = true;
    _nameController.text = w.name ?? '';
    _notesController.text = w.notes ?? '';
    _distanceController.text =
        w.distanceMeters != null ? (w.distanceMeters! / 1000).toString() : '';
    _selectedTypeId = w.workoutTypeId;
    _startedAt = w.startedAt;
    _endedAt = w.endedAt ?? w.startedAt;
    setState(() {});
  }

  Future<void> _pickDateTime({required bool isStart}) async {
    final initial = isStart ? _startedAt : _endedAt;
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (!mounted || date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (!mounted || time == null) return;

    final combined = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    if (!mounted) return;
    setState(() {
      if (isStart) {
        _startedAt = combined;
        if (_endedAt.isBefore(_startedAt)) _endedAt = _startedAt.add(const Duration(minutes: 30));
      } else {
        _endedAt = combined;
      }
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedTypeId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Select a workout type')),
      );
      return;
    }
    if (_endedAt.isBefore(_startedAt)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('End time must be after start time')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final actions = ref.read(workoutActionsProvider);
      final distanceKm = double.tryParse(_distanceController.text.trim());
      final distanceMeters = distanceKm != null ? distanceKm * 1000 : null;

      if (widget.isEditing) {
        await actions.updateWorkout(
          widget.workoutId!,
          name: _nameController.text.trim().isEmpty ? null : _nameController.text.trim(),
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
          workoutTypeId: _selectedTypeId,
          startedAt: _startedAt,
          endedAt: _endedAt,
          distanceMeters: distanceMeters,
        );
      } else {
        final workoutId = await actions.createWorkout(
          workoutTypeId: _selectedTypeId!,
          startedAt: _startedAt,
          endedAt: _endedAt,
          name: _nameController.text.trim().isEmpty ? null : _nameController.text.trim(),
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
          distanceMeters: distanceMeters,
        );
        if (_pendingPhotoPaths.isNotEmpty) {
          for (final localPath in _pendingPhotoPaths) {
            await actions.addWorkoutPhoto(workoutId, localPath);
          }
        }
      }

      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save workout: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final typesAsync = ref.watch(workoutTypesProvider);

    // When editing, wait for the existing workout to load once,
    // then seed the form fields from it.
    if (widget.isEditing && !_initializedFromExisting) {
      final detailAsync = ref.watch(workoutDetailProvider(widget.workoutId!));
      return detailAsync.when(
        data: (workout) {
          if (workout == null) {
            return Scaffold(
              appBar: AppBar(title: const Text('Workout')),
              body: const Center(child: Text('Workout not found')),
            );
          }
          // Defer state mutation to after this build completes.
          WidgetsBinding.instance.addPostFrameCallback((_) => _initializeFromExisting(workout));
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        },
        loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (e, s) => Scaffold(body: Center(child: Text('Error: $e'))),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.isEditing ? 'Edit workout' : 'New workout')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            typesAsync.when(
              data: (types) => DropdownButtonFormField<String>(
                initialValue: _selectedTypeId,
                decoration: const InputDecoration(labelText: 'Workout type'),
                items: types
                    .map((t) => DropdownMenuItem(value: t.id, child: Text(t.label)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedTypeId = value),
                validator: (value) => value == null ? 'Required' : null,
              ),
              loading: () => const LinearProgressIndicator(),
              error: (e, s) => Text('Failed to load workout types: $e'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name (optional)'),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Started'),
              subtitle: Text(_startedAt.toString()),
              trailing: const Icon(Icons.edit_calendar),
              onTap: () => _pickDateTime(isStart: true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Ended'),
              subtitle: Text(_endedAt.toString()),
              trailing: const Icon(Icons.edit_calendar),
              onTap: () => _pickDateTime(isStart: false),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _distanceController,
              decoration: const InputDecoration(labelText: 'Distance (km, optional)'),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(labelText: 'Notes (optional)'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            _buildPhotoSection(),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _isSubmitting ? null : _submit,
              child: _isSubmitting
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(widget.isEditing ? 'Save changes' : 'Save workout'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoSection() {
    if (widget.isEditing) {
      final photosAsync = ref.watch(workoutPhotosProvider(widget.workoutId!));
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Workout photos', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          photosAsync.when(
            data: (photos) => _buildPhotoList(
              paths: photos.map((p) => p.localPath ?? '').toList(),
              photos: photos,
            ),
            loading: () => const SizedBox(height: 100, child: Center(child: CircularProgressIndicator())),
            error: (error, stack) => Text('Failed to load photos: $error'),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _pickPhoto,
            icon: const Icon(Icons.camera_alt),
            label: const Text('Add photo'),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Workout photos', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        if (_pendingPhotoPaths.isEmpty)
          const Text('Take a photo after saving to attach it to the workout.')
        else
          _buildPhotoList(paths: _pendingPhotoPaths),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _pickPhoto,
          icon: const Icon(Icons.camera_alt),
          label: const Text('Add photo'),
        ),
      ],
    );
  }

  Widget _buildPhotoList({
    required List<String> paths,
    List<WorkoutPhoto>? photos,
  }) {
    if (paths.isEmpty) {
      return const Text('No photos yet.');
    }

    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: paths.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final path = paths[index];
          final photo = photos == null ? null : photos[index];
          return Stack(
            children: [
              Container(
                width: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                ),
                clipBehavior: Clip.hardEdge,
                child: path.isEmpty
                    ? const Center(child: Icon(Icons.photo, size: 32))
                    : Image.file(
                        File(path),
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.broken_image)),
                      ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    iconSize: 16,
                    color: Colors.white,
                    icon: const Icon(Icons.close),
                    onPressed: () async {
                      if (photo != null) {
                        await ref.read(workoutActionsProvider).removeWorkoutPhoto(photo.id);
                      } else {
                        setState(() {
                          _pendingPhotoPaths.removeAt(index);
                        });
                      }
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _pickPhoto() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 2048,
      imageQuality: 80,
    );
    if (image == null) return;

    if (widget.isEditing) {
      await ref.read(workoutActionsProvider).addWorkoutPhoto(widget.workoutId!, image.path);
    } else {
      setState(() {
        _pendingPhotoPaths.add(image.path);
      });
    }
  }
}
