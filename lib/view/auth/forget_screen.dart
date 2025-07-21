import 'package:flutter/material.dart';
import 'package:lms_mobile/view/auth/reset_password_screen.dart';

class ForgetScreen extends StatelessWidget {
  const ForgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),

        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 55),
          child: Text(
            "Forget Password",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(
              "Forgot Password?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
            SizedBox(height: 20),
            Text(
              "Please enter your email to reset your password",
              style: TextStyle(fontSize: 17),
            ),
            SizedBox(height: 20),
            Text(
              "Email Address",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(width: 1, color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(width: 1, color: Colors.grey),
                ),
                contentPadding: EdgeInsets.only(top: 12),
                filled: true,
                fillColor: Colors.white30,
                border: InputBorder.none,
                prefixIcon: Icon(Icons.lock, color: Colors.black),
                hintText: "Enter your Email address",
                hintStyle: TextStyle(color: Colors.grey),
              ),
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 20,),
            InkWell(
              onTap: (){ 
                Navigator.push(context, MaterialPageRoute(builder: (_)=>ResetPasswordScreen()));
              },
              child: Container(
                height: 50,
                width: double.maxFinite,
                decoration: BoxDecoration( 
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Center(
                  child: Text(
                    "Reset Password",
                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: Colors.white),
                  ),
                ),
                
              ),
            ),
          ],
        ),
      ),
    );
  }
}
