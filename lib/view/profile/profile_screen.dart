import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/constant/app_color.dart';
import 'package:lms_mobile/core/services/zoom_service.dart';
import 'package:lms_mobile/model/course/course_detail.dart';
import 'package:lms_mobile/model/user_model/user_model.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  final User? user;
  final List<Course>? courses;

  const ProfileScreen({super.key, this.user, this.courses});

  void onUpgrade() {}

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<AuthProvider>(context);
    final userName = userProvider.user?.name;
    final email = userProvider.user?.email;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primary,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Profile", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            buildProfileHeader(userName, email),

            SizedBox(height: 20),

            buildPremiumCard(),

            SizedBox(height: 30),

            buildMenuItems(context),
          ],
        ),
      ),
    );
  }

  Widget buildProfileHeader(String? userName, String? email) {
    return Column(
      children: [
        // Profile Picture
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey, width: 2),
          ),
          child: CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage("assets/lms profile.png"),
            backgroundColor: Colors.grey[200],
          ),
        ),

        SizedBox(height: 15),

        Text(
          userName?.isNotEmpty == true ? userName! : 'User',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        SizedBox(height: 5),

        Text(
          email?.isNotEmpty == true ? email! : 'No email',
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget buildPremiumCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Premium Membership',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Upgrade for more features',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: onUpgrade,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColor.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Upgrade',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMenuItems(BuildContext context) {
    return Column(
      children: [
        buildMenuItem(
          icon: Icons.person_outline,
          title: "Profile",
          onTap: () {
            context.push('/dashboard/profile/editProfile');
          },
        ),

        buildMenuItem(
          icon: Icons.settings_outlined,
          title: "My Courses",
          onTap: () {
            context.push('/dashboard/profile/settings');
          },
        ),

        buildMenuItem(
          icon: Icons.notifications_none,
          title: "My Payments",
          onTap: () {},
        ),

        buildMenuItem(
          icon: Icons.bookmark_border_outlined,
          title: "Bookmarks",
          onTap: () {
            context.push('/dashboard/profile/pdf-screen');
          },
        ),

        buildMenuItem(
          icon: Icons.lock_outlined,
          title: "Change Password",
          onTap: () {},
        ),
        buildMenuItem(
          icon: Icons.live_tv_outlined,
          title: "Live Sessions",
          onTap: () {
            final zoomService = ZoomService();

            final sessionName = "FlutterLiveSession";
            final sessionPassword = "123456";
            final displayName = "John Doe";

            final jwtToken = zoomService.generateJwt(
              sessionName,
              1, 
            );

            print('Generated JWT: $jwtToken');
            print('Session Name: $sessionName');

           
            context.goNamed(
              'zoom-video',
              extra: {
                'sessionName': sessionName,
                'sessionPassword': sessionPassword,
                'jwtToken': jwtToken,
                'displayName': displayName,
              },
            );
          },
        ),

        buildMenuItem(
          icon: Icons.privacy_tip_outlined,
          title: "Privacy Policy",
          onTap: () {},
        ),
        buildMenuItem(
          icon: Icons.help_outline_sharp,
          title: "Help",
          onTap: () {},
        ),
        buildMenuItem(
          icon: Icons.star_border_outlined,
          title: "Rate and Review",
          onTap: () {},
        ),
      ],
    );
  }

  Widget buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, size: 25),

              SizedBox(width: 18),

              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ),

              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
            ],
          ),
        ),
      ),
    );
  }
}
