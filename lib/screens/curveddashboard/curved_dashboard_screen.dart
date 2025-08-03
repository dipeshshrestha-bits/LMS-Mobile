import 'package:flutter/material.dart';
import 'package:lms_mobile/cart/screens/cart_screen.dart';
import 'package:lms_mobile/screens/home_screen.dart';
import 'package:lms_mobile/screens/library_screen.dart';
import 'package:lms_mobile/screens/mockTest_Screens/mock_test_screen.dart';
import 'package:lms_mobile/view/profile/profile_screen.dart';

class CurvedDashboardScreen extends StatefulWidget {
  @override
  State<CurvedDashboardScreen> createState() => _CurvedDashboardScreenState();
}

class _CurvedDashboardScreenState extends State<CurvedDashboardScreen> {
  // Which tab is currently selected (0 = first tab, 1 = second tab, etc.)
  int currentIndex = 0;

  // List of all screens/pages
  final List<Widget> pages = [
    HomeScreen(),
    LibraryScreen(),
    CartScreen(),
    MockTestScreen(),
    ProfileScreen(),
  ];

  // List of tab names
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
      // Top bar with current page name
      appBar: AppBar(
        
      ),

      // Main content - shows the current selected page
      body: pages[currentIndex],

      // Bottom navigation bar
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
