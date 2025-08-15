  import 'dart:convert';
  import 'package:http/http.dart' as http;
  import 'package:lms_mobile/constant/constant.dart';
  import 'package:lms_mobile/model/courses_model/course_category.dart';

  class CourseService {
    final String baseUrl;

    
    CourseService({this.baseUrl = BASE_URL});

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
