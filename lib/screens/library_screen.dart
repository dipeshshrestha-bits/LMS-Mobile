import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/all_courses_screens/all_courses_screen.dart';

import 'package:lms_mobile/screens/all_courses_screens/courses_chapter.dart';


class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.indigo,
          title: Text(
            "Library",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
          leading: Icon(Icons.library_add, color: Colors.white, size: 25),
          automaticallyImplyLeading: false,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Icon(Icons.search, color: Colors.white, size: 25),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Icon(Icons.archive, color: Colors.white, size: 25),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Icon(Icons.bookmark, color: Colors.white, size: 25),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(80),

            child: Container(
              color: Colors.white,
              child: TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.book), text: "Courses"),
                  Tab(icon: Icon(Icons.live_help), text: "Webminars"),
                ],
              ),
            ),
          ),
        ),

        body: TabBarView(
          children: [
            Center(
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: courses.length,
                      scrollDirection: Axis.vertical,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(
                            top: 10,
                            left: 10,
                            right: 10,
                          ),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => CoursesChapter(courses: courses[index],)
                                
                                ),
                              );
                            },
                            child: Container(
                              height: 100,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                border: Border.all(width: 0.5),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: 100,
                                    width: 130,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Colors.grey[200],
                                    ),

                                    child: Image.asset(courses[index]['image']),
                                  ),
                                  SizedBox(width: 15),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        courses[index]['title'],
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/clock.png",
                                            height: 15,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            courses[index]['duration'],
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        "Rs ${courses[index]['fee']}",
                                        style: TextStyle(
                                          color: Colors.green,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Center(child: Text("Webminars")),
          ],
        ),
      ),
    );
  }
}

// List<Map> courses = [
//   {
//     'image': "assets/books.png",
//     'title': "App Development Courses",
//     'duration': "10 hr 30 min",
//     'fee': "10000",
//     'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
//   },
//   {
//     'image': "assets/career.png",
//     'title': "Digital Marketing Courses",
//     'duration': "10 hr 30 min",
//     'fee': "9000",
//     'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
//   },
//   {
//     'image': "assets/login.png",
//     'title': "Graphic Designing Courses",
//     'duration': "10 hr 30 min",
//     'fee': "7000",
//     'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
//   },
//   {
//     'image': "assets/liveclasses.png",
//     'title': "Django Courses",
//     'duration': "10 hr 30 min",
//     'fee': "13000",
//     'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
//   },
//   {
//     'image': "assets/liveclasses.png",
//     'title': "Cyber Security Courses ",
//     'duration': "10 hr 30 min",
//     'fee': "13000",
//     'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
//   },
// ];
