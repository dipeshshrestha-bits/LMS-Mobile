import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/course/course_detail.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';

class CourseRepository {
  final String baseUrl = "https://lms.neptechpal.com.np/api";
  final NetworkApiService _networkApiService = NetworkApiService();

  Future<ApiResponse<List<Category>>> getCategories() async {
    final url = "$baseUrl/course-categories";
    print("Fetching categories from: $url");

    try {
      final response = await _networkApiService.getResponse(url);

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
      print("Courses response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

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

  Future<Course> getCourseDetail(String slug) async {
    final ApiResponse<dynamic> response = await _networkApiService.getResponse(
      "$baseUrl/course/$slug",
    );

    if (response.status == Status.success) {
      final courseDetail = CourseDetail.fromJson(response.data);
      return courseDetail.data.course; // return Course
    } else {
      throw Exception(response.message ?? "Failed to fetch course");
    }
  }

  Future<List<Pdf>> fetchPdf(String courseUrl) async {
    final apiResponse = await _networkApiService.getResponse(courseUrl);

    if (apiResponse.status == Status.success) {
      try {
        final courseJson = apiResponse.data["data"]["course"];
        final pdfJson = courseJson["pdf"] ?? [];

        if (pdfJson is List && pdfJson.isNotEmpty) {
          return pdfJson.map((p) => Pdf.fromJson(p)).toList();
        } else if (pdfJson is Map<String, dynamic>) {
          return pdfJson.values.map((v) => Pdf.fromJson(v)).toList();
        }
      } catch (e) {
        print("Failed to parse pdf: $e");
      }
    } else {
      print("Error fetching pdf: ${apiResponse.message}");
    }

    return [];
  }

  Future<List<Video>> fetchVideos(String courseUrl) async {
    final apiResponse = await _networkApiService.getResponse(courseUrl);

    if (apiResponse.status == Status.success) {
      try {
        final courseDetail = CourseDetail.fromJson(apiResponse.data);
        return courseDetail.data.course.videos;
      } catch (e) {
        print("Failed to parse videos: $e");
      }
    } else {
      print("Error fetching videos: ${apiResponse.message}");
    }

    return [];
  }


  
}
