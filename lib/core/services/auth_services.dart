import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/view/auth/login_response.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  final String baseUrl = "https://lms.neptechpal.com.np/api";

  

  Future<LoginResponseModel> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    final json = jsonDecode(response.body);

    if (response.statusCode == 200 && json['status'] == 200) {
      return LoginResponseModel.fromJson(json);
    } else {
      throw Exception(json['message'] ?? 'Login failed');
    }
  }

  Future<void> logOut() async {
    SharedPreferences prefs  = await SharedPreferences.getInstance();
    await prefs.clear();
  }
} 
 

class AuthUtils {

  static Future<void> logOut() async{ 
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
