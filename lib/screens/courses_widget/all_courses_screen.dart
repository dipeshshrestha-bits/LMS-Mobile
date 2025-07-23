import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/courses_widget/all_courses_widget.dart';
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
            Navigator.push(context, MaterialPageRoute(builder: (_)=>DashboardScreen()));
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
          AllCoursesWidget(
            image: AssetImage("assets/books.png"),
            title: "App Development",
            icon: Icon(Icons.book,color: Colors.white,),
            subtitle: "10 courses",
            onpress: (){
              // _openPDF("https://www.tutorialspoint.com/android/android_tutorial.pdf");
             
              
            },
          ),
          AllCoursesWidget(
            image: AssetImage("assets/career.png"),
            title: "Frontend Development",
            icon: Icon(Icons.book,color: Colors.white,),
            subtitle: "18 courses",
            onpress: (){
              //  _openPDF("https://www.tutorialspoint.com/android/android_tutorial.pdf");
              
            },
          ),
          AllCoursesWidget(
            image: AssetImage("assets/career.png"),
            title: "Graphic Designing",
            icon: Icon(Icons.book,color: Colors.white,),
            subtitle: "12 Courses",
            onpress: (){
              //  _openPDF("https://www.tutorialspoint.com/android/android_tutorial.pdf");
            },
          ),
          AllCoursesWidget(
            image: AssetImage("assets/neplearn.png"),
            title: "Python Django",
            icon: Icon(Icons.book,color: Colors.white,),
            subtitle: "30 Courses",
            onpress: (){
              //  _openPDF("https://www.tutorialspoint.com/android/android_tutorial.pdf");
            },
          ),
          AllCoursesWidget(
            image: AssetImage("assets/liveclasses.png"),
            title: "Digital Marketing",
            icon: Icon(Icons.book,color: Colors.white,),
            subtitle: "11 Courses",
            onpress: (){
              //  _openPDF("https://www.tutorialspoint.com/android/android_tutorial.pdf");
            },
          ),
        ],
      ),
    );
  }
}
