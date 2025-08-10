import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lms_mobile/model/carousel_model.dart';
import 'package:lms_mobile/model/course_model.dart';
import 'package:lms_mobile/model/user_profile_model.dart';
import 'package:lms_mobile/view/all_courses_screens/all%20categories%20sceen.dart';
import 'package:lms_mobile/view/home/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lms_mobile/model/category_model.dart';

class ApiService {
  // Simulate API calls with Future.delayed
  static Future<List<CategoryModel>> fetchCategories() async {
    await Future.delayed(Duration(seconds: 1));
    return [
      CategoryModel(
        id: 1,
        title: "Technology",
        color: Colors.blue,
        subtitle: "12 courses",
      ),
      CategoryModel(
        id: 2,
        title: "Science",
        color: Colors.green,
        subtitle: "10 courses",
      ),
      CategoryModel(
        id: 3,
        title: "Art",
        color: Colors.purple,
        subtitle: "8 courses",
      ),
      CategoryModel(
        id: 4,
        title: "Business",
        color: Colors.orange,
        subtitle: "15 courses",
      ),
      CategoryModel(
        id: 5,
        title: "Languages",
        color: Colors.red,
        subtitle: "6 courses",
      ),
    ];
  }

  static Future<List<Course>> fetchDemandCourses() async {
    await Future.delayed(Duration(seconds: 1));
    return [
      Course(
        id: 1,
        title: "App development demo classes-Zoom course 2083",
        subtitle: "Bibek Acharya",
        payment: "Free",
        image: "assets/books.png",
        instructor: "Bibek Acharya",
        rating: 4.5,
        studentsCount: 1200,
        isFree: true,
      ),
      Course(
        id: 2,
        title: "Graphic Designing classes-(Basic to Advanced)",
        subtitle: "Dipesh Shrestha",
        payment: "\$300",
        image: "assets/career.png",
        instructor: "Dipesh Shrestha",
        rating: 4.8,
        studentsCount: 850,
        isFree: false,
      ),
      Course(
        id: 3,
        title: "Django classes-Zoom course 2083",
        subtitle: "Bibek Acharya",
        payment: "Free",
        image: "assets/career.png",
        instructor: "Bibek Acharya",
        rating: 4.3,
        studentsCount: 950,
        isFree: true,
      ),
    ];
  }

  static Future<List<Course>> fetchRecentCourses() async {
    await Future.delayed(Duration(seconds: 1));
    return [
      Course(
        id: 4,
        title: "Frontend Development with Python",
        subtitle: "Learning with best developer from Pokhara",
        payment: "\$250",
        image: "assets/books.png",
        rating: 4.6,
        studentsCount: 600,
        isFree: false,
      ),
      Course(
        id: 5,
        title: "Backend Development with Python",
        subtitle: "Learning with best developer from Pokhara",
        payment: "\$350",
        image: "assets/career.png",
        rating: 4.7,
        studentsCount: 750,
        isFree: false,
      ),
      Course(
        id: 6,
        title: "Cyber Security Courses",
        subtitle: "Learning with best developer from Pokhara",
        payment: "\$400",
        image: "assets/login.png",
        rating: 4.9,
        studentsCount: 400,
        isFree: false,
      ),
      Course(
        id: 7,
        title: "MERN Stack Development",
        subtitle: "Learning with best developer from Pokhara",
        payment: "\$500",
        image: "assets/google.png",
        rating: 4.8,
        studentsCount: 1100,
        isFree: false,
      ),
    ];
  }

  static Future<List<CarouselItem>> fetchCarouselItems() async {
    await Future.delayed(Duration(milliseconds: 500));
    return [
      CarouselItem(
        image: "assets/books.png",
        title: "New Course Alert",
        description: "Discover amazing courses",
      ),
      CarouselItem(
        image: "assets/career.png",
        title: "Career Boost",
        description: "Advance your career",
      ),
      CarouselItem(
        image: "assets/login.png",
        title: "Special Offer",
        description: "Limited time discount",
      ),
      CarouselItem(
        image: "assets/liveclasses.png",
        title: "Live Classes",
        description: "Join live sessions",
      ),
      CarouselItem(
        image: "assets/neplearn.png",
        title: "NepLearn",
        description: "Your learning partner",
      ),
    ];
  }

  static Future<UserProfile?> fetchUserProfile() async {
    // Simulate delay
    await Future.delayed(Duration(milliseconds: 300));

    // Try to get user JSON from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString('user');
    if (userString != null) {
      try {
        final Map<String, dynamic> userMap = jsonDecode(userString);
        return UserProfile.fromJson(userMap);
      } catch (e) {
        // parsing error
        return null;
      }
    }

    // Return null or default if no user found
    return null;
  }
}