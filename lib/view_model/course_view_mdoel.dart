import 'package:flutter/material.dart';
import 'package:lms_mobile/model/courses_model/course_category.dart';
import 'package:lms_mobile/repository/course_repository.dart';

class CourseProvider with ChangeNotifier {
  final CourseRepository courseRepository;

  CourseProvider({required this.courseRepository});

  CourseCategory? _courses;
  bool _isLoading = false;
  String? _error;

  CourseCategory? get courses => _courses;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchCourses() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final fetchedCourses = await courseRepository.getCourses();
      if (fetchedCourses != null) {
        _courses = fetchedCourses;
      } else {
        _error = "Failed to fetch courses";
      }
    } catch (e) {
      _error = "Exception: $e";
    }

    _isLoading = false;

  
    if (hasListeners) notifyListeners();
  }
}
