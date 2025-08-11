import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';
import 'package:lms_mobile/view/cart/cart_screen.dart';
import 'package:lms_mobile/view/dashboard/dashboard.dart';
import 'package:lms_mobile/view/library_screen.dart';
import 'package:lms_mobile/view/mock_test_screen/quiz_game_screen.dart';
import 'package:lms_mobile/view/onboarding/onboarding_screen.dart';
import 'package:lms_mobile/view/profile/profile_screen.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';

late GoRouter router;
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

void configureRouter(UserProvider userprovider) {
  router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/dashboard', // Home screen after login
    refreshListenable: userprovider,
    redirect: (context, state) async {
      final isLoggedIn = userprovider.user != null && !userprovider.isLoading;
      print(isLoggedIn);
      final currentPath = state.uri.path;

      final hasSeenOnboarding =
          await SharedPreferenceServices.isOnboardingSeen();

      print(
        'Redirect check -> currentPath: $currentPath, loggedIn: $isLoggedIn, seenOnboarding: $hasSeenOnboarding',
      );

      // 1. If user hasn't seen onboarding, always send to onboarding unless already there
      if (!hasSeenOnboarding) {
        if (currentPath != '/onboarding') {
          print('Redirecting to /onboarding');
          return '/onboarding';
        }
        return null;
      }

      // 2. If user is NOT logged in, redirect to login unless already there or onboarding
      if (!isLoggedIn) {
        if (currentPath != '/login' && currentPath != '/onboarding') {
          print('Redirecting to /login');
          return '/login';
        }
        return null;
      }

      // 3. If user is logged in and tries to go to login, onboarding or signup, redirect to dashboard
      if (isLoggedIn) {
        if (currentPath == '/login' ||
            currentPath == '/onboarding' ||
            currentPath == '/signup') {
          print('Redirecting to /dashboard');
          return '/dashboard';
        }
      }

      // Otherwise, no redirect
      return null;
    },
    errorBuilder: (context, state) {
      return Scaffold(body: Center(child: Text("Error: ${state.error}")));
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => CurvedDashboardScreen(),
      ),
      GoRoute(path: '/library', builder: (context, state) => LibraryScreen()),
      GoRoute(path: '/cart', builder: (context, state) => CartScreen()),
      GoRoute(path: '/quizgame', builder: (context, state) => QuizGame()),
      GoRoute(path: '/profile', builder: (context, state) => ProfileScreen()),
    ],
  );
}
