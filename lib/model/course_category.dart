// models.dart
import 'package:flutter/material.dart';

enum CategoryType {
  technology,
  science,
  art,
  business,
  languages,
  courses,
}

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
}

class CategoryConfig {
  final String name;
  final String countLabel;
  final IconData defaultIcon;
  final Color primaryColor;
  final String emptyStateMessage;
  final String loadingMessage;

  CategoryConfig({
    required this.name,
    required this.countLabel,
    required this.defaultIcon,
    required this.primaryColor,
    required this.emptyStateMessage,
    required this.loadingMessage,
  });
}