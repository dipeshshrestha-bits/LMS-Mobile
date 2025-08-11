
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceServices {
  static const String onboardingKey = 'onboarding_completed';

  // Set onboarding as completed
  static Future<void> setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(onboardingKey, true);
  }

  // Check if onboarding was already completed
  static Future<bool> isOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(onboardingKey) ?? false;
  }
}