import 'package:lms_mobile/model/course/course.dart';

class CategoriesData {
  int? status;
  Data? data;
  String? message;

  CategoriesData({this.status, this.data, this.message});

  CategoriesData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  List<Categories>? categories;

  Data({this.categories});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(new Categories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.categories != null) {
      data['categories'] = this.categories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Categories {
  String? title;
  String? slug;
  List<SubCategory>? subCategory;

  List<Courses>? courses;

  Categories({this.title, this.slug, this.subCategory});

  Categories.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    slug = (json['slug'] ?? '').trim().toLowerCase(); // normalize

    if (json['sub-category'] != null) {
      subCategory = <SubCategory>[];
      json['sub-category'].forEach((v) {
        subCategory!.add(new SubCategory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['slug'] = this.slug;
    if (this.subCategory != null) {
      data['sub-category'] = this.subCategory!.map((v) => v.toJson()).toList();
    }
    return data;  
  }
}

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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['slug'] = this.slug;
    data['total_course'] = this.totalCourse;
    return data;
  }
}
