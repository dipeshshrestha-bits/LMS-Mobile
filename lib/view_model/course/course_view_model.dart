import 'package:flutter/material.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/repository/course/course_repository.dart';

class CourseViewModel extends ChangeNotifier {
  final CourseRepository _courseRepository = CourseRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<CourseItem> _courses = [];
  List<CourseItem> get courses => _courses;

  CourseDetail? _courseDetail;
  CourseDetail? get courseDetail => _courseDetail;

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
    _courseDetail = null;
    safeNotifyListeners();

    try {
      final ApiResponse<List<CourseItem>> response =
          await _courseRepository.getCoursesByCategory(categorySlug);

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
      final ApiResponse<CourseDetail> response =
          await _courseRepository.getCourseDetail(courseSlug);

      if (response.isSuccess && response.data != null) {
        _courseDetail = response.data;
        _errorMessage = null;

        // Clear previous download states when loading new course
        _pdfDownloadStates.clear();
        _pdfDownloadProgress.clear();
      } else {
        _errorMessage = response.message ?? 'Failed to fetch course detail';
        _courseDetail = null;
      }
    } catch (e) {
      _errorMessage = 'Error fetching course detail: $e';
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
  List<Pdf> get pdfs {
    if (_courseDetail?.data.course.pdf == null) return [];
    return _courseDetail!.data.course.pdf
        .map((pdf) => Pdf(
              id: pdf.id,
              title: pdf.title,
              description: pdf.description,
              filePath: pdf.filePath ?? pdf.filePath ?? '',
               type: 'pdf', // map file_path
            ))
        .toList();
  }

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

  List<Pdf> getPdfsByModule(String moduleId) {
    return pdfs.where((pdf) => pdf.moduleId == moduleId).toList();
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
    _courseDetail = null;
    _errorMessage = null;
    clearAllPdfDownloadStates();
    safeNotifyListeners();
  }
}
