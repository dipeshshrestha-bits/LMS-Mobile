class CourseCategory {
  final int id; // Or String if your API returns string IDs
  final String title;
  final String? subtitle;
  final String? imageUrl;

  CourseCategory({
    required this.id,
    required this.title,
    this.subtitle,
    this.imageUrl,
  });

  factory CourseCategory.fromJson(Map<String, dynamic> json) {
    return CourseCategory(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      imageUrl: json['image_url'],
    );
  }
}
