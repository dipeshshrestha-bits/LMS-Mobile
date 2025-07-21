import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(
              "Set a New Password",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 20),
            Text(
              "Create a New password. Ensure it differs from \n previous ones for security",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
            ),
            SizedBox(height: 20),
            Text(
              "New Password",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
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
                hintText: "Enter your Password",
                hintStyle: TextStyle(color: Colors.grey),
              ),
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 20),
            Text(
              "New Password",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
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
                hintText: "Enter your Password",
                hintStyle: TextStyle(color: Colors.grey),
              ),
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 20),
            Container(
              height: 50,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(10),
              ),

              child: Center(
                child: Text(
                  "Set Password",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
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
