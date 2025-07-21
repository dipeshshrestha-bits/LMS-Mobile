import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map> categories = [
      {'title': "TSC", 'subtitle': "16 courses"},
      {'title': "Driving Liscense", 'subtitle': "8 courses"},
      {'title': "Loksewa", 'subtitle': "16 courses"},
      {'title': "Nijamati", 'subtitle': "16 courses"},
      {'title': "Academic", 'subtitle': "16 courses"},
    ];
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),

      body: Column(
        children: [
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 10),
              CircleAvatar(radius: 25, backgroundColor: Colors.black),
              SizedBox(width: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome,",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                  Text(
                    "Dipesh Shrestha",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ],
              ),

              SizedBox(width: 40),
              CircleAvatar(
                radius: 15,
                // backgroundColor: Colors.blue,
                child: Icon(Icons.share, color: Colors.indigo),
              ),
              SizedBox(width: 15),

              CircleAvatar(
                radius: 15,
                // backgroundColor: Colors.blue,
                child: Icon(Icons.notifications, color: Colors.indigo),
              ),
            ],
          ),
          SizedBox(height: 25),

          CarouselSlider(
            items: [
              Image.asset('assets/books.png'),
              Image.asset('assets/career.png'),
              Image.asset('assets/login.png'),
              Image.asset('assets/liveclasses.png'),
              Image.asset('assets/neplearn.png'),
            ],
            options: CarouselOptions(
              height: 200,
              autoPlay: true,
              enlargeCenterPage: true,
            ),
          ),
          SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(width: 15),
                  Icon(Icons.category, color: Colors.black),
                  SizedBox(width: 10),
                  Text(
                    "All Categories",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Icon(Icons.arrow_forward_ios, color: Colors.blue),
              ),
            ],
          ),
          SizedBox(height: 15),

          SizedBox(
            height: 120,
            child: ListView.builder(
              itemCount: categories.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 100,
                    width: 150,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          categories[index]['title'],
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.book, color: Colors.white, size: 20),
                            Text(
                              categories[index]['subtitle'],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
