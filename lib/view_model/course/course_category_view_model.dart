import 'package:flutter/material.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/repository/course/course_category_repo.dart';
import 'package:lms_mobile/repository/course/course_repository.dart';

class CourseCategoryViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  

  List<Categories> _categories = [];
  List<Categories> get categories => _categories;

  final CourseCategoryRepo _courseCategoryRepo = CourseCategoryRepo();
  final CourseRepository _courseRepository = CourseRepository();

  bool _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  void safeNotifyListeners() {
    if (!_isDisposed) notifyListeners();
  }

  /// Fetch categories and attach first 3 courses per category
Future<void> getCategoriesWithCourses() async {
  _isLoading = true;
  safeNotifyListeners();

  // Fetch categories
  final categoryResponse = await _courseCategoryRepo.getCourseCategories();
  final categoriesList = categoryResponse.data?.data?.categories ?? [];

  // Fetch courses **per category only**
  for (var category in categoriesList) {
    final coursesResponse =
        await _courseRepository.getCourses(category.slug ?? "");
    final catCourses = coursesResponse.data?.data?.courses ?? [];

    // Attach all courses for this category
    category.courses = catCourses;
  }

  _categories = categoriesList;
  _isLoading = false;
  safeNotifyListeners();
}


}