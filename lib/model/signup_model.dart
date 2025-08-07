class User {
  final String id;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? token;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.token,
  });
}


// factory User.fromJson(Map<String, dynamic> json){
//   return User(id: json['id']?? json['_id'] ?? '',
//    fullName: json['fullname'] ?? '',
//     email: json['email'] ?? '', 
//     phoneNumber:  json['phone_number'] ?? '',
//       token:  json['token'] ?? '');
// }

// Map<String, dynamic> toJson(){
//   return {
//      'fullname': fullName,
//       'email': email,
//       'phone_number': phoneNumber,
//       'password': '', // Will be set separately
//       'cpassword': '', // Will be set separately
//   };
// }