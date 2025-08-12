import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';
import 'package:lms_mobile/view/auth/signup_screen.dart';
import 'package:lms_mobile/view/cart/cart_screen.dart';
import 'package:lms_mobile/view/dashboard/dashboard.dart';
import 'package:lms_mobile/view/home/home_screen.dart';
import 'package:lms_mobile/view/library_screen.dart';
import 'package:lms_mobile/view/mock_test_screen/quiz_game_screen.dart';
import 'package:lms_mobile/view/onboarding/onboarding_screen.dart';
import 'package:lms_mobile/view/onboarding/splash_screen.dart';
import 'package:lms_mobile/view/profile/profile_screen.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';

class AppRouter {
  static late final GoRouter router;
  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

  static void configure(AuthProvider authProvider) {
    router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: '/splash',
      debugLogDiagnostics: true,
      refreshListenable: authProvider,
      redirect: (BuildContext context, GoRouterState state) async {
        final isLoggedIn = authProvider.user != null;
        final isOnboardingSeen = await SharedPreferenceServices.isOnboardingSeen();
        final currentPath = state.uri.path;

        debugPrint('''
Router Debug:
- Current path: $currentPath
- Logged in: $isLoggedIn
- Onboarding seen: $isOnboardingSeen
''');

        // Handle splash screen redirection
        if (currentPath == '/splash') {
          if (!isOnboardingSeen) return '/onboarding';
          return isLoggedIn ? '/dashboard' : '/login';
        }

        // Handle onboarding
        if (!isOnboardingSeen && currentPath != '/onboarding') {
          return '/onboarding';
        }

        // Handle authentication
        if (!isLoggedIn) {
          if (!['/login', '/signup', '/onboarding'].contains(currentPath)) {
            return '/login';
          }
        } else {
          if (['/login', '/signup', '/onboarding'].contains(currentPath)) {
            return '/dashboard';
          }
        }

        return null;
      },
      routes: [
        // Public routes
        GoRoute(
          path: '/splash',
          name: 'splash',
          builder: (context, state) => SplashScreen(showOnboarding: true),
        ),
        GoRoute(
          path: '/onboarding',
          name: 'onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/signup',
          name: 'signup',
          builder: (context, state) => const SignupScreen(),
        ),

        // Protected routes
        GoRoute(
          path: '/dashboard',
          name: 'dashboard',
          builder: (context, state) => CurvedDashboardScreen(),
          routes: [
             GoRoute(
              path: 'home',
              name: 'home',
              builder: (context, state) => const HomeScreen(),
            ),
            GoRoute(
              path: 'library',
              name: 'library',
              builder: (context, state) => const LibraryScreen(),
            ),
            GoRoute(
              path: 'cart',
              name: 'cart',
              builder: (context, state) =>  CartScreen(),
            ),
            GoRoute(
              path: 'quizgame',
              name: 'quizgame',
              builder: (context, state) => const QuizGame(),
            ),
            GoRoute(
              path: 'profile',
              name: 'profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Route not found: ${state.uri.path}',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go('/login'),
                child: const Text('Go to login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}