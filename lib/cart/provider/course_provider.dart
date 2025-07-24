import 'package:flutter/material.dart';
import 'package:lms_mobile/cart/model/cartt_model.dart';


class CourseProvider extends ChangeNotifier {
  List<CourseModel> _cart = [];

  List<CourseModel> get cart => _cart;

  void addToCart(CourseModel course) {
    if (!_cart.contains(course)) {
      _cart.add(course);
      notifyListeners();
    }
  }

  void removeFromCart(CourseModel course) {
    _cart.remove(course);
    notifyListeners();
  }

  double get totalPrice =>
      _cart.fold(0.0, (sum, item) => sum + item.price);
}
