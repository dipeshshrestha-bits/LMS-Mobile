import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/model/api%20response/api_response.dart';
import 'package:lms_mobile/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserRepository {
  String baseUrl = 'https://lms.neptechpal.com.np';

  UserRepository({required this.baseUrl});

  Future<ApiResponse<User>> register({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    required String phoneNumber,
  }) async {
    final url = Uri.parse('$baseUrl/api/auth/register');

    try {
      final requestBody = json.encode({
        'fullname': fullName,
        'email': email,
        'password': password,
        'confirmpassword': confirmPassword,
        'phone_number': phoneNumber,
      });

      print('Register request body: $requestBody');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: requestBody,
      );

      print('Register response: ${response.body}');
      final responseData = json.decode(response.body);

      dynamic responseBody = responseData;
      if (responseData is List) {
        if (responseData.isNotEmpty) {
          responseBody = responseData.first;
        } else {
          responseBody = {};
        }
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResponse<User>.fromJson({
          'status': response.statusCode,
          'data': responseBody,
          'message': 'Registration successful',
        }, (data) => User.fromJson(data ?? {}));
      } else {
        // Improved error extraction from nested response
        String errorMessage = 'Registration failed';

        if (responseBody is Map) {
          if (responseBody.containsKey('message')) {
            errorMessage = responseBody['message'];
          }
          if (responseBody.containsKey('data')) {
            final dataErrors = responseBody['data'];
            if (dataErrors is Map) {
              for (var key in dataErrors.keys) {
                final messages = dataErrors[key];
                if (messages is List && messages.isNotEmpty) {
                  errorMessage = messages[0];
                  break;
                }
              }
            }
          }
        }

        return ApiResponse<User>(
          status: response.statusCode,
          message: errorMessage,
        );
      }
    } catch (e) {
      return ApiResponse<User>(
        status: 500,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

    Future<void> saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', name);
  }
}