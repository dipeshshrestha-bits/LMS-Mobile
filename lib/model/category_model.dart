import 'dart:ui';
// homescreen -> In demand courses
class CategoryModel {
  final int id;
  final String title;
  final Color color;
  final String subtitle;
  final String? imageUrl;

  CategoryModel({
    required this.id,
    required this.title,
    required this.color,
    required this.subtitle,
    this.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      title: json['title'],
      color: Color(json['color'] ?? 0xFF000000),
      subtitle: json['subtitle'],
      imageUrl: json['imageUrl'],
    );
  }
}