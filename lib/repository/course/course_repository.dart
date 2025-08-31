import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';

class CourseRepository {
  final String baseUrl = "https://lms.neptechpal.com.np/api";

  /// Fetch all categories
  Future<ApiResponse<List<Category>>> getCategories() async {
    final url = "$baseUrl/course-categories";
    print("📡 Fetching categories from: $url");

    try {
      final response = await http.get(Uri.parse(url));
      print("📡 Categories response: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final categoriesJson = decoded['data']['categories'] as List;
        final categories =
            categoriesJson.map((c) => Category.fromJson(c)).toList();
        return ApiResponse.success(categories);
      } else {
        return ApiResponse.error(
            "Failed to fetch categories. Code: ${response.statusCode}");
      }
    } catch (e) {
      return ApiResponse.error("Network error: $e");
    }
  }

  /// Fetch courses by category slug
  Future<ApiResponse<List<CourseItem>>> getCoursesByCategory(
      String categorySlug) async {
    final url = "$baseUrl/courses/list?category=$categorySlug";
    print("📡 Fetching courses from: $url");

    try {
      final response = await http.get(Uri.parse(url));
      print("📡 Courses response: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded['data'] != null && decoded['data']['courses'] != null) {
          final coursesJson = decoded['data']['courses'] as List;
          final courses =
              coursesJson.map((item) => CourseItem.fromJson(item)).toList();
          return ApiResponse.success(courses);
        }
        return ApiResponse.success([]);
      } else {
        return ApiResponse.error(
            "Failed to load courses. Code: ${response.statusCode}");
      }
    } catch (e) {
      return ApiResponse.error("Network error: $e");
    }
  }

  /// Fetch course detail (with pdf, video, mock exams etc.)
  Future<ApiResponse<CourseDetail>> getCourseDetail(String courseSlug) async {
    final url = "$baseUrl/course/$courseSlug";
    print("📡 Fetching course detail from: $url");

    try {
      final response = await http.get(Uri.parse(url));
      print("📡 Course detail response (${response.statusCode}): ${response.body}");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final detail = CourseDetail.fromJson(decoded);
        return ApiResponse.success(detail);
      } else {
        return ApiResponse.error(
            "Failed to load course detail. Code: ${response.statusCode}");
      }
    } catch (e) {
      return ApiResponse.error("Network error: $e");
    }
  }
}
