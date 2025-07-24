import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:lms_mobile/cart/screens/cart_screen.dart';
import 'package:lms_mobile/screens/community_screen.dart';
import 'package:lms_mobile/screens/home_screen.dart';
import 'package:lms_mobile/screens/library_screen.dart';
import 'package:lms_mobile/screens/mock_test.dart';
import 'package:lms_mobile/view/profile/profile_screen.dart';

class CurvedDashboardScreen extends StatefulWidget {
  const CurvedDashboardScreen({super.key});

  @override
  State<CurvedDashboardScreen> createState() => _CurvedDashboardScreenState();
}

class _CurvedDashboardScreenState extends State<CurvedDashboardScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    const HomeScreen(),

    const LibraryScreen(),

    const CommunityScreen(),  
   CartScreen(),
    const MockTestScreen(),
    const ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        backgroundColor: Colors.indigo,
        color: Colors.white,
        buttonBackgroundColor: Colors.white,
        items:[
          Icon(Icons.home, size: 30, color: Colors.black,),
          Icon(Icons.library_books, size: 30, color: Colors.black),
          Icon(Icons.calendar_month, size: 30, color: Colors.black),  
          Icon(Icons.shopping_cart,size: 30,color: Colors.black)
,           Icon(Icons.cabin, size: 30, color: Colors.black),
          Icon(Icons.person, size: 30, color: Colors.black), 
          
        ],
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
