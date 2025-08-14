


import 'package:lms_mobile/core/services/api_services.dart';
import 'package:lms_mobile/model/course_category.dart';

class CoursesRepository {
  final CoursesApiService _apiService;

  CoursesRepository(this._apiService);

  /// Get all courses
  Future<CourseCategory> getAllCourses() async {
    final jsonData = await _apiService.fetchAllCourses();
    return CourseCategory.fromJson(jsonData);
  }

  /// Get courses by category
  Future<CourseCategory> getCoursesByCategory(int categoryId) async {
    final jsonData = await _apiService.fetchCoursesByCategory(categoryId);
    return CourseCategory.fromJson(jsonData);
  }
}
