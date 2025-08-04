import 'package:lms_mobile/screens/home_screen.dart';



class PaginatedCourseResponse {
  final List<Course> courses;
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final bool hasNextPage;

  PaginatedCourseResponse({
    required this.courses,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.hasNextPage,
  });
}