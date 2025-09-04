import 'package:lms_mobile/model/course/course_detail.dart';

// Main response wrapper for categories
class CategoriesData {
  int? status;
  Data? data;
  String? message;

  CategoriesData({this.status, this.data, this.message});

  CategoriesData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

// Data container for categories
class Data {
  List<Category>? categories;

  Data({this.categories});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['categories'] != null) {
      categories = <Category>[];
      json['categories'].forEach((v) {
        categories!.add(Category.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

// Category model
class Category {
  String? title;
  String? slug;
  List<SubCategory>? subCategory;
  List<CourseItem>? courses;

  Category({this.title, this.slug, this.subCategory, this.courses});

  Category.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    slug = (json['slug'] ?? '').trim().toLowerCase();

    if (json['sub-category'] != null) {
      subCategory = <SubCategory>[];
      json['sub-category'].forEach((v) {
        subCategory!.add(SubCategory.fromJson(v));
      });
    }

    if (json['courses'] != null) {
      courses = <CourseItem>[];
      json['courses'].forEach((v) {
        courses!.add(CourseItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['slug'] = slug;
    if (subCategory != null) {
      data['sub-category'] = subCategory!.map((v) => v.toJson()).toList();
    }
    if (courses != null) {
      data['courses'] = courses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

// SubCategory model
class SubCategory {
  String? title;
  String? slug;
  int? totalCourse;

  SubCategory({this.title, this.slug, this.totalCourse});

  SubCategory.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    slug = json['slug'];
    totalCourse = json['total_course'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['slug'] = slug;
    data['total_course'] = totalCourse;
    return data;
  }
}

// Course list item (for listing in categories)
class CourseItem {
  int? id;
  String? title;
  String? slug;
  String? thumbnail;
  String? price;
  String? highlightTag;
  String? category;
  String? description;

  CourseItem({
    this.id,
    this.title,
    this.slug,
    this.thumbnail,
    this.price,
    this.highlightTag,
    this.category,
    this.description,
  });

  CourseItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    slug = json['slug'];
    thumbnail = json['thumbnail'];
    price = json['price'];
    highlightTag = json['highlight_tag'];
    category = (json['category'] ?? '').trim().toLowerCase();
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['slug'] = slug;
    data['thumbnail'] = thumbnail;
    data['price'] = price;
    data['highlight_tag'] = highlightTag;
    data['category'] = category;
    data['description'] = description;
    return data;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CourseItem &&
          runtimeType == other.runtimeType &&
          slug == other.slug;

  @override
  int get hashCode => slug.hashCode;
}
