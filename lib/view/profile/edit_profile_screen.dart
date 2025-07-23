import 'package:flutter/material.dart';
import 'package:lms_mobile/view/profile/widget/edit_profile_widget.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.indigo.withOpacity(0.9),
        title: Padding(
          padding: const EdgeInsets.only(right: 60),
          child: Center(
            child: Text(
              "Profile Edit",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 25,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.maxFinite,
              decoration: BoxDecoration(color: Colors.indigo.withOpacity(0.9)),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 80,
                    backgroundColor: Colors.amber,
                    backgroundImage: AssetImage("assets/neplearn.png"),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            EditProfileWidget(
              label: "Name",
              hintText: "Enter your name",
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 20),
            EditProfileWidget(
              label: "Email",
              hintText: "Enter your Email",
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 20),
            EditProfileWidget(
              label: "Mobile*",
              hintText: "Enter your Phone Number",
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 20),
            EditProfileWidget(
              label: "Province*",
              hintText: "Enter your Phone Number",
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 50,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.indigo,
                ),
                child: Center(
                  child: Text(
                    "Save",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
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
