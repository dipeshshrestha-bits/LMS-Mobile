import 'package:flutter/material.dart';
import 'package:lms_mobile/view/all_courses_screens/all%20categories%20sceen.dart';
// home screen -> All Categories
class CourseCategory {
  final int id;
  final String title;
  final String subtitle;
  final int courseCount;
  final CategoryType type;
  final IconData icon;
  final Color color;
  final String description;

  CourseCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.courseCount,
    required this.type,
    required this.icon,
    required this.color,
    required this.description,
  });
}