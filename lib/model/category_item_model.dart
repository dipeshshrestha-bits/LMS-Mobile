// models/category_item.dart
class CategoryItem {
  final String id;
  final String title;
  final String description;
  final double rating;
  final int count;
  final bool isNew;
  final String? imageUrl;
  final String instructor;
  final String duration;
  final String level;

  CategoryItem({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
    required this.count,
    required this.isNew,
    this.imageUrl,
    required this.instructor,
    required this.duration,
    required this.level,
  });

  // Factory constructor for JSON parsing
  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    return CategoryItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      count: json['count'] ?? 0,
      isNew: json['isNew'] ?? false,
      imageUrl: json['imageUrl'],
      instructor: json['instructor'] ?? '',
      duration: json['duration'] ?? '',
      level: json['level'] ?? '',
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'rating': rating,
      'count': count,
      'isNew': isNew,
      'imageUrl': imageUrl,
      'instructor': instructor,
      'duration': duration,
      'level': level,
    };
  }

  // CopyWith method for immutability
  CategoryItem copyWith({
    String? id,
    String? title,
    String? description,
    double? rating,
    int? count,
    bool? isNew,
    String? imageUrl,
    String? instructor,
    String? duration,
    String? level,
  }) {
    return CategoryItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      rating: rating ?? this.rating,
      count: count ?? this.count,
      isNew: isNew ?? this.isNew,
      imageUrl: imageUrl ?? this.imageUrl,
      instructor: instructor ?? this.instructor,
      duration: duration ?? this.duration,
      level: level ?? this.level,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CategoryItem && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
