import 'package:lms_mobile/model/courses_model/data.dart';

class CourseCategory {
    CourseCategory({
        required this.status,
        required this.data,
        required this.message,
    });

    final int? status;
    final Data? data;
    final String? message;

    factory CourseCategory.fromJson(Map<String, dynamic> json){ 
        return CourseCategory(
            status: json["status"],
            data: json["data"] == null ? null : Data.fromJson(json["data"]),
            message: json["message"],
        );
    }

    Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
        "message": message,
    };

}


