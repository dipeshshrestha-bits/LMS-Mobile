import 'package:flutter/material.dart';
import 'package:lms_mobile/view/onboarding/onboarding_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>OnboardingScreen()));
    });
    return Scaffold(
      body: Center(

        child: Image.asset("assets/neplearnlogo.png"),

      ),
    );
  }
}