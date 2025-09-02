class CourseDetail {
  final int status;
  final Data data;
  final String message;

  CourseDetail({
    required this.status,
    required this.data,
    required this.message,
  });

  factory CourseDetail.fromJson(Map<String, dynamic> json) {
    return CourseDetail(
      status: json['status'],
      data: Data.fromJson(json['data']),
      message: json['message'],
    );
  }
}

class Data {
  final Course course;

  Data({required this.course});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(course: Course.fromJson(json['course']));
  }
}

class Course {
  final int id;
  final String title;
  final String slug;
  final String thumbnail;
  final String price;
  final String highlightTag;
  final String category;
  final String description;
  final List<Module> modules;
  final List<MockExam> mockExams;
  final List<dynamic> classes;
  final List<Pdf> pdfs;
  final List<Video> videos;

  Course({
    required this.id,
    required this.title,
    required this.slug,
    required this.thumbnail,
    required this.price,
    required this.highlightTag,
    required this.category,
    required this.description,
    required this.modules,
    required this.mockExams,
    required this.classes,
    required this.pdfs,
    required this.videos,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      thumbnail: json['thumbnail'],
      price: json['price'],
      highlightTag: json['highlight_tag'],
      category: json['category'],
      description: json['description'],
      modules: (json['module'] as List)
          .map((m) => Module.fromJson(m))
          .toList(),
      mockExams: (json['mock_exams'] as List)
          .map((e) => MockExam.fromJson(e))
          .toList(),
      classes: json['classes'] as List<dynamic>,
      pdfs: _parsePdfItems(json['pdf']),
      videos: _parseVideoItems(json['video']),
    );
  }

  static List<Pdf> _parsePdfItems(dynamic pdfData) {
    if (pdfData == null) return [];

    if (pdfData is List) {
      return pdfData.map((v) => Pdf.fromJson(v)).toList();
    } else if (pdfData is Map<String, dynamic>) {
      return pdfData.values.map((v) => Pdf.fromJson(v)).toList();
    }

    return [];
  }

  static List<Video> _parseVideoItems(dynamic videoData) {
    if (videoData == null) return [];

    if (videoData is List) {
      return videoData.map((v) => Video.fromJson(v)).toList();
    } else if (videoData is Map<String, dynamic>) {
      return videoData.values.map((v) => Video.fromJson(v)).toList();
    }

    return [];
  }
}

class Pdf {
  final int id;
  final String title;
  final String type;
  final String? description;
  final String filePath;

  Pdf({
    required this.id,
    required this.title,
    required this.type,
    this.description,
    required this.filePath,
  });

  factory Pdf.fromJson(Map<String, dynamic> json) {
    return Pdf(
      id: json['id'],
      title: json['title'],
      type: json['type'],
      description: json['description'],
      filePath: json['file_path'],
    );
  }
}

class Video {
  final int id;
  final String title;
  final String type;
  final String? description;
  final String filePath;

  Video({
    required this.id,
    required this.title,
    required this.type,
    this.description,
    required this.filePath,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'],
      title: json['title'],
      type: json['type'],
      description: json['description'],
      filePath: json['file_path'],
    );
  }
}

class Module {
  final int id;
  final String title;
  final String slug;
  final String content;
  final int order;
  final List<Lesson> lessons;

  Module({
    required this.id,
    required this.title,
    required this.slug,
    required this.content,
    required this.order,
    required this.lessons,
  });

  factory Module.fromJson(Map<String, dynamic> json) {
    return Module(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      content: json['content'],
      order: json['order'],
      lessons: (json['lessons'] as List)
          .map((l) => Lesson.fromJson(l))
          .toList(),
    );
  }
}

class Lesson {
  final int id;
  final String title;
  final String slug;
  final String content;
  final int order;

  Lesson({
    required this.id,
    required this.title,
    required this.slug,
    required this.content,
    required this.order,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      content: json['content'],
      order: json['order'],
    );
  }
}

class MockExam {
  final int id;
  final String title;
  final String slug;
  final int duration;
  final int totalMarks;

  MockExam({
    required this.id,
    required this.title,
    required this.slug,
    required this.duration,
    required this.totalMarks,
  });

  factory MockExam.fromJson(Map<String, dynamic> json) {
    return MockExam(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      duration: json['duration'],
      totalMarks: json['total_marks'],
    );
  }
}
