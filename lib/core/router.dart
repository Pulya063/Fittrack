import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/auth_providers.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/workout/presentation/workout_list_screen.dart';
import '../features/gps_tracker/presentation/gps_tracker_screen.dart';
import '../features/nutrition/presentation/nutrition_screen.dart';
import '../features/nutrition/presentation/add_food_screen.dart';
import '../features/ai_coach/presentation/ai_coach_screen.dart';

/// Riverpod-aware router. Listens to [authStateProvider] via a
/// [Listenable] shim (GoRouterRefreshStream) so that whenever auth
/// state flips, go_router re-evaluates `redirect` and the user is
/// bounced to the right screen automatically — no manual
/// navigation calls scattered through sign-in/sign-out logic.
final routerProvider = Provider<GoRouter>((ref) {
  final authNotifier = GoRouterRefreshStream(ref.watch(authStateProvider.stream));
  ref.onDispose(authNotifier.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: authNotifier,
    redirect: (context, state) {
      final authState = ref.read(authStateProvider).valueOrNull;
      final loggingIn = state.matchedLocation == '/login';

      // Auth state hasn't resolved yet (still loading on cold
      // start) — don't redirect, show nothing/splash until it does.
      if (authState == null) return null;

      if (!authState.isAuthenticated && !loggingIn) return '/login';
      if (authState.isAuthenticated && loggingIn) return '/';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/', builder: (context, state) => const DashboardScreen()),
      GoRoute(path: '/workouts', builder: (context, state) => const WorkoutListScreen()),
      GoRoute(path: '/gps-tracker', builder: (context, state) => const GpsTrackerScreen()),
      GoRoute(path: '/nutrition', builder: (context, state) => const NutritionScreen()),
      GoRoute(path: '/nutrition/add', builder: (context, state) => const AddFoodScreen()),
      GoRoute(path: '/ai-coach', builder: (context, state) => const AiCoachScreen()),
    ],
  );
}, name: 'routerProvider');

/// Adapts a Stream into a [Listenable] so go_router's
/// `refreshListenable` can react to auth state changes emitted by
/// Riverpod's StreamProvider.
class GoRouterRefreshStream extends ChangeNotifier {
  late final Stream<dynamic> _stream;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    _stream = stream.asBroadcastStream();
    _stream.listen((_) => notifyListeners());
  }
}
