import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../domain/food_entry.dart';
import 'nutrition_providers.dart';

const _uuid = Uuid();

class AddFoodScreen extends ConsumerStatefulWidget {
  const AddFoodScreen({super.key});

  @override
  ConsumerState<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends ConsumerState<AddFoodScreen>
    with SingleTickerProviderStateMixin {
  String? _imagePath;
  bool _isAnalyzing = false;
  FoodEntry? _aiResult;

  final _nameController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulseAnimation =
        Tween<double>(begin: 0.95, end: 1.05).animate(_pulseController);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _nameController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: source,
      maxWidth: 1024,
      imageQuality: 85,
    );
    if (image == null) return;
    setState(() {
      _imagePath = image.path;
      _aiResult = null;
    });
  }

  Future<void> _analyzeWithAi() async {
    if (_imagePath == null) return;
    setState(() => _isAnalyzing = true);
    try {
      final result = await FoodAiService.analyzeImage(_imagePath!);
      if (!mounted) return;
      setState(() {
        _aiResult = result;
        _nameController.text = result.name;
        _caloriesController.text = result.calories.round().toString();
        _proteinController.text = result.protein.round().toString();
        _carbsController.text = result.carbs.round().toString();
        _fatController.text = result.fat.round().toString();
      });
    } finally {
      if (mounted) setState(() => _isAnalyzing = false);
    }
  }

  void _save() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введіть назву страви')),
      );
      return;
    }
    final calories = double.tryParse(_caloriesController.text) ?? 0;
    final protein = double.tryParse(_proteinController.text) ?? 0;
    final carbs = double.tryParse(_carbsController.text) ?? 0;
    final fat = double.tryParse(_fatController.text) ?? 0;

    final entry = FoodEntry(
      id: _uuid.v4(),
      name: name,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
      imagePath: _imagePath,
      aiAnalyzed: _aiResult != null,
      timestamp: DateTime.now(),
    );

    ref.read(nutritionProvider.notifier).addEntry(entry);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1218),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1218),
        foregroundColor: Colors.white,
        title: const Text('Додати їжу'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              'Зберегти',
              style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Photo picker
          _ImagePickerSection(
            imagePath: _imagePath,
            onCamera: () => _pickImage(ImageSource.camera),
            onGallery: () => _pickImage(ImageSource.gallery),
          ),

          if (_imagePath != null) ...[
            const SizedBox(height: 16),
            // AI Analyze button
            _AiAnalyzeButton(
              isAnalyzing: _isAnalyzing,
              pulseAnimation: _pulseAnimation,
              onTap: _analyzeWithAi,
            ),
          ],

          if (_aiResult != null) ...[
            const SizedBox(height: 12),
            _AiResultBadge(result: _aiResult!),
          ],

          const SizedBox(height: 24),
          const Text(
            'Інформація про страву',
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
              fontSize: 13,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 12),
          _buildField(_nameController, 'Назва страви', Icons.restaurant),
          const SizedBox(height: 12),
          _buildField(
            _caloriesController,
            'Калорії (ккал)',
            Icons.local_fire_department,
            isNumber: true,
            accentColor: Colors.orangeAccent,
          ),
          const SizedBox(height: 16),
          const Text(
            'Макроелементи',
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
              fontSize: 13,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildField(
                  _proteinController,
                  'Білки (г)',
                  Icons.egg_alt,
                  isNumber: true,
                  accentColor: const Color(0xFF4FC3F7),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildField(
                  _carbsController,
                  'Вуглеводи (г)',
                  Icons.grain,
                  isNumber: true,
                  accentColor: const Color(0xFFFFB74D),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildField(
                  _fatController,
                  'Жири (г)',
                  Icons.opacity,
                  isNumber: true,
                  accentColor: const Color(0xFFEF5350),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool isNumber = false,
    Color accentColor = Colors.white54,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(8),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withAlpha(18)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: accentColor, fontSize: 12),
          prefixIcon: Icon(icon, color: accentColor, size: 18),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
      ),
    );
  }
}

class _ImagePickerSection extends StatelessWidget {
  final String? imagePath;
  final VoidCallback onCamera;
  final VoidCallback onGallery;

  const _ImagePickerSection({
    required this.imagePath,
    required this.onCamera,
    required this.onGallery,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onGallery,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(8),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: imagePath != null
                ? Colors.greenAccent.withAlpha(100)
                : Colors.white.withAlpha(20),
            width: 2,
          ),
        ),
        clipBehavior: Clip.hardEdge,
        child: imagePath != null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(File(imagePath!), fit: BoxFit.cover),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Row(
                      children: [
                        _ImageActionBtn(
                          icon: Icons.camera_alt,
                          onTap: onCamera,
                        ),
                        const SizedBox(width: 8),
                        _ImageActionBtn(
                          icon: Icons.photo_library,
                          onTap: onGallery,
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo,
                      size: 48, color: Colors.white.withAlpha(60)),
                  const SizedBox(height: 12),
                  Text(
                    'Додати фото їжі',
                    style: TextStyle(
                        color: Colors.white.withAlpha(80), fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton.icon(
                        onPressed: onCamera,
                        icon: const Icon(Icons.camera_alt,
                            size: 16, color: Colors.greenAccent),
                        label: const Text('Камера',
                            style: TextStyle(color: Colors.greenAccent)),
                      ),
                      TextButton.icon(
                        onPressed: onGallery,
                        icon: const Icon(Icons.photo_library,
                            size: 16, color: Colors.tealAccent),
                        label: const Text('Галерея',
                            style: TextStyle(color: Colors.tealAccent)),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

class _ImageActionBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ImageActionBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

class _AiAnalyzeButton extends StatelessWidget {
  final bool isAnalyzing;
  final Animation<double> pulseAnimation;
  final VoidCallback onTap;

  const _AiAnalyzeButton({
    required this.isAnalyzing,
    required this.pulseAnimation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: isAnalyzing ? pulseAnimation.value : 1.0,
          child: GestureDetector(
            onTap: isAnalyzing ? null : onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00B4D8), Color(0xFF48CAE4)],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00B4D8).withAlpha(80),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isAnalyzing)
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  else
                    const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    isAnalyzing ? 'AI аналізує...' : '✨ Проаналізувати AI',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AiResultBadge extends StatelessWidget {
  final FoodEntry result;

  const _AiResultBadge({required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.greenAccent.withAlpha(15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.greenAccent.withAlpha(60)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.greenAccent, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'AI розпізнав: ${result.name} • ${result.calories.round()} ккал',
              style: const TextStyle(color: Colors.greenAccent, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
