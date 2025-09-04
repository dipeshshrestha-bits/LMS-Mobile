import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceServices {
  static const String onboardingKey = 'onboarding_completed';
   static const String _isLoggedInKey = 'is_logged_in';
   static const String _cartKey = 'cart_subjects';

   static Future<void> init() async {
    final _prefs = await SharedPreferences.getInstance();  
  }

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


  // Cart methods

  /// Save cart subjects list (List<String>)
  static Future<void> saveCart(List<String> cartSubjects) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_cartKey, cartSubjects);
  }

  /// Get cart subjects list, returns empty list if none saved
  static Future<List<String>> getCart() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_cartKey) ?? [];
  }

  /// Clear cart data
  static Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }
  
}