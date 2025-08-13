import 'package:flutter/material.dart';
import 'package:lms_mobile/view/cart/cart_screen.dart';
import 'package:lms_mobile/view/home/home_screen.dart';
import 'package:lms_mobile/view/library_screen.dart';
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
    LibraryScreen(),
    CartScreen(),
    QuizGame(),
    ProfileScreen(),
  ];

  final List<String> tabNames = [
    'Home',
    'Library',
    'Cart',
    'Mock Test',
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
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Mock Test'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
