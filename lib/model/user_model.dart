class User {
  final String id;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? token;
  final bool? isVerified;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.token,
    required this.isVerified,
  });
  

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? json['_id'] ?? '',
      fullName: json['fullname'] ?? json['fullName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? json['phoneNumber'],
      token: json['token'],
      isVerified: json['isVerified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullname': fullName,
      'email': email,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (token != null) 'token': token,
      'password': '', // Will be set separately
      'cpassword': '', // Will be set separately
    };
  }

}
