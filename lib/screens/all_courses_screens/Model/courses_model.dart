class Course {
  final int id;
  final String title;
  final String subtitle;
  final String instructor;
  final String payment;
  final String image;
  final double? rating;
  final int? studentsCount;
  final bool isFree;
  final bool isPopular;
  final DateTime createdAt;
  final List<String> tags;
  final String? description;
  final int? duration; // in hours
  final String? level; // Beginner, Intermediate, Advanced

  Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.instructor,
    required this.payment,
    required this.image,
    this.rating,
    this.studentsCount,
    required this.isFree,
    this.isPopular = false,
    required this.createdAt,
    this.tags = const [],
    this.description,
    this.duration,
    this.level,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      instructor: json['instructor'],
      payment: json['payment'],
      image: json['image'],
      rating: json['rating']?.toDouble(),
      studentsCount: json['studentsCount'],
      isFree: json['isFree'] ?? false,
      isPopular: json['isPopular'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      tags: List<String>.from(json['tags'] ?? []),
      description: json['description'],
      duration: json['duration'],
      level: json['level'],
    );
  }
}