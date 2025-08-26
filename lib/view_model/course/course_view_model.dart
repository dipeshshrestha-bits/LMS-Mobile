import 'package:flutter/material.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/repository/course/course_repository.dart';

class CourseViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;
 
  List<CourseItem> _courses = [];
  List<CourseItem> get courses => _courses;

  CourseDetail? _courseDetail;
  CourseDetail? get courseDetail => _courseDetail;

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

  /// Fetch courses by category slug
  Future<void> getCoursesByCategory(String categorySlug) async {
    _isLoading = true;
    _errorMessage = null;
    _courseDetail = null;
    safeNotifyListeners();

    try {
      print("Fetching courses for category: $categorySlug");
      
      final ApiResponse<List<CourseItem>> response = await _courseRepository.getCourses(categorySlug);

      if (response.isSuccess) {
        _courses = response.data ?? [];
        print("Fetched ${_courses.length} courses");
        _errorMessage = null;
      } else {
        _errorMessage = response.message ?? 'Failed to fetch courses';
        print("Failed to fetch courses: $_errorMessage");
        _courses = [];
      }
    } catch (e) {
      _errorMessage = 'Error fetching courses: $e';
      print("Exception in getCoursesByCategory: $e");
      _courses = [];
    } finally {
      _isLoading = false;
      safeNotifyListeners();
    }
  }

  /// Fetch detailed course information
  Future<void> getCourseDetail(String courseSlug) async {
    _isLoading = true;
    _errorMessage = null;
    safeNotifyListeners();

    try {
      print("Fetching course detail: $courseSlug");
      
      final ApiResponse<CourseDetail> response = await _courseRepository.getCourseDetail(courseSlug);

      if (response.isSuccess && response.data != null) {
        _courseDetail = response.data;
        print("Fetched course detail: ${_courseDetail!.data.course.title}");
        _errorMessage = null;
      } else {
        _errorMessage = response.message ?? 'Failed to fetch course detail';
        print("Failed to fetch course detail: $_errorMessage");
        _courseDetail = null;
      }
    } catch (e) {
      _errorMessage = 'Error fetching course detail: $e';
      print("Exception in getCourseDetail: $e");
      _courseDetail = null;
    } finally {
      _isLoading = false;
      safeNotifyListeners();
    }
  }

  /// Get modules from current course detail
  List<Module> get modules => _courseDetail?.data.course.module ?? [];

  /// Get mock exams from current course detail
  List<MockExam> get mockExams => _courseDetail?.data.course.mockExams ?? [];

  /// Get PDFs from current course detail
  List<Pdf> get pdfs => _courseDetail?.data.course.pdf ?? [];

  /// Get videos from current course detail
  Map<String, Video> get videos => _courseDetail?.data.course.video ?? {};

  /// Get course by slug from local list
  CourseItem? getCourseItemBySlug(String slug) {
    try {
      return _courses.firstWhere((course) => course.slug == slug);
    } catch (e) {
      return null;
    }
  }

  /// Refresh courses list
  Future<void> refreshCourses(String categorySlug) async {
    await getCoursesByCategory(categorySlug);
  }

  /// Refresh course detail
  Future<void> refreshCourseDetail(String courseSlug) async {
    await getCourseDetail(courseSlug);
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    safeNotifyListeners();
  }

  /// Clear all data
  void clearData() {
    _courses = [];
    _courseDetail = null;
    _errorMessage = null;
    safeNotifyListeners();
  }
}