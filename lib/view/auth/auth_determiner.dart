import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lms_mobile/screens/curveddashboard/curved_dashboard_screen.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';

class AuthDeterminer extends StatefulWidget {
  const AuthDeterminer({Key? key}) : super(key: key);

  @override
  State<AuthDeterminer> createState() => _AuthDeterminerState();
}

class _AuthDeterminerState extends State<AuthDeterminer> {
  bool _checking = true;
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      Navigator.of(context).pushReplacementNamed('/dashboard');
    } else {
      Navigator.of(context).pushReplacementNamed('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
