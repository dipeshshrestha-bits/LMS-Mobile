import 'package:lms_mobile/model/courses_model/course.dart';

class Data {
    Data({
        required this.courses,
    });

    final List<Course> courses;

    factory Data.fromJson(Map<String, dynamic> json){ 
        return Data(
            courses: json["courses"] == null ? [] : List<Course>.from(json["courses"]!.map((x) => Course.fromJson(x))),
        );
    }

    Map<String, dynamic> toJson() => {
        "courses": courses.map((x) => x.toJson()).toList(),
    };

}