import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/view/auth/forgetPassword/forget_password.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';
import 'package:lms_mobile/view/auth/signup_screen.dart';
import 'package:lms_mobile/view/cart/cart_screen.dart';
import 'package:lms_mobile/view/cart/payment_screen.dart';
import 'package:lms_mobile/view/community/community_screen.dart';
import 'package:lms_mobile/view/dashboard/dashboard.dart';
import 'package:lms_mobile/view/home/home_screen.dart';
import 'package:lms_mobile/view/library/course/course_detail_screen.dart';
import 'package:lms_mobile/view/library/course/library_screen.dart';
import 'package:lms_mobile/view/library/pdf_view_screen.dart';
import 'package:lms_mobile/view/library/video_player_screen.dart';
import 'package:lms_mobile/view/library/zoom/meeting_screen.dart';
import 'package:lms_mobile/view/library/zoom/zoom_view.dart';
import 'package:lms_mobile/view/mock_test_screen/mock_test_screen.dart';
import 'package:lms_mobile/view/mock_test_screen/quiz_game_screen.dart';
import 'package:lms_mobile/view/onboarding/onboarding_screen.dart';
import 'package:lms_mobile/view/onboarding/splash_screen.dart';
import 'package:lms_mobile/view/profile/edit_profile_screen.dart';
import 'package:lms_mobile/view/profile/profile_screen.dart';
import 'package:lms_mobile/view/profile/setting_screen.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';

class AppRouter {
  static late final GoRouter router;
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static void configure(AuthProvider authProvider) {
    router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: '/splash',
      debugLogDiagnostics: true,
      refreshListenable: authProvider,
      redirect: (BuildContext context, GoRouterState state) {
        final currentPath = state.uri.path;
        final isLoggedIn = authProvider.user != null;

        if (currentPath == '/') {
          return '/splash';
        }

        if (!isLoggedIn) {
          if (![
            '/splash',
            '/onboarding',
            '/login',
            '/signup',
            '/forget-password',
          ].contains(currentPath)) {
            return '/login';
          }
        }
        return null;
      },
      routes: [
        GoRoute(
          path: '/splash',
          name: 'splash',
          pageBuilder:
              (context, state) => CustomTransitionPage(
                key: state.pageKey,
                child: SplashScreen(showOnboarding: true),
                transitionsBuilder: (
                  context,
                  animation,
                  secondaryAnimation,
                  child,
                ) {
                  return FadeTransition(opacity: animation, child: child);
                },
              ),
        ),
        GoRoute(
          path: '/onboarding',
          name: 'onboarding',
          pageBuilder:
              (context, state) => CustomTransitionPage(
                key: state.pageKey,
                child: const Onboarding(),
                transitionsBuilder: (
                  context,
                  animation,
                  secondaryAnimation,
                  child,
                ) {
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
        GoRoute(
          path: '/forget-password',
          name: 'forget-password',
          builder: (context, state) => const ForgetPassword(),
        ),
        GoRoute(
          path: '/dashboard',
          name: 'dashboard',
          builder: (context, state) => CurvedDashboardScreen(),
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (context, state) => const HomeScreen(),
            ),
            GoRoute(
              path: '/library',
              name: 'library',
              builder: (context, state) => const CategoryScreen(),
              routes: [
                GoRoute(
                  path: '/cart',
                  name: 'cart',
                  builder: (context, state) => const CartScreen(),
                ),

                GoRoute(
                  path: '/payment/:slug', // <-- ":slug" is a path parameter
                  name: 'payment',
                  builder: (context, state) {
                    final slug = state.pathParameters['slug']!;
                    return PaymentScreen(courseSlug: slug);
                  },
                ),

                GoRoute(
                  path: '/course-detail',
                  name: 'course-detail',
                  builder: (context, state) {
                    final courseSlug = state.extra as String? ?? '';
                    return CourseDetailScreen(courseSlug: courseSlug);
                  },
                ),

                GoRoute(
                  path: '/video/:videoUrl',
                  builder: (context, state) {
                    final videoUrl = Uri.decodeComponent(
                      state.pathParameters['videoUrl']!,
                    );
                    return VideoPlayerScreen(videoUrl: videoUrl);
                  },
                ),

                GoRoute(
                  path: '/pdf-viewer',
                  builder: (context, state) {
                    final url = state.extra as String;
                    return PdfViewerScreen(url: url);
                  },
                ),
              ],
            ),
            GoRoute(
              path: '/community',
              name: 'community',
              builder: (context, state) => const CommunityScreen(),
            ),
            GoRoute(
              path: '/quizgame',
              name: 'quizgame',
              builder: (context, state) => const QuizGame(),
              routes: [
                GoRoute(
                  path: '/mocktest',
                  name: 'mocktest',
                  builder: (context, state) {
                    final quizIndex =
                        int.tryParse(
                          state.uri.queryParameters['quizIndex'] ?? '0',
                        ) ??
                        0;
                    return MockTestScreen(quizIndex: quizIndex);
                  },
                ),
              ],
            ),
            GoRoute(
              path: '/zoom-video',
              name: 'zoom-video',
              builder: (context, state) {
                final args = state.extra as Map<String, dynamic>;
                return MeetingScreen(
                  sessionName: args['sessionName'],
                  sessionPassword: args['sessionPassword'],
                  jwtToken: args['jwtToken'],
                  displayName: args['displayName'],
                );
              },
            ),

            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (context, state) => const ProfileScreen(),
              routes: [
                GoRoute(
                  path: '/settings',
                  name: 'settings',
                  builder: (context, state) => const SettingScreen(),
                ),
                GoRoute(
                  path: '/editProfile',
                  name: 'editProfile',
                  builder: (context, state) => const EditProfileScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder:
          (context, state) => Scaffold(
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
