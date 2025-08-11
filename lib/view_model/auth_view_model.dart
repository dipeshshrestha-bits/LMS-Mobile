import 'package:flutter/foundation.dart';
import 'package:lms_mobile/model/user_model.dart';
import 'package:lms_mobile/repository/user_repository.dart'; 
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/core/services/auth_services.dart';
import 'package:lms_mobile/view/auth/login_response.dart';

import 'package:shared_preferences/shared_preferences.dart';

class UserProvider with ChangeNotifier {
  final UserRepository _userRepository;
  User? _user;
  bool _isLoading = false;
  String? _error;
  String? _successMessage;

  UserProvider({required UserRepository userRepository}) 
      : _userRepository = userRepository; 


  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get successMessage => _successMessage;

  Future<void> registerUser({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    _isLoading = true;
    _error = null;
    _successMessage = null;
    notifyListeners();

    try {
      final response = await _userRepository.register(
        fullName: fullName,
        email: email,
        password: password,
        confirmPassword: password,
        phoneNumber: phoneNumber,
      );

      if (response.isSuccess) {
        _user = response.data;
        _successMessage = response.message;
        _error = null;
      } else {
        _user = null;
        _error = response.message;
        _successMessage = null;
      }
    } catch (e) {
      _user = null;
      _error = 'An unexpected error occurred';
      _successMessage = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearMessages() {
    _error = null;
    _successMessage = null;
    notifyListeners();
  }
} 



class LoginProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  UserModel? _user;
  String? _token;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get user => _user;
  String? get token => _token;

  final String _baseUrl = "https://lms.neptechpal.com.np/api/auth";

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

        if (_token != null) {
          await prefs.setString('token', _token!);
        }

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
        _user = UserModel.fromJson(userMap);
        notifyListeners();
      } catch (e) {
        // silently ignore or log error if needed
      }
    }
  }

  Future<void> logout() async {
    _user = null;
    _token = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user');

    notifyListeners();
  }

  void LogOut(BuildContext context) async {
    await AuthUtils.logOut();
    Navigator.pushReplacementNamed(context, '/login');
  }
}
