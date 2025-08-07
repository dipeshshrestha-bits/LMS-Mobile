// import 'package:flutter/material.dart';

// class SignupScreen extends StatelessWidget {
//   const SignupScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Text(
//                   "SignIn To Your Account",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
//                 ),
//               ],
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Text(
//                   "Enter Your Name",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                 ),
//               ],
//             ),
//             TextFormField(
//               decoration: InputDecoration(
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(width: 1, color: Colors.black),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(width: 1, color: Colors.grey),
//                 ),
//                 contentPadding: EdgeInsets.only(top: 12),
//                 filled: true,
//                 fillColor: Colors.white30,
//                 border: InputBorder.none,
//                 prefixIcon: Icon(Icons.person, color: Colors.black),
//                 hintText: "Enter your name",
//                 hintStyle: TextStyle(color: Colors.grey),
//               ),
//               style: TextStyle(color: Colors.grey),
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Text(
//                   "Enter Your email",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                 ),
//               ],
//             ),
//             TextFormField(
//               decoration: InputDecoration(
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(width: 1, color: Colors.black),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(width: 1, color: Colors.grey),
//                 ),
//                 contentPadding: EdgeInsets.only(top: 12),
//                 filled: true,
//                 fillColor: Colors.white30,
//                 border: InputBorder.none,
//                 prefixIcon: Icon(Icons.email, color: Colors.black),
//                 hintText: "Enter your email",
//                 hintStyle: TextStyle(color: Colors.grey),
//               ),
//               style: TextStyle(color: Colors.grey),
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Text(
//                   "Enter Your Phone number",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                 ),
//               ],
//             ),
//             TextFormField(
//               decoration: InputDecoration(
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(width: 1, color: Colors.black),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(width: 1, color: Colors.grey),
//                 ),
//                 contentPadding: EdgeInsets.only(top: 12),
//                 filled: true,
//                 fillColor: Colors.white30,
//                 border: InputBorder.none,
//                 prefixIcon: Icon(
//                   Icons.phone_android_outlined,
//                   color: Colors.black,
//                 ),
//                 hintText: "Enter your Phone Number",
//                 hintStyle: TextStyle(color: Colors.grey),
//               ),
//               style: TextStyle(color: Colors.grey),
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Text(
//                   "Enter Your Password",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
//                 ),
//               ],
//             ),
//             TextFormField(
//               decoration: InputDecoration(
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(width: 1, color: Colors.black),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(width: 1, color: Colors.grey),
//                 ),
//                 contentPadding: EdgeInsets.only(top: 12),
//                 filled: true,
//                 fillColor: Colors.white30,
//                 border: InputBorder.none,
//                 prefixIcon: Icon(Icons.lock, color: Colors.black),
//                 hintText: "Create your password",
//                 hintStyle: TextStyle(color: Colors.grey),
//               ),
//               style: TextStyle(color: Colors.grey),
//             ),
//             SizedBox(height: 30),

//             Container(
//               height: 50,
//               width: double.maxFinite,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 color: Colors.indigo,
//               ),
//               child: Center(
//                 child: Text(
//                   "Sign up ",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text("Already have an account?",style: TextStyle(fontSize: 17),),

//                 InkWell( 
//                   onTap: (){ 
//                     Navigator.pop(context);
//                   },
//                   child: Text("Login Now", style: TextStyle(color: Colors.blueAccent,fontSize:17 ))),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}