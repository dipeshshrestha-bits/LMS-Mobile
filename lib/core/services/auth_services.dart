import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/view/auth/login_response.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthServices {
  final String baseUrl = "https://lms.neptechpal.com.np/api";
  final NetworkApiService _apiService = NetworkApiService();

  Future<LoginResponseModel> login(String email, String password) async {
    final Map<String, dynamic> data = {
      'email': email,
      'password': password,
    };

    final ApiResponse<dynamic> response = await _apiService.postResponse(
      "$baseUrl/auth/login",
      data,
    );

    if (response.success) {
      if (response.data['token'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", response.data['token']);
      }

      return LoginResponseModel.fromJson(response.data);
    } else {
      throw Exception(response.message ?? "Login failed");
    }
  }

  Future<void> logOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}


class AuthUtils {

  static Future<void> logOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    return token != null && token.isNotEmpty;
  }

  double getPasswordStrength(String password) {
    if (password.isEmpty) return 0.0;

    double strength = 0.0;
    if (password.length >= 8) strength += 0.25;
    if (password.contains(RegExp(r'[A-Z]'))) strength += 0.25;
    if (password.contains(RegExp(r'[a-z]'))) strength += 0.25;
    if (password.contains(RegExp(r'[0-9]')) &&
        password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      strength += 0.25;
    }
    return strength;
  }
}
