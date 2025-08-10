class Courses {
  Courses({required this.status, required this.data, required this.message});

  final int? status;
  final Data? data;
  final String? message;

  factory Courses.fromJson(Map<String, dynamic> json) {
    return Courses(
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

class Data {
  Data({required this.courses});

  final List<dynamic> courses;

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      courses:
          json["courses"] == null
              ? []
              : List<dynamic>.from(json["courses"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {"courses": courses.map((x) => x).toList()};
}
