  import 'dart:convert';
  import 'package:http/http.dart' as http;
  import 'package:lms_mobile/core/constant/app_urls.dart' as b;
  import 'package:lms_mobile/model/course/course_category.dart';

  class CourseService {
    final String baseUrl;

    
    CourseService({this.baseUrl = b.baseUrl});

    Future<CourseCategory?> fetchCourse() async {
      try {
        final url = Uri.parse("$baseUrl/courses/list");
        final response = await http.get(url);

        if (response.statusCode == 200) {
          final jsonData = json.decode(response.body);
          return CourseCategory.fromJson(jsonData);
        } else {
          print("Error: ${response.statusCode}");
          return null;
        }
      } catch (e) {
        print("Exception: $e");
        return null;
      }
    }
  }
