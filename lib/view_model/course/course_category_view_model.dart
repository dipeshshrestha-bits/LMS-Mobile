import 'package:flutter/material.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/repository/course/course_category_repo.dart';
import 'package:lms_mobile/repository/course/course_detail_repository.dart';

class CourseCategoryViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<Category> _categories = [];
  List<Category> get categories => _categories;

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

  /// Fetch categories and attach courses per category
  Future<void> getCategoriesWithCourses() async {
    _isLoading = true;
    _errorMessage = null;
    safeNotifyListeners();

    try {
      // Fetch categories
      final ApiResponse<CategoriesData> categoryResponse =
          await _courseCategoryRepo.getCourseCategories();

      if (!categoryResponse.isSuccess) {
        throw Exception(
          'Failed to fetch categories: ${categoryResponse.message}',
        );
      }

      // FIXED: Access categories through data.categories (nested structure)
      final categoriesList = categoryResponse.data?.data?.categories ?? [];

      if (categoriesList.isEmpty) {
        _categories = [];
        _isLoading = false;
        safeNotifyListeners();
        return;
      }

      // Fetch courses for each category
      for (var category in categoriesList) {
        final ApiResponse<List<CourseItem>> coursesResponse =
            (await _courseRepository.getCoursesByCategory(category.slug ?? ""))
                as ApiResponse<List<CourseItem>>;

        if (coursesResponse.isSuccess) {
          // Attach courses to this category
          category.courses = coursesResponse.data ?? [];
        } else {
          // If fetching courses fails for one category, continue with others
          category.courses = [];
          print(
            'Failed to fetch courses for category ${category.slug}: ${coursesResponse.message}',
          );
        }

        // Add a small delay to avoid overwhelming the API
        await Future.delayed(const Duration(milliseconds: 100));
      }

      _categories = categoriesList;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to load categories: $e';
      _categories = [];
      print('Error in getCategoriesWithCourses: $e');
    } finally {
      _isLoading = false;
      safeNotifyListeners();
    }
  }

  /// Refresh data
  Future<void> refresh() async {
    await getCategoriesWithCourses();
  }

  /// Get courses for a specific category
  List<CourseItem> getCoursesForCategory(String categorySlug) {
    try {
      final category = _categories.firstWhere(
        (cat) => cat.slug == categorySlug,
      );
      return category.courses ?? [];
    } catch (e) {
      return [];
    }
  }

  /// Get category by slug
  Category? getCategoryBySlug(String slug) {
    try {
      return _categories.firstWhere((cat) => cat.slug == slug);
    } catch (e) {
      return null;
    }
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    safeNotifyListeners();
  }
}
