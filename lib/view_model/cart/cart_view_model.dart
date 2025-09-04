import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/model/course/course_category_data.dart'; 


class CartViewModel extends ChangeNotifier {
  final List<CourseItem> _cartCourses = [];

  List<CourseItem> get cartCourses => _cartCourses;

  CartViewModel() {
    _loadCartFromPrefs();
  }

  // Load cart from SharedPreferences
  Future<void> _loadCartFromPrefs() async {
    List<String> savedCartJson = await SharedPreferenceServices.getCart();
    _cartCourses.clear();
    _cartCourses.addAll(
      savedCartJson.map((courseJson) => CourseItem.fromJson(jsonDecode(courseJson))),
    );
    notifyListeners();
  }

  // Save cart to SharedPreferences
  Future<void> _saveCartToPrefs() async {
    List<String> cartJsonList =
        _cartCourses.map((course) => jsonEncode(course.toJson())).toList();
    await SharedPreferenceServices.saveCart(cartJsonList);
  }

  void toggleCourse(CourseItem course) {
    if (_cartCourses.contains(course)) {
      _cartCourses.remove(course);
    } else {
      _cartCourses.add(course);
    }
    notifyListeners();
    _saveCartToPrefs();
  }

  bool isInCart(CourseItem course) {
    return _cartCourses.contains(course);
  }
}
