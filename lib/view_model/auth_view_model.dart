import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/model/user_model/user_model.dart';
import 'package:lms_mobile/view/auth/login_response.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  String? _token;
  bool _isLoading = false;
  String? _errorMessage;
  bool _registrationSuccess = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get registrationSuccess => _registrationSuccess;
  bool get isLoggedIn => _user != null && _token != null;

  final String _baseUrl = "https://lms.neptechpal.com.np/api/auth";

  get error => null;

  get successMessage => null;

  VoidCallback? onLogoutCallback;

  void setLogoutCallback(VoidCallback callback) {
    onLogoutCallback = callback;
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/login"),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({"email": email, "password": password}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 200) {
        final loginResponse = LoginResponseModel.fromJson(data);

        _user = loginResponse.data?.user;
        _token = loginResponse.data?.token;

        final prefs = await SharedPreferences.getInstance();

        if (_token != null) await prefs.setString('token', _token!);
        if (_user != null) {
          await prefs.setString('user', jsonEncode(_user!.toJson()));
        }

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = data["message"] ?? "Login failed";
      }
    } catch (e) {
      _errorMessage = "An error occurred: $e";
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> loadUserFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString('user');
    if (userString != null) {
      try {
        final Map<String, dynamic> userMap = jsonDecode(userString);
        _user = User.fromJson(userMap);
        notifyListeners();
      } catch (e) {
        // ignore
      }
    }
    _token = prefs.getString('token');
    notifyListeners();
  }

  Future<void> logout(dynamic navigatorKey) async {
    _user = null;
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user');
    notifyListeners();
  }

Future<void> registerUser({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
    required String confirmPassword,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    _user = null;
    _registrationSuccess = false; 
    notifyListeners();

    try {
      print('Registration request data:');
      print('fullName: $fullName');
      print('email: $email');
      print('phoneNumber: $phoneNumber');
      print('password length: ${password.length}');

      final response = await http.post(
        Uri.parse("$_baseUrl/register"),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "fullname": fullName,
          "email": email,
          "password": password,
          "cpassword": confirmPassword,
          "phone_number": phoneNumber,
        }),
      );

      print('Registration response status: ${response.statusCode}');
      print('Registration response body: ${response.body}');

      final data = jsonDecode(response.body);

      // Handle successful registration (200 or 201)
      if (response.statusCode == 200 || response.statusCode == 201) {
        bool isSuccess = false;

        if (data is Map<String, dynamic>) {
          // Check if status field exists and indicates success
          if (data.containsKey('status')) {
            isSuccess = data['status'] == 200 || 
                        data['status'] == 201 || 
                        data['status'] == 'success';
          } else {
            // If no status field, assume success for 200/201 status codes
            isSuccess = true;
          }
        }

        if (isSuccess) {
          if (data['data'] != null && data['data'] is Map) {
            try {
              _user = User.fromJson(data['data']);
            } catch (e) {
              print('Error parsing user data from response: $e');
              _user = User(
                id: null,
                name: fullName,
                email: email,
                phoneNumber: phoneNumber,
                role: null,
                emailVerifiedAt: null,
                createdAt: DateTime.now(),
                updatedAt: DateTime.now(),
              );
            }
          } else {
            _user = User(
              id: null,
              name: fullName,
              email: email,
              phoneNumber: phoneNumber,
              role: null,
              emailVerifiedAt: null,
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            );
          }

          _isLoading = false;
          _errorMessage = null;
          _registrationSuccess = true; // Set success flag
          print('Registration SUCCESS: User created, success flag set to true');
          notifyListeners();
          return; // Success - exit method
        }
      }

      // Handle validation errors and other errors
      String errorMessage = "Registration failed";

      if (data is Map<String, dynamic>) {
        // Priority 1: Check for direct message field
        if (data.containsKey('message') && data['message'] != null) {
          errorMessage = data['message'].toString();
        }
        // Priority 2: Check for validation errors in 'errors' field (Laravel style)
        else if (data.containsKey('errors') && data['errors'] is Map) {
          final validationErrors = data['errors'] as Map<String, dynamic>;
          
          for (var field in validationErrors.keys) {
            final fieldErrors = validationErrors[field];
            if (fieldErrors is List && fieldErrors.isNotEmpty) {
              errorMessage = "${fieldErrors[0].toString()}";
              break;
            } else if (fieldErrors is String) {
              errorMessage = fieldErrors;
              break;
            }
          }
        }
        // Priority 3: Check for validation errors in 'data' field
        else if (data.containsKey('data') && data['data'] is Map) {
          final validationErrors = data['data'] as Map<String, dynamic>;

          for (var field in validationErrors.keys) {
            final fieldErrors = validationErrors[field];
            if (fieldErrors is List && fieldErrors.isNotEmpty) {
              errorMessage = "${fieldErrors[0].toString()}";
              break;
            } else if (fieldErrors is String) {
              errorMessage = fieldErrors;
              break;
            }
          }
        }
        // Priority 4: Check for specific field errors directly in response
        else {
          final commonFields = ['email', 'password', 'phone_number', 'fullname', 'name'];
          for (String field in commonFields) {
            if (data.containsKey(field) && data[field] is List) {
              final fieldErrors = data[field] as List;
              if (fieldErrors.isNotEmpty) {
                errorMessage = "${fieldErrors[0].toString()}";
                break;
              }
            }
          }
        }
      }

      print('Registration FAILED: $errorMessage');
      _errorMessage = errorMessage;
      _user = null;
      _registrationSuccess = false; // Ensure success flag is false
      _isLoading = false;
      notifyListeners();

    } catch (e) {
      print('Registration network error: $e');
      _errorMessage = "Network error: Please check your connection and try again.";
      _user = null;
      _registrationSuccess = false; // Ensure success flag is false
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add method to reset registration state
  void resetRegistrationState() {
    _registrationSuccess = false;
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> get hasSeenOnboarding async {
    return await SharedPreferenceServices.isOnboardingSeen();
  }
}
