//these folder is for token/session 

//delete nahana 

import 'package:lms_mobile/core/static/services/onboarding_services.dart';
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
}