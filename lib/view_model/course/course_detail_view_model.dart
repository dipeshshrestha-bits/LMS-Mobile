import 'package:flutter/material.dart';
import 'package:lms_mobile/model/course/course_detail.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/repository/course/course_detail_repository.dart';

class CourseViewModel extends ChangeNotifier {
  final CourseRepository _courseRepository = CourseRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<CourseItem> _courses = [];
  List<CourseItem> get courses => _courses;

  Course? _course;
  Course? get course => _course;

  bool _isDisposed = false;

  

  // PDF download states
  final Map<String, bool> _pdfDownloadStates = {};
  final Map<String, double> _pdfDownloadProgress = {};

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
    _course = null;
    safeNotifyListeners();

    try {
      final response = await _courseRepository.getCoursesByCategory(categorySlug);

      if (response.isSuccess) {
        _courses = response.data ?? [];
        _errorMessage = null;
      } else {
        _errorMessage = response.message ?? 'Failed to fetch courses';
        _courses = [];
      }
    } catch (e) {
      _errorMessage = 'Error fetching courses: $e';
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
      // UPDATED: getCourseDetail now returns a Course, not ApiResponse<CourseDetail>
      final fetchedCourse = await _courseRepository.getCourseDetail(courseSlug);

      _course = fetchedCourse;
      _errorMessage = null;

      // Clear previous download states when loading new course
      _pdfDownloadStates.clear();
      _pdfDownloadProgress.clear();
    } catch (e) {
      _errorMessage = 'Error fetching course detail: $e';
      _course = null;
    } finally {
      _isLoading = false;
      safeNotifyListeners();
    }
  }

  /// Get modules from current course
  List<Module> get modules => _course?.modules ?? [];

  /// Get mock exams from current course
  List<MockExam> get mockExams => _course?.mockExams ?? [];

  /// Get PDFs from current course
  List<Pdf> get pdfs => _course?.pdfs ?? [];

  /// Get videos from current course
  List<Video> get videos => _course?.videos ?? [];

  /// Get course by slug from local list
  CourseItem? getCourseItemBySlug(String slug) {
    try {
      return _courses.firstWhere((course) => course.slug == slug);
    } catch (e) {
      return null;
    }
  }

  /// PDF-specific methods
  Pdf? getPdfById(String pdfId) {
    final int? id = int.tryParse(pdfId);
    if (id == null) return null;
    try {
      return pdfs.firstWhere((pdf) => pdf.id == id);
    } catch (e) {
      return null;
    }
  }

  String getPdfDownloadUrl(String pdfId) {
    final pdf = getPdfById(pdfId);
    return pdf?.filePath ?? '';
  }

  bool isPdfDownloading(String pdfId) => _pdfDownloadStates[pdfId] ?? false;
  double getPdfDownloadProgress(String pdfId) => _pdfDownloadProgress[pdfId] ?? 0.0;

  void setPdfDownloadState(String pdfId, bool isDownloading) {
    _pdfDownloadStates[pdfId] = isDownloading;
    safeNotifyListeners();
  }

  void setPdfDownloadProgress(String pdfId, double progress) {
    _pdfDownloadProgress[pdfId] = progress;
    safeNotifyListeners();
  }

  void clearPdfDownloadState(String pdfId) {
    _pdfDownloadStates.remove(pdfId);
    _pdfDownloadProgress.remove(pdfId);
    safeNotifyListeners();
  }

  void clearAllPdfDownloadStates() {
    _pdfDownloadStates.clear();
    _pdfDownloadProgress.clear();
    safeNotifyListeners();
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
    _course = null;
    _errorMessage = null;
    clearAllPdfDownloadStates();
    safeNotifyListeners();
  }
}
