import 'user_model.dart';

class LoginResponse {
  final User user;
  final String token;
  final String type;

  LoginResponse({
    required this.user,
    required this.token,
    required this.type,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      user: User.fromJson(json['user']),
      token: json['token'],
      type: json['type'],
    );
  }
}
