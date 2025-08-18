import 'package:flutter/material.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:lms_mobile/repository/course/course_repository.dart';

class CourseViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Courses> _courses = [];
  List<Courses> get courses => _courses;

  final CourseRepository _courseRepository = CourseRepository();

  bool _isDisposed = false; // ✅ track disposal

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  void safeNotifyListeners() {
    if (!_isDisposed) notifyListeners();
  }

  /// Fetch courses by category slug
  Future<void> getCoursesByCategory(String categorySlug) async {
    _isLoading = true;
    safeNotifyListeners();

    print("Fetching courses for slug: $categorySlug");
    final response = await _courseRepository.getCourses(categorySlug);

    if (response.success) {
      final courseList = response.data?.data?.courses ?? [];
      print("Fetched courses count: ${courseList.length}");
      courseList.forEach((c) => print("Course title: ${c.title}"));
      _courses = courseList;
    } else {
      print("Failed to fetch courses: ${response.message}");
      _courses = [];
    }

    _isLoading = false;
    safeNotifyListeners(); // ✅ safe call
  }
}
