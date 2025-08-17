import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:lms_mobile/core/constant/app_urls.dart';

class CourseRepository {
  final NetworkApiService _networkApiService = NetworkApiService();

  /// Fetch courses by category slug
  Future<ApiResponse<Course>> getCourses(String categorySlug) async {
    try {
      // Correct spelling of query parameter
      final url = "${AppUrls.courseList}?category=$categorySlug";
      print("API URL: $url");

      final response = await _networkApiService.getResponse(url);
      print("Raw API response: ${response.data}");

      if (response.success && response.data != null) {
        final coursesData = Course.fromJson(response.data);
        return ApiResponse<Course>.success(
          coursesData,
          response.message ?? "Courses fetched successfully",
        );
      } else {
        return ApiResponse<Course>.error(response.message ?? "Failed to fetch courses");
      }
    } catch (e) {
      return ApiResponse<Course>.error("Error fetching courses: $e");
    }
  }
}
