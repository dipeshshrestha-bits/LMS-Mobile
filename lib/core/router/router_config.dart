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
import 'package:lms_mobile/view/profile/setting_screen.dart';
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

        // Always start with splash screen
        if (currentPath != '/splash' && 
            !['/onboarding', '/login', '/signup', '/dashboard'].contains(currentPath)) {
          return '/splash';
        }

        // After splash screen, handle redirection
        if (currentPath == '/splash') {
          if (!isOnboardingSeen) {
            // Show onboarding for first-time users
            await Future.delayed(const Duration(seconds: 2)); // Splash duration
            return '/onboarding';
          } else {
            // For returning users, go to appropriate screen after splash
            await Future.delayed(const Duration(seconds: 2)); // Splash duration
            return isLoggedIn ? '/dashboard' : '/login';
          }
        }

        // Handle onboarding completion
        if (currentPath == '/onboarding') {
          await SharedPreferenceServices.setOnboardingSeen(true);
          return isLoggedIn ? '/dashboard' : '/login';
        }

        // Handle authentication
        if (!isLoggedIn) {
          if (!['/login', '/signup', '/onboarding', '/splash'].contains(currentPath)) {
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
        // Splash Screen (always shown first)
        GoRoute(
          path: '/splash',
          name: 'splash',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: SplashScreen(showOnboarding: true),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        ),

        // Onboarding Screen (only for first-time users)
        GoRoute(
          path: '/onboarding',
          name: 'onboarding',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const OnboardingScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              );
            },
          ),
        ),

        // Auth Routes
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

        // Main App Routes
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
              builder: (context, state) => CartScreen(),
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
              routes: [
                GoRoute(
                  path: '/settings',
                  name: 'settings',
                  builder: (context, state) => const SettingScreen(),
                ),
              ],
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