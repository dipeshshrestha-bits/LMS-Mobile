import 'package:flutter/material.dart';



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
    Future.delayed(const Duration(seconds: 2), () {
      if (widget.showOnboarding) {
        Navigator.pushReplacementNamed(context, '/onboarding');
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    // Future.delayed(Duration(seconds: 3),(){
    //   Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>LoginScreen()));
    // });
    return Scaffold(
      body: Center(

        child: Image.asset("assets/neplearnlogo.png"),

      ),
    );
  }
}