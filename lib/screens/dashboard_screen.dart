// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:lms_mobile/cart/screens/cart_screen.dart';
// import 'package:lms_mobile/screens/community_screen.dart';
// import 'package:lms_mobile/screens/home_screen.dart';
// import 'package:lms_mobile/screens/library_screen.dart';
// import 'package:lms_mobile/screens/mockTest_Screens/mock_test_screen.dart';
// import 'package:lms_mobile/screens/quiz_game.dart';
// import 'package:lms_mobile/view/profile/profile_screen.dart';

// class CurvedDashboardScreen extends StatefulWidget {
//   const CurvedDashboardScreen({super.key});

//   @override
//   State<CurvedDashboardScreen> createState() => _CurvedDashboardScreenState();
// }

// class _CurvedDashboardScreenState extends State<CurvedDashboardScreen>
//     with TickerProviderStateMixin {
//   int _selectedIndex = 0;
//   int _selectedQuizIndex =0;
//   late AnimationController _pageAnimationController;
//   late AnimationController _iconAnimationController;
//   late AnimationController _backgroundAnimationController;
//   late Animation<double> _pageAnimation;
//   late Animation<double> _iconScaleAnimation;
//   late Animation<Color?> _backgroundColorAnimation;

//   final List<Widget> _screens = [
//     HomeScreen(),
//     LibraryScreen(),
//     CommunityScreen(),
//     CartScreen(),
//    Builder(builder: (context)=> QuizGame(quizIndex: _selectedQuizIndex)),
//     ProfileScreen(),
//   ];

//   final List<IconData> _icons = [
//     Icons.home_rounded,
//     Icons.auto_stories_rounded,
//     Icons.groups_rounded,
//     Icons.shopping_bag_rounded,
//     Icons.quiz_rounded,
//     Icons.person_rounded,
//   ];

//   final List<String> _labels = [
//     'Home',
//     'Library',
//     'Community',
//     'Cart',
//     'Mock Test',
//     'Profile',
//   ];

//   final List<Color> _backgroundColors = [
//     Color(0xFFE3F2FD), // Light Blue
//     Color(0xFFF3E5F5), // Light Purple
//     Color(0xFFE8F5E8), // Light Green
//     Color(0xFFFFF3E0), // Light Orange
//     Color(0xFFFFEBEE), // Light Red
//     Color(0xFFF1F8E9), // Light Lime
//   ];

//   final List<List<Color>> _gradientColors = [
//     [Color(0xFF2196F3), Color(0xFF21CBF3)], // Blue gradient
//     [Color(0xFF9C27B0), Color(0xFFE91E63)], // Purple-Pink gradient
//     [Color(0xFF4CAF50), Color(0xFF8BC34A)], // Green gradient
//     [Color(0xFFFF9800), Color(0xFFFFEB3B)], // Orange-Yellow gradient
//     [Color(0xFFf44336), Color(0xFFFF5722)], // Red gradient
//     [Color(0xFF607D8B), Color(0xFF9E9E9E)], // Grey gradient
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _initializeAnimations();
//   }
  

  

//   void _initializeAnimations() {
//     _pageAnimationController = AnimationController(
//       duration: const Duration(milliseconds: 400),
//       vsync: this,
//     );

//     _iconAnimationController = AnimationController(
//       duration: const Duration(milliseconds: 300),
//       vsync: this,
//     );

//     _backgroundAnimationController = AnimationController(
//       duration: const Duration(milliseconds: 500),
//       vsync: this,
//     );

//     _pageAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _pageAnimationController,
//         curve: Curves.easeOutCubic,
//       ),
//     );

//     _iconScaleAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
//       CurvedAnimation(
//         parent: _iconAnimationController,
//         curve: Curves.elasticOut,
//       ),
//     );

//     _backgroundColorAnimation = ColorTween(
//       begin: _backgroundColors[0],
//       end: _backgroundColors[0],
//     ).animate(_backgroundAnimationController);

//     _pageAnimationController.forward();
//     _backgroundAnimationController.forward();
//   }

//   @override
//   void dispose() {
//     _pageAnimationController.dispose();
//     _iconAnimationController.dispose();
//     _backgroundAnimationController.dispose();
//     super.dispose();
//   }

//   void _onItemTapped(int index) {
//     if (index != _selectedIndex) {
//       // Haptic feedback
//       HapticFeedback.lightImpact();

//       // Icon animation
//       _iconAnimationController.forward().then((_) {
//         _iconAnimationController.reverse();
//       });

//       // Background color animation
//       _backgroundColorAnimation = ColorTween(
//         begin: _backgroundColors[_selectedIndex],
//         end: _backgroundColors[index],
//       ).animate(_backgroundAnimationController);

//       _backgroundAnimationController.reset();
//       _backgroundAnimationController.forward();

//       // Page transition animation
//       _pageAnimationController.reset();

//       setState(() {
//         _selectedIndex = index;
//       });

//       _pageAnimationController.forward();
//     }
//   }

  

//   Widget _buildAnimatedIcon(IconData icon, int index) {
//     return AnimatedBuilder(
      
//       animation: _iconAnimationController,
//       builder: (context, child) {
//         final isSelected = index == _selectedIndex;
//         final scale = isSelected ? _iconScaleAnimation.value : 1.0;

//         return Transform.scale(
//           scale: scale,
//           child: Container(
//             padding: EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient:
//                   isSelected
//                       ? LinearGradient(
//                         colors: _gradientColors[index],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       )
//                       : null,
//               boxShadow:
//                   isSelected
//                       ? [
//                         BoxShadow(
//                           color: _gradientColors[index][0].withOpacity(0.4),
//                           blurRadius: 15,
//                           offset: Offset(0, 5),
//                         ),
//                       ]
//                       : null,
//             ),
//             child: Icon(
//               icon,
//               size: 28,
//               color: isSelected ? Colors.white : Colors.grey[700],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _backgroundColorAnimation,
//       builder: (context, child) {
//         return Scaffold(
//           extendBody: true,
//           backgroundColor:
//               _backgroundColorAnimation.value ??
//               _backgroundColors[_selectedIndex],
//           body: Stack(
//             children: [
//               // Animated Background Pattern
//               Positioned.fill(
//                 child: CustomPaint(
//                   painter: BackgroundPatternPainter(
//                     color: _gradientColors[_selectedIndex][0].withOpacity(0.1),
//                     animation: _pageAnimationController,
//                   ),
//                 ),
//               ),

//               // Main Content with Page Animation
//               AnimatedBuilder(
//                 animation: _pageAnimation,
//                 builder: (context, child) {
//                   return Transform.translate(
//                     offset: Offset(0, 30 * (1 - _pageAnimation.value)),
//                     child: Opacity(
//                       opacity: _pageAnimation.value,
//                       child: _screens[_selectedIndex],
//                     ),
//                   );
//                 },
//               ),

//               // Floating Title Card
//               // Positioned(
//               //   top: MediaQuery.of(context).padding.top + 10,
//               //   left: 20,
//               //   right: 20,
//               //   child: AnimatedBuilder(
//               //     animation: _pageAnimation,
//               //     builder: (context, child) {
//               //       return Transform.translate(
//               //         offset: Offset(0, -50 * (1 - _pageAnimation.value)),
//               //         child: Opacity(
//               //           opacity: _pageAnimation.value,
//               //           child: Container(
//               //             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//               //             decoration: BoxDecoration(
//               //               gradient: LinearGradient(
//               //                 colors: _gradientColors[_selectedIndex],
//               //                 begin: Alignment.topLeft,
//               //                 end: Alignment.bottomRight,
//               //               ),
//               //               borderRadius: BorderRadius.circular(20),
//               //               boxShadow: [
//               //                 BoxShadow(
//               //                   color: _gradientColors[_selectedIndex][0].withOpacity(0.3),
//               //                   blurRadius: 20,
//               //                   offset: Offset(0, 10),
//               //                 ),
//               //               ],
//               //             ),
//               //             child: Row(
//               //               children: [
//               //                 Icon(
//               //                   _icons[_selectedIndex],
//               //                   color: Colors.white,
//               //                   size: 24,
//               //                 ),
//               //                 SizedBox(width: 12),
//               //                 Text(
//               //                   _labels[_selectedIndex],
//               //                   style: TextStyle(
//               //                     color: Colors.white,
//               //                     fontSize: 18,
//               //                     fontWeight: FontWeight.bold,
//               //                   ),
//               //                 ),
//               //                 Spacer(),
//               //                 Container(
//               //                   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               //                   decoration: BoxDecoration(
//               //                     color: Colors.white.withOpacity(0.2),
//               //                     borderRadius: BorderRadius.circular(12),
//               //                   ),
//               //                   child: Text(
//               //                     'Active',
//               //                     style: TextStyle(
//               //                       color: Colors.white,
//               //                       fontSize: 12,
//               //                       fontWeight: FontWeight.w600,
//               //                     ),
//               //                   ),
//               //                 ),
//               //               ],
//               //             ),
//               //           ),
//               //         ),
//               //       );
//               //     },
//               //   ),
//               // ),
//             ],
//           ),
//           bottomNavigationBar: Container(
//             decoration: BoxDecoration(
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.2),
//                   blurRadius: 30,
//                   offset: Offset(0, -10),
//                 ),
//               ],
//             ),
//             child: CurvedNavigationBar(
//               index: _selectedIndex,
//               height: 65,
//               backgroundColor: Colors.transparent,
//               color: Colors.white,
//               buttonBackgroundColor: Colors.white,
//               animationDuration: Duration(milliseconds: 300),
//               animationCurve: Curves.easeInOutCubic,
//               items: List.generate(_icons.length, (index) {
//                 return _buildAnimatedIcon(_icons[index], index);
//               }),
//               onTap: _onItemTapped,
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// // Custom Painter for Background Pattern
// class BackgroundPatternPainter extends CustomPainter {
//   final Color color;
//   final Animation<double> animation;

//   BackgroundPatternPainter({required this.color, required this.animation})
//     : super(repaint: animation);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint =
//         Paint()
//           ..color = color
//           ..style = PaintingStyle.fill;

//     final animationValue = animation.value;

//     // Draw animated circles
//     for (int i = 0; i < 6; i++) {
//       final x = (size.width / 6) * i + (size.width / 12);
//       final y = size.height * 0.15 + (50 * animationValue);
//       final radius = 30 + (20 * animationValue);

//       canvas.drawCircle(Offset(x, y), radius, paint);
//     }

//     // Draw animated waves
//     final path = Path();
//     final waveHeight = 20 * animationValue;
//     final waveWidth = size.width / 4;

//     path.moveTo(0, size.height * 0.8);

//     for (double x = 0; x <= size.width; x += waveWidth) {
//       path.quadraticBezierTo(
//         x + waveWidth / 2,
//         size.height * 0.8 - waveHeight,
//         x + waveWidth,
//         size.height * 0.8,
//       );
//     }

//     path.lineTo(size.width, size.height);
//     path.lineTo(0, size.height);
//     path.close();

//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(BackgroundPatternPainter oldDelegate) =>
//       oldDelegate.color != color || oldDelegate.animation != animation;
// }