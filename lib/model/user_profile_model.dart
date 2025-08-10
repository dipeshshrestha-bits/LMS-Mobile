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