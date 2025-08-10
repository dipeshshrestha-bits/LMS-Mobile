import 'package:flutter/foundation.dart';
import 'package:lms_mobile/model/user_model.dart';
import 'package:lms_mobile/repository/user_repository.dart';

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