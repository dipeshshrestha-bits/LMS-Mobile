import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/dashboard_screen.dart';
import 'package:lms_mobile/view/profile/blocked_screen.dart';
import 'package:lms_mobile/view/profile/change_password_screen.dart';


import 'package:lms_mobile/view/profile/widget/setting_listtile_widget.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_)=>DashboardScreen()));
          },
          child: Icon(Icons.arrow_back,color: Colors.white,)),
        // iconTheme: IconThemeData(color: Colors.white),
      //   leading: IconButton(onPressed: (){
      //     Navigator.push(context, MaterialPageRoute(builder: (_)=>ProfileScreen(),fullscreenDialog: true));
      //   }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
       backgroundColor: Colors.indigo,
      
        title: Text(
          "Setting",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500,color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          SizedBox(height: 10,),
          SettingListtileWidget(
            onPress: () {
              Navigator.push(context, MaterialPageRoute(builder: (_)=>ChangePasswordScreen()));
            },
            title: "Change Password",
            icon: Icon(Icons.edit),
            color: Colors.black,
            isEndIcon: true,
          ),
          SizedBox(height: 10,),
          SettingListtileWidget(
            onPress: () {
              Navigator.push(context, MaterialPageRoute(builder: (_)=>BlockedScreen()));
            },
            title: "Blocked Accounts",
            icon: Icon(Icons.info_outline),
            color: Colors.black,
            isEndIcon: true,
          ),
          SizedBox(height: 10,),
          SettingListtileWidget(
            onPress: () {},
            title: "Terms of use",
            icon: Icon(Icons.info_outline),
            color: Colors.black,
            isEndIcon: true,
          ),
          SizedBox(height: 10,),
          SettingListtileWidget(
            onPress: () {},
            title: "Privacy Policy",
            icon: Icon(Icons.edit),
            color: Colors.black,
            isEndIcon: true,
          ),
          SizedBox(height: 10,),
          SettingListtileWidget(
            onPress: () {
              showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Delete Account"),
          content: Text("Are you sure you want to delete your account? This action cannot be undone."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); 
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                
                Navigator.of(context).pop(); 
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Account Deleted'),backgroundColor: Colors.red,),
                );
              },
              child: Text(
                "Delete",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
            },
            title: "Delete Account",
            icon: Icon(Icons.delete),
            color: Colors.black,
            isEndIcon: true,
          ),
        ],
      ),
    );
  }
}
