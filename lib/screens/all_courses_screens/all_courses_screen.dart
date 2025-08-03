import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/all_courses_screens/all_courses_widget.dart';
import 'package:lms_mobile/screens/all_courses_screens/pdf_viewer_screen.dart';
import 'package:lms_mobile/screens/dashboard_screen.dart';

class AllCoursesScreen extends StatelessWidget {
  const AllCoursesScreen({super.key});

  // void _openPDF(String url) async {
  //   final Uri pdfUri = Uri.parse(url);
  //   if (await canLaunchUrl(pdfUri)) {
  //     await launchUrl(pdfUri, mode: LaunchMode.externalApplication);
  //   } else {
  //     throw 'Could not launch PDF';
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        leading: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CurvedDashboardScreen()),
            );
          },
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "All Courses",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),

     
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: courses.length,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return AllCoursesWidget(
                  image: AssetImage(courses[index]['image']),
                  title: courses[index]['title'],
                  icon: courses[index]['icon'],
                  subtitle: courses[index]['subtitle'],
                  onpress: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>PdfViewerScreen(pdf: courses[index]['pdf'])));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

List courses = [
  {
    'image': "assets/books.png",
    'title': "App Development",
    'icon': Icon(Icons.book,color: Colors.white,),
    'subtitle': "11 Courses",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
  },
  {
    'image': "assets/career.png",
    'title': "Graphic Development",
    'icon':Icon(Icons.book,color: Colors.white,),
    'subtitle': "11 Courses",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
  },
  {
    'image': "assets/newphoto.png",
    'title': "Frontend Development",
    'icon': Icon(Icons.book,color: Colors.white,),
    'subtitle': "11 Courses",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
  },
  {
    'image': "assets/neplearn.png",
    'title': "Mern Stack Development",
    'icon': Icon(Icons.book,color: Colors.white,),
    'subtitle': "11 Courses",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
  },
  {
    'image': "assets/demo1.jpg",
    'title': "Cyber Security",
    'icon': Icon(Icons.book,color: Colors.white,),
    'subtitle': "11 Courses",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
  },
];
