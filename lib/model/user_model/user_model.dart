class User {
  final int? id;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? role;
  final String? emailVerifiedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  User({
    this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.role,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      name: json["name"] ?? json["fullname"] ?? "",
      email: json["email"] ?? "",
      phoneNumber: json["phone_number"],
      role: json["role"],
      emailVerifiedAt: json["email_verified_at"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }

  Map<String, dynamic> toJson({bool forRegistration = false}) => {
    "id": id,
    "fullname": forRegistration ? name : null,
    "name": forRegistration ? null : name,
    "email": email,
    "phone_number": phoneNumber,
    "role": role,
    "email_verified_at": emailVerifiedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
