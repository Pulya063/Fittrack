import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../domain/food_entry.dart';

const _uuid = Uuid();

/// In-memory store for today's food entries (stub — no persistence).
class NutritionNotifier extends StateNotifier<List<FoodEntry>> {
  NutritionNotifier() : super(_seedEntries());

  void addEntry(FoodEntry entry) {
    state = [...state, entry];
  }

  void removeEntry(String id) {
    state = state.where((e) => e.id != id).toList();
  }

  static List<FoodEntry> _seedEntries() => [
        FoodEntry(
          id: _uuid.v4(),
          name: 'Вівсянка з ягодами',
          calories: 320,
          protein: 12,
          carbs: 54,
          fat: 6,
          aiAnalyzed: true,
          timestamp: DateTime.now().subtract(const Duration(hours: 4)),
        ),
        FoodEntry(
          id: _uuid.v4(),
          name: 'Курка з овочами',
          calories: 480,
          protein: 38,
          carbs: 22,
          fat: 14,
          aiAnalyzed: false,
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        ),
      ];
}

final nutritionProvider =
    StateNotifierProvider<NutritionNotifier, List<FoodEntry>>(
  (ref) => NutritionNotifier(),
);

final todayCaloriesProvider = Provider<double>((ref) {
  final entries = ref.watch(nutritionProvider);
  return entries.fold(0.0, (sum, e) => sum + e.calories);
});

final todayMacrosProvider =
    Provider<({double protein, double carbs, double fat})>((ref) {
  final entries = ref.watch(nutritionProvider);
  return (
    protein: entries.fold(0.0, (s, e) => s + e.protein),
    carbs: entries.fold(0.0, (s, e) => s + e.carbs),
    fat: entries.fold(0.0, (s, e) => s + e.fat),
  );
});

/// Stub AI food analysis service.
/// Returns fake nutrition data after a short delay.
class FoodAiService {
  static const _stubResults = [
    (
      name: 'Куряча грудка з рисом',
      calories: 420.0,
      protein: 35.0,
      carbs: 48.0,
      fat: 8.0
    ),
    (
      name: 'Грецький салат',
      calories: 280.0,
      protein: 9.0,
      carbs: 18.0,
      fat: 19.0
    ),
    (
      name: 'Вегетаріанська піца',
      calories: 560.0,
      protein: 18.0,
      carbs: 72.0,
      fat: 22.0
    ),
    (name: 'Банан', calories: 90.0, protein: 1.1, carbs: 23.0, fat: 0.3),
    (
      name: 'Омлет з сиром',
      calories: 340.0,
      protein: 22.0,
      carbs: 4.0,
      fat: 26.0
    ),
  ];

  static Future<FoodEntry> analyzeImage(String imagePath) async {
    // Simulate AI network call
    await Future.delayed(const Duration(milliseconds: 1800));
    final result = _stubResults[DateTime.now().millisecond % _stubResults.length];
    return FoodEntry(
      id: _uuid.v4(),
      name: result.name,
      calories: result.calories,
      protein: result.protein,
      carbs: result.carbs,
      fat: result.fat,
      imagePath: imagePath,
      aiAnalyzed: true,
      timestamp: DateTime.now(),
    );
  }
}
