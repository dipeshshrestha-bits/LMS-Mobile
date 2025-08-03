//   import 'package:flutter/foundation.dart';
// import 'package:lms_mobile/screens/all_courses_screens/Model/course_filter.dart';
// import 'package:lms_mobile/screens/all_courses_screens/Model/paginated_course_response.dart';
// import 'package:lms_mobile/screens/all_courses_screens/all%20categories%20sceen.dart';
// import 'package:lms_mobile/screens/all_courses_screens/res/courses_sevices.dart';
// import 'package:lms_mobile/screens/home_screen.dart';

// class CourseState extends ChangeNotifier {
//   List<Course> _courses = [];
//   List<String> _availableTags = [];
  
//   bool _isLoading = false;
//   bool _isLoadingMore = false;
//   String? _error;
  
//   CourseFilter _currentFilter = CourseFilter();
//   PaginatedCourseResponse? _paginationInfo;
//   int _currentPage = 1;
//   int _categoryId = 0;

//   List<Course> get courses => _courses;
//   List<String> get availableTags => _availableTags;
//   bool get isLoading => _isLoading;
//   bool get isLoadingMore => _isLoadingMore;
//   String? get error => _error;
//   CourseFilter get currentFilter => _currentFilter;
//   bool get hasNextPage => _paginationInfo?.hasNextPage ?? false;
//   int get totalItems => _paginationInfo?.totalItems ?? 0;

//   Future<void> initialize(int categoryId) async {
//     _categoryId = categoryId;
//     await loadCourses(reset: true);
//     await loadTags();
//   }

//   Future<void> loadCourses({bool reset = false}) async {
//     if (reset) {
//       _currentPage = 1;
//       _courses.clear();
//     }

//     _setLoading(true);
//     _clearError();

//     try {
//       final response = await CourseApiService.fetchCoursesByCategory(
//         categoryId: _categoryId,
//         page: _currentPage,
//         filter: _currentFilter,
//       );

//       if (reset) {
//         _courses = response.courses;
//       } else {
//         _courses.addAll(response.courses);
//       }

//       _paginationInfo = response;
//     } catch (e) {
//       _setError(e.toString());
//     } finally {
//       _setLoading(false);
//     }
//   }

//   Future<void> loadMoreCourses() async {
//     if (!hasNextPage || _isLoadingMore) return;

//     _isLoadingMore = true;
//     notifyListeners();

//     try {
//       _currentPage++;
//       await loadCourses();
//     } catch (e) {
//       _currentPage--;
//       _setError(e.toString());
//     } finally {
//       _isLoadingMore = false;
//       notifyListeners();
//     }
//   }

//   Future<void> loadTags() async {
//     try {
//       _availableTags = await CourseApiService.getCourseTags(_categoryId);
//       notifyListeners();
//     } catch (e) {
//       // Handle silently
//     }
//   }

//   Future<void> applyFilter(CourseFilter filter) async {
//     _currentFilter = filter;
//     await loadCourses(reset: true);
//   }

//   Future<void> searchCourses(String query) async {
//     final searchFilter = _currentFilter.copyWith(searchQuery: query);
//     await applyFilter(searchFilter);
//   }

//   Future<void> refreshCourses() async {
//     await loadCourses(reset: true);
//   }

//   Future<void> clearFilters() async {
//     await applyFilter(CourseFilter());
//   }

//   void _setLoading(bool loading) {
//     _isLoading = loading;
//     notifyListeners();
//   }

//   void _setError(String error) {
//     _error = error;
//     notifyListeners();
//   }

//   void _clearError() {
//     _error = null;
//     notifyListeners();
//   }
// }