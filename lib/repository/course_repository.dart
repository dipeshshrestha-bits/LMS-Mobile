import 'package:lms_mobile/core/services/course_services.dart';
import 'package:lms_mobile/model/course/course_category.dart';

class CourseRepository {
  final CourseService courseService;

  CourseRepository({required this.courseService});

  Future<CourseCategory?> getCourses() async {
    final courses = await courseService.fetchCourse();
    return courses;
  }
}
