import 'package:flutter/material.dart';
import 'package:lms_mobile/view/cart/cart_screen.dart';
import 'package:lms_mobile/view/community/community_screen.dart';
import 'package:lms_mobile/view/home/home_screen.dart';
import 'package:lms_mobile/view/library/course/course_detail_screen.dart';
import 'package:lms_mobile/view/library/course/library_screen.dart';

import 'package:lms_mobile/view/mock_test_screen/quiz_game_screen.dart';
import 'package:lms_mobile/view/profile/profile_screen.dart';

class CurvedDashboardScreen extends StatefulWidget {
  @override
  State<CurvedDashboardScreen> createState() => _CurvedDashboardScreenState();
}

class _CurvedDashboardScreenState extends State<CurvedDashboardScreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
    HomeScreen(),
   CategoryScreen(),
    CommunityScreen(),
    QuizGame(),
    // CartScreen(),
    ProfileScreen(),
  ];

  final List<String> tabNames = [
    'Home',
    'Library',
    'community',
    'Quiz',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Library'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Community'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Quiz'),
          // BottomNavigationBarItem(icon: Icon(Icons.cabin), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
