import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/model/course/course_list.dart';

class CourseListRepository {
  final String baseUrl = "https://lms.neptechpal.com.np/api";
  final NetworkApiService _networkApiService = NetworkApiService();

  // Add your token here if required
  final String token = "YOUR_TOKEN_HERE";

  Future<ApiResponse<List<CourseItem>>> getAllCourses() async {
    final url = "$baseUrl/courses/list";
    print("Fetching all courses from: $url");

    try {
      final response = await _networkApiService.getResponse(
        url,
        // headers: {
        //   'Authorization': 'Bearer $token', // pass the token
        // },
      );

      if (response.status == Status.success) {
        final data = response.data;

        List coursesJson = [];
        if (data['data'] != null && data['data']['courses'] != null) {
          coursesJson = data['data']['courses'] as List;
        } else if (data['courses'] != null) {
          coursesJson = data['courses'] as List;
        } else {
          return ApiResponse.error("Invalid response format from server");
        }

        final courses =
            coursesJson.map((c) => CourseItem.fromJson(c)).toList();
        return ApiResponse.success(courses, "Courses fetched successfully");
      } else {
        return ApiResponse.error(response.message ?? "Failed to fetch courses");
      }
    } catch (e) {
      print("Error fetching all courses: $e");
      return ApiResponse.error("Network error: $e");
    }
  }
}
