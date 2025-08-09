import 'package:flutter/material.dart';
import 'package:lms_mobile/core/static/services/onboarding_services.dart';
import 'package:lms_mobile/provider/login_provider.dart';
import 'package:lms_mobile/provider/user_provider.dart';
import 'package:lms_mobile/repository/user_repository.dart';
import 'package:lms_mobile/screens/curveddashboard/curved_dashboard_screen.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

import 'package:lms_mobile/cart/provider/course_provider.dart';
import 'package:lms_mobile/screens/mockTest_Screens/provider/mock_test_provider.dart';

import 'package:lms_mobile/view/auth/auth_determiner.dart';
import 'package:lms_mobile/view/onboarding/onboarding_screen.dart';
import 'package:lms_mobile/view/onboarding/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool showOnboarding = !(await SharedPreferenceServices.isOnboardingSeen());

  final loginProvider = LoginProvider();
  await loginProvider.loadUserFromPrefs();

  runApp(MyApp(showOnboarding: showOnboarding, loginProvider: loginProvider));
}

class MyApp extends StatelessWidget {
  final bool showOnboarding;
  final LoginProvider loginProvider;

  const MyApp({
    super.key,
    required this.showOnboarding,
    required this.loginProvider,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<LoginProvider>.value(value: loginProvider),
        ChangeNotifierProvider(create: (_) => CourseProvider()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(
          create:
              (_) => UserProvider(
                userRepository: UserRepository(
                  baseUrl: 'https://lms.neptechpal.com.np',
                ),
              ),
        ),
      ],
      child: MaterialApp(
        title: 'LMS App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home:
            showOnboarding ? const OnboardingScreen() : const AuthDeterminer(),
        routes: {
          '/onboarding': (context) => const OnboardingScreen(),
          '/login': (context) => LoginScreen(),
          '/dashboard': (context) => CurvedDashboardScreen(),
        },
      ),
    );
  }
}
