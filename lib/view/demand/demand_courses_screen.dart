import 'package:flutter/material.dart';
import 'package:lms_mobile/cart/provider/course_provider.dart';
import 'package:lms_mobile/view/demand/course_description.dart';
import 'package:provider/provider.dart';

class DemandCoursesScreen extends StatelessWidget {
  const DemandCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back, size: 30),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    "Demand Courses",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CourseScreen(),
                              ),
                            );
                          },
                          child: Container(
                            height: 200,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(courses[index]["image"]),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          courses[index]["text"],
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(courses[index]["Subtitle"]),
                        SizedBox(height: 10),
                        Text(
                          courses[index]['price'],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        // ElevatedButton.icon(
                        //   onPressed: () {
                        //     ScaffoldMessenger.of(context).showSnackBar(
                        //       SnackBar(
                        //         content: Text("Course added to cart"),
                        //         duration: Duration(seconds: 2),
                        //       ),
                        //     );
                        //   },
                        //   icon: Icon(Icons.add_shopping_cart),
                        //   label: Text("Add to Cart"),
                        // ), 
                        Consumer<CourseProvider>(
                          builder: (context, provider, child) {
                            return ElevatedButton.icon(
                              onPressed: provider.cart.contains(courses)
                                  ? null
                                  : () {
                                      bool added = true;
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            added
                                                ? 'Course added to cart'
                                                : 'Course already in cart',
                                          ),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    },
                              icon: Icon(Icons.add_shopping_cart),
                              label: Text(provider.cart.contains(courses)
                                  ? 'Added'
                                  : 'Add to Cart'),
                            );   
                          }
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List courses = [
  {
    'image': "assets/demo1.jpg",
    "text": "Ottish Gyan Kunj",
    "Subtitle": "by Samir Thapa",
    "price": "\$200",
  },
  {
    'image': "assets/demo2.jpg",
    "text": "Ottish Gyan Kunj",
    "Subtitle": "by Ram Koriala",
    "price": "Free",
  },
  {
    'image': "assets/demo3.jpg",
    "text": "Ottish Gyan Kunj",
    "Subtitle": "by Shyam Koirala",
    "price": "\$100",
  },
  {
    'image': "assets/demo4.jpg",
    "text": "Ottish Gyan Kunj",
    "Subtitle": "by Hari Koirala",
    "price": "Free",
  },
];
