import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceServices {
  static const String onboardingKey = 'onboarding_completed';
   static const String _isLoggedInKey = 'is_logged_in';

   static Future<void> init() async {
    final _prefs = await SharedPreferences.getInstance();  
  }

  // Check if onboarding was already completed
  static Future<bool> isOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('seenOnboarding') ?? false;
  }

   static Future<void> setOnboardingSeen(bool bool) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
  }

  static Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

 Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

 Future<String> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') ?? '';
  }
}