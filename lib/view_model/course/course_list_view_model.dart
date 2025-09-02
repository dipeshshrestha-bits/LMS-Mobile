import 'package:flutter/material.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/model/course/course_list.dart';
import 'package:lms_mobile/repository/course/course_list_repository.dart';

class CourseListViewModel extends ChangeNotifier {
  final CourseListRepository repository;

  CourseListViewModel({required this.repository});

  List<CourseItem> _courses = [];
  List<CourseItem> get courses => _courses;

  bool _loading = false;
  bool get loading => _loading;

  String? _error;
  String? get error => _error;

  // Fetch all courses
  Future<void> fetchAllCourses() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final ApiResponse<List<CourseItem>> response =
          await repository.getAllCourses();

      if (response.status == Status.success) {
        _courses = response.data ?? [];
      } else {
        _error = response.message ?? "Failed to fetch courses";
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
