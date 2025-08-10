import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lms_mobile/model/user_profile_model.dart';
import 'package:lms_mobile/view/home/home_screen.dart';

class WelcomeSection extends StatelessWidget {
  final bool isLoadingProfile;
  final UserProfile? userProfile; 

  const WelcomeSection({
    Key? key,
    required this.isLoadingProfile,
    required this.userProfile,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isLoadingProfile)
          Container(
            width: 150,
            height: 20,
            color: Colors.grey[300],
          )
        else
          Text(
            'Welcome, \n ${userProfile?.name ?? 'User'}'.toUpperCase(),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
      ],
    );
  }
}
