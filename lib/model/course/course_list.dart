class CoursesResponse {
  int status;
  CoursesData data;
  String message;

  CoursesResponse({
    required this.status,
    required this.data,
    required this.message,
  });

  factory CoursesResponse.fromJson(Map<String, dynamic> json) {
    return CoursesResponse(
      status: json['status'],
      data: CoursesData.fromJson(json['data']),
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data.toJson(),
      'message': message,
    };
  }
}

class CoursesData {
  List<Course> courses;

  CoursesData({required this.courses});

  factory CoursesData.fromJson(Map<String, dynamic> json) {
    var list = json['courses'] as List;
    List<Course> coursesList = list.map((i) => Course.fromJson(i)).toList();

    return CoursesData(courses: coursesList);
  }

  Map<String, dynamic> toJson() {
    return {
      'courses': courses.map((course) => course.toJson()).toList(),
    };
  }
}

class Course {
  String title;
  String slug;
  String thumbnail;
  String price;
  String? highlightTag;
  String category;

  Course({
    required this.title,
    required this.slug,
    required this.thumbnail,
    required this.price,
    this.highlightTag,
    required this.category,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      title: json['title'],
      slug: json['slug'],
      thumbnail: json['thumbnail'],
      price: json['price'],
      highlightTag: json['highlight_tag'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'slug': slug,
      'thumbnail': thumbnail,
      'price': price,
      'highlight_tag': highlightTag,
      'category': category,
    };
  }
}
