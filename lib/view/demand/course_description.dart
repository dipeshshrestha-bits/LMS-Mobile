// import 'package:flutter/material.dart';
// import 'package:lms_mobile/cart/screens/cart_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:lms_mobile/cart/model/cartt_model.dart';
// import 'package:lms_mobile/cart/provider/course_provider.dart';
// import 'package:lms_mobile/screens/community_screen.dart'; // Fixed: This was misnamed as dashboard_screen in your import

// class CourseScreen extends StatelessWidget {
//   CourseScreen({super.key});

//   final List<CourseModel> courses = [
//     CourseModel(
//       image: 'https://via.placeholder.com/150',
//       title: 'Flutter Basics',
//       subtitle: 'Learn Flutter from scratch',
//       price: 29.99,
//     ),
//     CourseModel(
//       image: 'https://via.placeholder.com/150',
//       title: 'Dart Programming',
//       subtitle: 'Master Dart for Flutter',
//       price: 19.99,
//     ),
//     CourseModel(
//       image: 'https://via.placeholder.com/150',
//       title: 'Advanced Flutter',
//       subtitle: 'Build complex apps',
//       price: 49.99,
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Course Store'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.shopping_cart),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) =>CartScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//       body: ListView.builder(
//         itemCount: courses.length,
//         itemBuilder: (context, index) {
//           final course = courses[index];
//           return ListTile(
//             contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//             leading: ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: Image.network(
//                 course.image,
//                 height: 50,
//                 width: 50,
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
//               ),
//             ),
//             title: Text(course.title),
//             subtitle: Text(
//               '${course.subtitle}\n\$${course.price.toStringAsFixed(2)}',
//               style: const TextStyle(height: 1.5),
//             ),
//             isThreeLine: true,
//             trailing: Consumer<CourseProvider>(
//               builder: (context, provider, child) {
//                 final isInCart = provider.cart.contains(course);
//                 return ElevatedButton(
//                   onPressed: isInCart
//                       ? null
//                       : () {
//                           final added = provider.addTocart(course);
//                           if (!added) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text('Course already in cart'),
//                               ),
//                             );
//                           }
//                         },
//                   child: Text(isInCart ? 'Added' : 'Add to Cart'),
//                 );
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
