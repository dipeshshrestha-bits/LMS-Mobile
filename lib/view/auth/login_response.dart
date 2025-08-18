import 'package:lms_mobile/model/user_model/user_model.dart';

class LoginResponseModel {
  LoginResponseModel({
    required this.status,
    required this.data,
    required this.message,
  });

  final int? status;
  final Data? data;
  final String? message;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      status: json["status"],
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
      message: json["message"],
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
    "message": message,
  };
}

class Data {
  Data({
    required this.user,
    required this.token,
    required this.type,
  });

  final User? user;
  final String? token;
  final String? type;

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      token: json["token"],
      type: json["type"],
    );
  }

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "token": token,
    "type": type,
  };
}
