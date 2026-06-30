import 'package:equatable/equatable.dart';

class FoodEntry extends Equatable {
  final String id;
  final String name;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final String? imagePath;
  final bool aiAnalyzed;
  final DateTime timestamp;

  const FoodEntry({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    this.imagePath,
    this.aiAnalyzed = false,
    required this.timestamp,
  });

  @override
  List<Object?> get props =>
      [id, name, calories, protein, carbs, fat, imagePath, aiAnalyzed, timestamp];
}
