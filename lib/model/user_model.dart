class User {
  final int? id;  
  final String name;
  final String email;
  final String? phoneNumber;
  final String? role;

  User({
    this.id,  
    required this.name,
    required this.email,
    this.phoneNumber,
    this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      name: json["name"] ?? '',
      email: json["email"] ?? '',
      phoneNumber: json["phone_number"],
      role: json["role"],
    );
  }
 
 
  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone_number": phoneNumber,
    "role": role,
  };
} 


class UserProfile {
  final String name;
  final String? avatar;
  final String? email;

  UserProfile({required this.name, this.avatar, this.email});

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'],
      avatar: json['avatar'],
      email: json['email'],
    );
  } 
}