import 'package:flutter/material.dart';
import 'package:lms_mobile/cart/screens/cart_screen.dart';
import 'package:lms_mobile/cart/provider/course_provider.dart';
import 'package:lms_mobile/cart/model/cartt_model.dart';
import 'package:provider/provider.dart';

class CourseScreen extends StatelessWidget {
  CourseScreen({super.key});

  final List<CourseModel> courses = [
    CourseModel(
      image: 'assets/demo1.jpg',
      title: 'Flutter Basics',
      subtitle: 'Learn Flutter from scratch',
      price: 29.99,
    ),
    CourseModel(
      image: 'assets/demo2.jpg',
      title: 'Dart Programming',
      subtitle: 'Master Dart for Flutter',
      price: 19.99,
    ),
    CourseModel(
      image: 'assets/demo3.jpg',
      title: 'Advanced Flutter',
      subtitle: 'Build complex apps',
      price: 49.99,
    ), 
    CourseModel(
      image: 'assets/demo4.jpg',
      title: 'Advanced Flutter',
      subtitle: 'Build complex apps',
      price: 49.99,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demand Courses'),
        actions: [
          Consumer<CourseProvider>(
            builder: (context, provider, child) => Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CartScreen()),
                    );
                  },
                ),
                if (provider.cart.isNotEmpty)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text(
                        provider.cart.length.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: Image.asset(
                    course.image,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.title,
                        style: const TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        course.subtitle,
                        style: const TextStyle(
                          fontSize: 14, 
                          color: Colors.grey
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '\$${course.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Consumer<CourseProvider>(
                        builder: (context, provider, _) {
                          final isInCart = provider.cart.contains(course);
                          return ElevatedButton(
                            onPressed: isInCart
                                ? null
                                : () {
                                    final added = provider.addTocart(course);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(added 
                                          ? '${course.title} added to cart'
                                          : 'Failed to add to cart'),
                                      ),
                                    );
                                  },
                            child: Text(isInCart ? 'Added to Cart' : 'Add to Cart'),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}