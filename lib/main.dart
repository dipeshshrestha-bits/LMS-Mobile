import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/curveddashboard/curved_dashboard_screen.dart';
import 'package:lms_mobile/screens/dashboard_screen.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
     
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: { 
        '/':(context)=>LoginScreen(), 
        '/dashboard':(context)=>CurvedDashboardScreen()
      },
    );
  }
}