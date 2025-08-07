import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/model/login_response.dart';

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
}
