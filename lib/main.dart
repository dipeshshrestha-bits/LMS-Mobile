import 'package:flutter/material.dart';
import 'package:lms_mobile/cart/provider/course_provider.dart';
import 'package:lms_mobile/core/static/services/onboarding_services.dart';
import 'package:lms_mobile/provider/login_provider.dart';
import 'package:lms_mobile/provider/user_provider.dart';
import 'package:lms_mobile/repository/user_repository.dart';
import 'package:lms_mobile/screens/curveddashboard/curved_dashboard_screen.dart';

import 'package:lms_mobile/screens/mockTest_Screens/provider/mock_test_provider.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';

import 'package:lms_mobile/view/onboarding/onboarding_screen.dart';
import 'package:lms_mobile/view/onboarding/splash_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool showOnboarding = !(await SharedPreferenceServices.isOnboardingSeen());

  runApp(MyApp(showOnboarding: showOnboarding));
}

class MyApp extends StatelessWidget {
  final bool showOnboarding;
  const MyApp({super.key, required this.showOnboarding});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ 
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => CourseProvider()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_)=> UserProvider(userRepository: UserRepository(baseUrl: 'https://lms.neptechpal.com.np') ))
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        //    home: showOnboarding
        // ?const OnboardingScreen()
        // :const  SplashScreen(),

        debugShowCheckedModeBanner: false,
        initialRoute: "/",
        routes: {
          '/': (context) => SplashScreen(showOnboarding: showOnboarding),
          '/onboarding': (context) => const OnboardingScreen(),
          '/login':
              (context) => LoginScreen(), // <-- Add your login screen
          '/dashboard': (context) => CurvedDashboardScreen(),
        },
      ),
    );
  }
}
