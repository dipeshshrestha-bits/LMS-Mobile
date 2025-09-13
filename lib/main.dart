import 'package:flutter/material.dart';
import 'package:lms_mobile/core/router/router_config.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/repository/course/course_list_repository.dart';
import 'package:lms_mobile/repository/mock_test_respostory.dart';
import 'package:lms_mobile/repository/subscription/strat_subscription_repository.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';
import 'package:lms_mobile/view_model/cart/cart_view_model.dart';
import 'package:lms_mobile/view_model/course/course_category_view_model.dart';
import 'package:lms_mobile/view_model/course/course_detail_view_model.dart';
import 'package:lms_mobile/view_model/course/course_list_view_model.dart';
import 'package:lms_mobile/view_model/subscription/start_subscription_view_model.dart';
import 'package:lms_mobile/view_model/zoom/zoom_view_model.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferenceServices.init();

  final authProvider = AuthProvider();
  await authProvider.loadUserFromPrefs();

  AppRouter.configure(authProvider);

  // // Initialize Zoom SDK
  // InitConfig initConfig = InitConfig(
  //   domain: "zoom.us",
  //   enableLog: true,
  // );
  // ZoomVideoSdk zoom = ZoomVideoSdk();
  // await zoom.initSdk(initConfig);

  runApp(MyApp(authProvider: authProvider));
}

class MyApp extends StatelessWidget {
  final AuthProvider authProvider;

  const MyApp({super.key, required this.authProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider(create: (_) => CourseViewModel()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => CourseCategoryViewModel()),
        ChangeNotifierProvider(
          create:
              (_) => CourseListViewModel(repository: CourseListRepository()),
        ),
        ChangeNotifierProvider(create: (_) => CartViewModel()),
        ChangeNotifierProvider(create: (_) => ZoomViewModel()),
        ChangeNotifierProvider(create: (_) => SubscriptionViewModel(repository: SubscriptionRepository())),
        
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
