import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceServices {
  static const String onboardingKey = 'onboarding_completed';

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
}