import 'package:flutter/material.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/repository/course/course_category_repo.dart';

class CourseCategoryViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Categories> _categories = [];
  List<Categories> get categories => _categories; 

  final CourseCategoryRepo _courseCategoryRepo = CourseCategoryRepo();

  getCourseCategories() async {
    _isLoading = true;
    notifyListeners();

    final response = await _courseCategoryRepo.getCourseCategories();
    if (response.success) {
      _categories = response.data?.data?.categories ?? [];
    }

    _isLoading = false;
    notifyListeners();
  }
}
