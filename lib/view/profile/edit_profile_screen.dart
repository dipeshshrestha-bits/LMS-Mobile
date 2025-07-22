import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 8),
                Text(
                  "Edit Profile",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            Container( 
              height: 100,
              width: double.maxFinite,
              decoration: BoxDecoration( 
                color: Colors.amber
              ),
              child: CircleAvatar( 
                radius: 50,
               backgroundImage: AssetImage("assets/neplearn.png"),
              ),  
              
            )
           
             
          ],
        ),
      ),
    );
  }
}
