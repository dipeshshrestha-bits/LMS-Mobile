import 'dart:convert';
import 'package:http/http.dart' as http;

class CoursesApiService {
  final String baseUrl = "https://yourapi.com/api"; // Change to your real API

  /// Fetch all courses
  Future<Map<String, dynamic>> fetchAllCourses() async {
    final response = await http.get(Uri.parse("$baseUrl/courses"));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed to load courses: ${response.statusCode}");
    }
  }

  /// Fetch courses by category ID
  Future<Map<String, dynamic>> fetchCoursesByCategory(int categoryId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/courses?category_id=$categoryId"),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception(
        "Failed to load courses for category $categoryId: ${response.statusCode}",
      );
    }
  }
}
