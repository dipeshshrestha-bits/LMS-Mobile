import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/model/course/course.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
// Assuming this is where your models are

class CourseRepository {
  // Get detailed course information by course slug
  Future<ApiResponse<CourseDetail>> getCourseDetail(String courseSlug) async {
    try {
      final response = await http.get(
        Uri.parse('https://lms.neptechpal.com.np/api/course/$courseSlug'),
      );
      
      final jsonResponse = json.decode(response.body);
      
      return ApiResponse.fromHttpResponse<CourseDetail>(
        jsonResponse,
        (data) {
          // The API response structure matches your CourseDetail model
          return CourseDetail.fromJson(data);
        },
        statusCode: response.statusCode,
      );
    } catch (e) {
      return ApiResponse.error('Network error: $e');
    }
  }

  // Optional: Get courses by category slug (if you need this method)
  Future<ApiResponse<List<CourseItem>>> getCourses(String categorySlug) async {
    try {
      final response = await http.get(
        Uri.parse('https://lms.neptechpal.com.np/api/courses/list?category=$categorySlug'),
      );
      
      final jsonResponse = json.decode(response.body);
      
      return ApiResponse.fromHttpResponse<List<CourseItem>>(
        jsonResponse,
        (data) {
          if (data['courses'] is List) {
            final courses = data['courses'] as List;
            return courses.map((item) => CourseItem.fromJson(item)).toList();
          }
          return [];
        },
        statusCode: response.statusCode,
      );
    } catch (e) {
      return ApiResponse.error('Network error: $e');
    }
  }
}