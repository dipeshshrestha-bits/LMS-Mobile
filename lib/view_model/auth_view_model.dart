import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/view/auth/login_response.dart';
// import 'package:lms_mobile/view/auth/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  String? _token;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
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
        if (_user != null)
          await prefs.setString('user', jsonEncode(_user!.toJson()));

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
        _user = UserModel.fromJson(userMap);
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
    
    // Call the logout callback if it exists
    // onLogoutCallback?.call();

    
  //   if (navigatorKey.currentContext != null) {
  //   GoRouter.of(navigatorKey.currentContext!).go(
  //     '/login',
  //     extra: 'fromLogout', // This tells the redirect to skip
  //   );
  // }
  }

  Future<void> registerUser({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
    required String confirmPassword
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/register"),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "name": fullName,
          "email": email,
          "password": password,
          "confirmpassword":confirmPassword,
          "phone": phoneNumber,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['status'] == true) {
          // Handle successful registration
          final loginResponse = LoginResponseModel.fromJson(data);
          
          _user = loginResponse.data?.user;
          _token = loginResponse.data?.token;

          final prefs = await SharedPreferences.getInstance();
          if (_token != null) await prefs.setString('token', _token!);
          if (_user != null) await prefs.setString('user', jsonEncode(_user!.toJson()));

          _isLoading = false;
          notifyListeners();
        } else {
          _errorMessage = data["message"] ?? "Registration failed";
          _isLoading = false;
          notifyListeners();
        }
      } else {
        _errorMessage = data["message"] ?? "Registration failed";
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = "An error occurred: ${e.toString()}";
      _isLoading = false;
      notifyListeners();
    }
  }

  Future <bool> get hasSeenOnboarding async {
    return await SharedPreferenceServices.isOnboardingSeen();
  }
}