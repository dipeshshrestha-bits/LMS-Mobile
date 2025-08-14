import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.showOnboarding});

  final bool showOnboarding;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final authProvider = context.read<AuthProvider>();
    final seenOnboarding = await SharedPreferenceServices.isOnboardingSeen();

    if (!seenOnboarding) {
      context.goNamed('onboarding');
    } else if (authProvider.user != null) {
      context.goNamed('dashboard');
    } else {
      context.goNamed('login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset("assets/onboarding/lms.png"),
      ),
    );
  }
}