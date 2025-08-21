import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xffF1F5F9)),
      backgroundColor: Color(0xffF1F5F9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(flex: 1),
              const Text("Forget Password"),
              SizedBox(height: 5),
              const Text("Please enter your email to reset your password"),
              SizedBox(height: 20),
              Text("Email Address"),
              SizedBox(height: 10),
              Form(child: Column(children: [TextFormField()])),
              Spacer(flex: 4),
            ],
          ),
        ),
      ),
    );
  }
}
