import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';
import 'package:lms_mobile/view/auth/signup_screen.dart';
import 'package:lms_mobile/view/cart/cart_screen.dart';
import 'package:lms_mobile/view/dashboard/dashboard.dart';
import 'package:lms_mobile/view/library_screen.dart';
import 'package:lms_mobile/view/mock_test_screen/quiz_game_screen.dart';
import 'package:lms_mobile/view/onboarding/onboarding_screen.dart';
import 'package:lms_mobile/view/onboarding/splash_screen.dart';
import 'package:lms_mobile/view/profile/profile_screen.dart';

import 'package:lms_mobile/view_model/auth_view_model.dart';

late GoRouter router;
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

void configureRouter(AuthProvider authProvider) {
  router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    refreshListenable: authProvider,
    redirect: (context, state) async {
      final isLoggedIn = authProvider.user != null && !authProvider.isLoading;
      final currentPath = state.uri.path;

      final hasSeenOnboarding =
          await SharedPreferenceServices.isOnboardingSeen();

      print(
        'Redirect check -> path: $currentPath, loggedIn: $isLoggedIn, seenOnboarding: $hasSeenOnboarding',
      );

      // 1. Onboarding not seen → always go there first
      if (!hasSeenOnboarding && currentPath != '/onboarding') {
        return '/onboarding';
      }

      // 2. Not logged in → only allow login, signup, onboarding, splash
      if (!isLoggedIn &&
          ![
            '/login',
            '/signup',
            '/onboarding',
            '/splash',
          ].contains(currentPath)) {
        return '/login';
      }

      // 3. Logged in → block access to login, signup, onboarding
      if (isLoggedIn &&
          ['/login', '/signup', '/onboarding'].contains(currentPath)) {
        return '/dashboard';
      }

      return null; // no redirect needed
    },
    errorBuilder: (context, state) {
      return Scaffold(body: Center(child: Text("Error: ${state.error}")));
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/splash',
        builder: (context, state) => SplashScreen(showOnboarding: true),
      ),
      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
      GoRoute(path: '/signup', builder: (context, state) => SignupScreen()),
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
