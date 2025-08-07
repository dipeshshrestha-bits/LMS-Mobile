import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/all_courses_screens/all_courses_widget.dart';
import 'package:lms_mobile/screens/all_courses_screens/courses_chapter.dart';
import 'package:lms_mobile/screens/curveddashboard/curved_dashboard_screen.dart';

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
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CoursesChapter(courses: courses[index]),
                      ),
                    );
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
    'icon': Icon(Icons.book, color: Colors.white),
    'subtitle': "11 Courses",
    'duration': "10 hr 30 min",
    'fee': "10000",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
    'chapters': [
      {
        'title': 'Introduction to App Dev',
        'pdf': 'https://example.com/app1.pdf',
      },
      {'title': 'Flutter Basics', 'pdf': 'https://example.com/app2.pdf'},
      {'title': 'State Management', 'pdf': 'https://example.com/app3.pdf'},
      {'title': 'API Integration', 'pdf': 'https://example.com/app4.pdf'},
    ],
  },
  {
    'image': "assets/career.png",
    'title': "Graphic Development",
    'icon': Icon(Icons.book, color: Colors.white),
    'subtitle': "11 Courses",
    'duration': "10 hr 30 min",
    'fee': "10000",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
    'chapters': [
      {'title': 'Design Principles', 'pdf': 'https://example.com/graphic1.pdf'},
      {'title': 'Photoshop Basics', 'pdf': 'https://example.com/graphic2.pdf'},
      {
        'title': 'Illustrator Overview',
        'pdf': 'https://example.com/graphic3.pdf',
      },
      {'title': 'UI/UX Concepts', 'pdf': 'https://example.com/graphic4.pdf'},
    ],
  },
  {
    'image': "assets/newphoto.png",
    'title': "Frontend Development",
    'icon': Icon(Icons.book, color: Colors.white),
    'subtitle': "11 Courses",
    'duration': "10 hr 30 min",
    'fee': "10000",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
    'chapters': [
      {'title': 'HTML Basics', 'pdf': 'https://example.com/frontend1.pdf'},
      {'title': 'CSS Fundamentals', 'pdf': 'https://example.com/frontend2.pdf'},
      {
        'title': 'Responsive Design',
        'pdf': 'https://example.com/frontend3.pdf',
      },
      {
        'title': 'JavaScript Essentials',
        'pdf': 'https://example.com/frontend4.pdf',
      },
      {'title': 'DOM Manipulation', 'pdf': 'https://example.com/frontend5.pdf'},
      {
        'title': 'Bootstrap & Tailwind',
        'pdf': 'https://example.com/frontend6.pdf',
      },
      {
        'title': 'Version Control with Git',
        'pdf': 'https://example.com/frontend7.pdf',
      },
      {'title': 'Modern JS (ES6+)', 'pdf': 'https://example.com/frontend8.pdf'},
      {'title': 'Intro to React', 'pdf': 'https://example.com/frontend9.pdf'},
      {
        'title': 'State Management in React',
        'pdf': 'https://example.com/frontend10.pdf',
      },
      {
        'title': 'Project: Build a Portfolio Website',
        'pdf': 'https://example.com/frontend11.pdf',
      },
    ],
  },
  {
    'image': "assets/neplearn.png",
    'title': "Mern Stack Development",
    'icon': Icon(Icons.book, color: Colors.white),
    'subtitle': "11 Courses",
    'duration': "10 hr 30 min",
    'fee': "10000",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
    'chapters': [
      {'title': 'Introduction to MERN', 'pdf': 'https://example.com/mern1.pdf'},
      {'title': 'MongoDB Basics', 'pdf': 'https://example.com/mern2.pdf'},
      {'title': 'Express.js Setup', 'pdf': 'https://example.com/mern3.pdf'},
      {'title': 'Node.js Essentials', 'pdf': 'https://example.com/mern4.pdf'},
      {
        'title': 'RESTful APIs with Express',
        'pdf': 'https://example.com/mern5.pdf',
      },
      {'title': 'React Fundamentals', 'pdf': 'https://example.com/mern6.pdf'},
      {
        'title': 'React Hooks & Context API',
        'pdf': 'https://example.com/mern7.pdf',
      },
      {
        'title': 'CRUD Operations (Full Stack)',
        'pdf': 'https://example.com/mern8.pdf',
      },
      {'title': 'JWT Authentication', 'pdf': 'https://example.com/mern9.pdf'},
      {
        'title': 'Deployment (Heroku/Vercel)',
        'pdf': 'https://example.com/mern10.pdf',
      },
      {
        'title': 'Capstone Project: MERN Blog App',
        'pdf': 'https://example.com/mern11.pdf',
      },
    ],
  },
  {
    'image': "assets/demo1.jpg",
    'title': "Cyber Security",
    'icon': Icon(Icons.book, color: Colors.white),
    'subtitle': "11 Courses",
    'duration': "10 hr 30 min",
    'fee': "10000",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
    'chapters': [
      {
        'title': 'Introduction to Cyber Security',
        'pdf': 'https://example.com/cyber1.pdf',
      },
      {
        'title': 'Types of Threats & Attacks',
        'pdf': 'https://example.com/cyber2.pdf',
      },
      {'title': 'Cryptography Basics', 'pdf': 'https://example.com/cyber3.pdf'},
      {'title': 'Network Security', 'pdf': 'https://example.com/cyber4.pdf'},
      {
        'title': 'Web Application Security',
        'pdf': 'https://example.com/cyber5.pdf',
      },
      {
        'title': 'Authentication & Authorization',
        'pdf': 'https://example.com/cyber6.pdf',
      },
      {
        'title': 'Firewalls and IDS/IPS',
        'pdf': 'https://example.com/cyber7.pdf',
      },
      {
        'title': 'Ethical Hacking Introduction',
        'pdf': 'https://example.com/cyber8.pdf',
      },
      {'title': 'Malware Analysis', 'pdf': 'https://example.com/cyber9.pdf'},
      {
        'title': 'Security Auditing & Compliance',
        'pdf': 'https://example.com/cyber10.pdf',
      },
      {
        'title': 'Final Project: Vulnerability Assessment',
        'pdf': 'https://example.com/cyber11.pdf',
      },
    ],
  },
  {
    'image': "assets/demo1.jpg",
    'title': "Backend Developer",
    'icon': Icon(Icons.book, color: Colors.white),
    'subtitle': "11 Courses",
    'duration': "10 hr 30 min",
    'fee': "10000",
    'pdf': "https://www.tutorialspoint.com/android/android_tutorial.pdf",
    'chapters': [
      {
        'title': 'Introduction to Backend',
        'pdf': 'https://example.com/cyber1.pdf',
      },
      {
        'title': 'HTTP & REST API\'s',
        'pdf': 'https://example.com/cyber2.pdf',
      },
      {'title': 'Databases', 'pdf': 'https://example.com/cyber3.pdf'},
      {'title': 'Network Security', 'pdf': 'https://example.com/cyber4.pdf'},
      {
        'title': 'Authentication & Authorization',
        'pdf': 'https://example.com/cyber5.pdf',
      },
      {
        'title': 'Authentication & Authorization',
        'pdf': 'https://example.com/cyber6.pdf',
      },
      {
        'title': 'Server & Routing',
        'pdf': 'https://example.com/cyber7.pdf',
      }
    ],
  },
];
