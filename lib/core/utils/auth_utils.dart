//these folder is for token/session 

//delete nahana 

import 'package:lms_mobile/core/services/onboarding_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthUtils { 

  static Future<void> LogOut() async{ 
    SharedPreferences prefs=await SharedPreferences.getInstance(); 
    await prefs.clear();
  } 

  static Future<bool> isLoggedIn() async{ 
     SharedPreferences prefs=await SharedPreferences.getInstance(); 
     String? token=prefs.getString("token"); 
     return token!=null && token.isNotEmpty;
  }

  double getPasswordStrength(String password) {
    if (password.isEmpty) return 0.0;

    double strength = 0.0;

    // Length check
    if (password.length >= 8) strength += 0.25;

    // Uppercase check
    if (password.contains(RegExp(r'[A-Z]'))) strength += 0.25;

    // Lowercase check
    if (password.contains(RegExp(r'[a-z]'))) strength += 0.25;

    // Number and special character check
    if (password.contains(RegExp(r'[0-9]')) &&
        password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      strength += 0.25;
    }

    return strength;
  }
}