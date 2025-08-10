// homescreen -> all categories -> techology/science etc...

class Course {
  final int id;
  final String title;
  final String subtitle;
  final String payment;
  final String image;
  final String? instructor;
  final double? rating;
  final int? studentsCount;
  final bool isFree;

  Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.payment,
    required this.image,
    this.instructor,
    this.rating,
    this.studentsCount,
    required this.isFree,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      payment: json['payment'],
      image: json['image'],
      instructor: json['instructor'],
      rating: json['rating']?.toDouble(),
      studentsCount: json['studentsCount'],
      isFree: json['isFree'] ?? false,
    );
  }
}