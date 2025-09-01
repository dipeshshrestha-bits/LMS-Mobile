import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';

class CourseRepository {
  final String baseUrl = "https://lms.neptechpal.com.np/api";

  Future<ApiResponse<List<Category>>> getCategories() async {
    final url = "$baseUrl/course-categories";
    print("Fetching categories from: $url");    

    try {
      final networkService = NetworkApiService();

      // Call getResponse
      final response = await networkService.getResponse(url);

      if (response.status == Status.success) {
        final data = response.data;

        List categoriesJson = [];
        if (data['data'] != null && data['data']['categories'] != null) {
          categoriesJson = data['data']['categories'] as List;
        } else if (data['categories'] != null) {
          categoriesJson = data['categories'] as List;
        } else {
          return ApiResponse.error("Invalid response format from server");
        }

        final categories =
            categoriesJson.map((c) => Category.fromJson(c)).toList();
        return ApiResponse.success(
          categories,
          "Categories fetched successfully",
        );
      } else {
        return ApiResponse.error(
          response.message ?? "Failed to fetch categories",
        );
      }
    } catch (e) {
      print("Error fetching categories: $e");
      return ApiResponse.error("Network error: $e");
    }
  }

  Future<ApiResponse<List<CourseItem>>> getCoursesByCategory(
    String categorySlug,
  ) async {
    final url = "$baseUrl/category/$categorySlug/course";
    print("Fetching courses from: $url");

    try {
      final response = await http.get(Uri.parse(url));
      print("📡 Courses response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        // Handle different response structures
        if (decoded['data'] != null && decoded['data']['courses'] != null) {
          final coursesJson = decoded['data']['courses'] as List;
          final courses =
              coursesJson.map((item) => CourseItem.fromJson(item)).toList();
          return ApiResponse.success(courses);
        } else if (decoded['courses'] != null) {
          final coursesJson = decoded['courses'] as List;
          final courses =
              coursesJson.map((item) => CourseItem.fromJson(item)).toList();
          return ApiResponse.success(courses);
        } else {
          return ApiResponse.success([]);
        }
      } else if (response.statusCode == 404) {
        return ApiResponse.error("Courses not found for this category");
      } else {
        return ApiResponse.error(
          "Failed to load courses. Code: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Error fetching courses: $e");
      return ApiResponse.error("Network error: $e");
    }
  }

  Future<ApiResponse<CourseDetail>> getCourseDetail(String courseSlug) async {
    final List<String> endpoints = [
      "$baseUrl/courses/list",
      "$baseUrl/courses/$courseSlug",
      "$baseUrl/courses/detail",
    ];

    ApiResponse<CourseDetail>? lastResponse;

    for (final url in endpoints) {
      print("Trying course detail endpoint: $url");

      try {
        final response = await http.get(Uri.parse(url));
        print("Course detail response status: ${response.statusCode}");

        if (response.statusCode == 200) {
          final decoded = json.decode(response.body);

          if (decoded['data'] != null && decoded['data']['course'] != null) {
            final detail = CourseDetail.fromJson(decoded);
            return ApiResponse.success(detail);
          } else if (decoded['course'] != null) {
            final modifiedJson = {
              'status': 200,
              'data': {'course': decoded['course']},
              'message': 'Course details fetched successfully',
            };
            final detail = CourseDetail.fromJson(modifiedJson);
            return ApiResponse.success(detail);
          }
        }

        lastResponse = ApiResponse.error(
          "Failed to load course detail. Code: ${response.statusCode}",
        );

        if (response.statusCode != 404) {
          break;
        }
      } catch (e) {
        print("Error with endpoint $url: $e");
        lastResponse = ApiResponse.error("Network error: $e");
      }
    }

    return lastResponse ?? ApiResponse.error("All endpoints failed");
  }
}
