import 'package:flutter/material.dart';
import 'package:lms_mobile/core/router/router_config.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/core/services/zoom_service.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/repository/course/course_list_repository.dart';
import 'package:lms_mobile/repository/mock_test_respostory.dart';
import 'package:lms_mobile/repository/subscription/strat_subscription_repository.dart';
import 'package:lms_mobile/repository/zoom/zoom_repository.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';
import 'package:lms_mobile/view_model/cart/cart_view_model.dart';
import 'package:lms_mobile/view_model/course/course_category_view_model.dart';
import 'package:lms_mobile/view_model/course/course_detail_view_model.dart';
import 'package:lms_mobile/view_model/course/course_list_view_model.dart';
import 'package:lms_mobile/view_model/subscription/start_subscription_view_model.dart';
import 'package:lms_mobile/view_model/zoom/zoom_view_model.dart';
import 'package:provider/provider.dart';
import 'package:flutter_zoom_videosdk/native/zoom_videosdk.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Shared Preferences
  await SharedPreferenceServices.init();

  // Load user data
  final authProvider = AuthProvider();
  await authProvider.loadUserFromPrefs();

  // Configure App Router
  AppRouter.configure(authProvider);

  // Initialize Zoom SDK
  final zoomService = ZoomService();
  final initConfig = InitConfig(domain: "zoom.us", enableLog: true);
  try {
    await zoomService.initSdk(config: initConfig);
  } catch (e) {
    print("Zoom SDK initialization failed: $e");
  }

  // Initialize Zoom repository and ViewModel
  final zoomRepository = ZoomRepository(service: zoomService);
  final zoomViewModel = ZoomViewModel(zoomRepo: zoomRepository);
  zoomViewModel.onSdkReady(); // Hook up event listeners after SDK init

  runApp(MyApp(
    authProvider: authProvider,
    zoomViewModel: zoomViewModel,
  ));
}

class MyApp extends StatelessWidget {
  final AuthProvider authProvider;
  final ZoomViewModel zoomViewModel;

  const MyApp({
    super.key,
    required this.authProvider,
    required this.zoomViewModel,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider(create: (_) => CourseViewModel()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => CourseCategoryViewModel()),
        ChangeNotifierProvider(
          create: (_) => CourseListViewModel(
            repository: CourseListRepository(),
          ),
        ),
        ChangeNotifierProvider(create: (_) => CartViewModel()),

        // ✅ Use value for already initialized ZoomViewModel
        ChangeNotifierProvider.value(value: zoomViewModel),

        // ✅ SubscriptionViewModel with working repository
        ChangeNotifierProvider(
          create: (_) => SubscriptionViewModel(
            repository: SubscriptionRepository(NetworkApiService()),
          ),
        ),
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
