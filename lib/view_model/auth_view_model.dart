import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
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

  final NetworkApiService _apiService = NetworkApiService();
  final String _baseUrl = "https://lms.neptechpal.com.np/api/auth";

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get registrationSuccess => _registrationSuccess;
  bool get isLoggedIn => _user != null && _token != null;

  VoidCallback? onLogoutCallback;
  void setLogoutCallback(VoidCallback callback) => onLogoutCallback = callback;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final ApiResponse<dynamic> response = await _apiService.postResponse(
        "$_baseUrl/login",
        {"email": email, "password": password},
      );

      if (response.success) {
        final loginResponse = LoginResponseModel.fromJson(response.data);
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
        _errorMessage = response.message ?? "Login failed";
      }
    } catch (e) {
      _errorMessage = "Network error: $e";
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> forgetPassword(String email) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final ApiResponse<dynamic> response = await _apiService.postResponse(
        "$_baseUrl/forgot-password",
        {"email": email},
      );

      if (response.success) {
        _isLoading = false;
        notifyListeners();
        return true; // success
      } else {
        _errorMessage = response.message ?? "Failed to send reset email";
      }
    } catch (e) {
      _errorMessage = "Network error: $e";
    }

    _isLoading = false;
    notifyListeners();
    return false;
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
      final ApiResponse<dynamic> response = await _apiService
          .postResponse("$_baseUrl/register", {
            "fullname": fullName,
            "email": email,
            "password": password,
            "cpassword": confirmPassword,
            "phone_number": phoneNumber,
          });

      if (response.success) {
        _user =
            response.data != null && response.data is Map
                ? User.fromJson(response.data)
                : User(
                  id: null,
                  name: fullName,
                  email: email,
                  phoneNumber: phoneNumber,
                  role: null,
                  emailVerifiedAt: null,
                  createdAt: DateTime.now(),
                  updatedAt: DateTime.now(),
                );
        _registrationSuccess = true;
        _errorMessage = null;
      } else {
        _errorMessage = response.message ?? "Registration failed";
        _registrationSuccess = false;
        _user = null;
      }
    } catch (e) {
      _errorMessage =
          "Network error: Please check your connection and try again.";
      _user = null;
      _registrationSuccess = false;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user');
    notifyListeners();
    if (onLogoutCallback != null) onLogoutCallback!();
  }

  Future<void> loadUserFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString('user');
    if (userString != null) {
      try {
        final Map<String, dynamic> userMap = jsonDecode(userString);
        _user = User.fromJson(userMap);
      } catch (e) {
        // ignore
      }
    }
    _token = prefs.getString('token');
    notifyListeners();
  }

  void resetRegistrationState() {
    _registrationSuccess = false;
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> get hasSeenOnboarding async {
    return await SharedPreferenceServices.isOnboardingSeen();
  }

  
}
