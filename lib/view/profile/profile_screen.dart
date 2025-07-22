import 'package:flutter/material.dart';
import 'package:lms_mobile/view/profile/edit_profile_screen.dart';
import 'package:lms_mobile/view/profile/setting_screen.dart';

import 'package:lms_mobile/view/profile/widget/profile_listlitle_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // var isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;

    // final List<Map<String, dynamic>> profileOptions = [
    //   {
    //     'title': 'Settings',
    //     'icon': Icons.settings,
    //     'onTap': () {
    //       Navigator.push(
    //         context,
    //         MaterialPageRoute(builder: (_) => SettingScreen()),
    //       );
    //     },
    //   },
    //   {'title': 'Logout', 'icon': Icons.logout, 'onTap': () {}},
    //   {'title': 'Privacy Policy', 'icon': Icons.lock, 'onTap': () {}},
    //   {'title': 'Help & Support', 'icon': Icons.help_outline, 'onTap': () {}},
    //   {'title': 'Rate us', 'icon': Icons.star, 'onTap': () {}},
    // ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,

        title: Text(
          "Profile",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                child: Image.asset("assets/newphoto.png"),
              ),
              SizedBox(height: 10),
              Text(
                "Samir Bahadur Thapa",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              Text("bahadurthapaSamir@gmail.com"),
              SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => EditProfileScreen()),
                  );
                },
                child: Container(
                  height: 50,
                  width: 150,
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: Text(
                      "Edit Profile",
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Divider(),
              SizedBox(height: 10),

              // ...profileOptions.map(
              //   (item) => ProfileListTileWidget(
              //     title: item['title'],
              //     icon: Icon(item['icon']),
              //     color: Colors.indigo,
              //     onPress: item['onTap'],
              //     isEndIcon: true,
              //   ),
              // ),
              ProfileListTileWidget(
                onPress: () { 
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>SettingScreen()));
                },
                title: "Setting",
                icon: Icon(Icons.settings),
                color: Colors.indigo,
              ),
                ProfileListTileWidget(
                onPress: () {
                },
                title: "privacy policy",
                icon: Icon(Icons.lock),
                color: Colors.indigo,
                isEndIcon: true,
              ), 
               ProfileListTileWidget(
                onPress: () {
                },
                title: "Help and Support",
                icon: Icon(Icons.help_outline),
                color: Colors.indigo,
                isEndIcon: true,
              ),
               ProfileListTileWidget(
                onPress: () {
                },
                title: "Rate us",
                icon: Icon(Icons.help_outline),
                color: Colors.indigo,
                isEndIcon: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
