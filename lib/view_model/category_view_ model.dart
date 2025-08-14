import 'package:flutter/foundation.dart';
import 'package:lms_mobile/model/course_category.dart';
import 'package:lms_mobile/repository/category_repositry.dart';


class CoursesViewModel extends ChangeNotifier {
  final CoursesRepository _repository;

  CoursesViewModel(this._repository);

  bool _isLoading = false;
  CourseCategory? _courses;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  CourseCategory? get courses => _courses;
  String? get errorMessage => _errorMessage;

  /// Fetch all courses
  Future<void> fetchAllCourses() async {
    _isLoading = true;
    notifyListeners();
    try {
      _courses = await _repository.getAllCourses();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  /// Fetch courses by category
  Future<void> fetchCoursesByCategory(int categoryId) async {
    _isLoading = true;
    notifyListeners();
    try {
      _courses = await _repository.getCoursesByCategory(categoryId);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }
}
