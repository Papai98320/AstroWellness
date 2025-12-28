import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Screens
import '../../features/auth/screens/login_screen.dart';
import '../../features/home/screens/dashboard_screen.dart';
import '../../features/home/screens/ai_chat_screen.dart';
import '../../features/home/screens/natal_chart_screen.dart';
import '../../features/home/screens/edit_profile_screen.dart';
import '../../features/home/screens/daily_horoscope_screen.dart';
import '../../features/onboarding/screens/birth_details_screen.dart';
import '../../features/birth_chart/birth_input_screen.dart';
import '../../features/birth_chart/chart_processing_screen.dart';
import '../../features/birth_chart/birth_chart_result_screen.dart';
import '../../features/consultation/question_selection_screen.dart';
import '../../features/consultation/ai_mapping_screen.dart';
import '../../features/consultation/answer_screen.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
    notifyListeners();
  }
  late final StreamSubscription<dynamic> _subscription;
  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final appRouter = GoRouter(
  initialLocation: '/',
  refreshListenable: GoRouterRefreshStream(FirebaseAuth.instance.authStateChanges()),
  redirect: (context, state) {
    final user = FirebaseAuth.instance.currentUser;
    final bool isLoggingIn = state.uri.toString() == '/';
    if (user == null && !isLoggingIn) return '/';
    if (user != null && isLoggingIn) return '/dashboard';
    return null;
  },
  routes: [
    GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/dashboard', builder: (context, state) => const DashboardScreen()),
    GoRoute(path: '/daily-horoscope', builder: (context, state) => const DailyHoroscopeScreen()),
    GoRoute(path: '/ai-chat', builder: (context, state) => const AIChatScreen()),
    GoRoute(path: '/edit-profile', builder: (context, state) => const EditProfileScreen()),
    GoRoute(path: '/natal-chart', builder: (context, state) => const NatalChartScreen()),
    GoRoute(path: '/onboarding', builder: (context, state) => const BirthDetailsScreen()),
    GoRoute(path: '/birth-chart-input', builder: (context, state) => const BirthInputScreen()),
    GoRoute(path: '/chart-processing', builder: (context, state) => const ChartProcessingScreen()),
    GoRoute(
      path: '/birth-chart-result',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>?;
        // Fix: Added fallback to empty map to resolve Type Mismatch
        return BirthChartResultScreen(chartData: data ?? {}); 
      },
    ),
    GoRoute(path: '/select-question', builder: (context, state) => const QuestionSelectionScreen()),
    GoRoute(path: '/ai-mapping', builder: (context, state) => const AIMappingScreen()),
    GoRoute(
      path: '/answer-screen',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>?;
        return AnswerScreen(chartData: data);
      },
    ),
  ],
);