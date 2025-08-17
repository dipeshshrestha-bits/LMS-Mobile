import 'package:flutter/material.dart';
import 'package:lms_mobile/core/router/router_config.dart';
import 'package:lms_mobile/core/services/course_services.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/repository/course_repository.dart';
import 'package:lms_mobile/repository/mock_test_respostory.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';
import 'package:lms_mobile/view_model/course/course_category_view_model.dart';
import 'package:lms_mobile/view_model/course_view_mdoel.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferenceServices.init();

  // Load Auth data before app starts
  final authProvider = AuthProvider();
  await authProvider.loadUserFromPrefs();

  // Setup Router with auth state
  AppRouter.configure(authProvider);

  runApp(MyApp(authProvider: authProvider));
}

class MyApp extends StatelessWidget {
  final AuthProvider authProvider;

  const MyApp({super.key, required this.authProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // AuthProvider
        ChangeNotifierProvider.value(value: authProvider),

        // CourseProvider (global)
        ChangeNotifierProvider(
          create: (_) => CourseProvider(
            courseRepository: CourseRepository(
              courseService: CourseService(),
            ),
          ),
        ),

      
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => CourseCategoryViewModel()),
      ],
      child: MaterialApp.router(
        title: 'LMS App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
