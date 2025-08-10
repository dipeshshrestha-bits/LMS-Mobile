import 'package:flutter/material.dart';
import 'package:lms_mobile/model/cart_model.dart';

class CourseProvider extends ChangeNotifier{ 
  List<CartModel> _cart=[]; 
  List<CartModel> get cart => _cart;  
  
  bool addTocart(CartModel course){ 
  if(course == null || course.price<0){ 
    return false;
  } 
  if(!_cart.contains(course)){ 
    _cart.add(course); 
    notifyListeners(); 
    return true;
  } 
  return false;
  } 
  void removeFromcart(CartModel course){ 
    if(_cart.remove(course)){ 
      notifyListeners();
    }
  }
  void clearcart(){ 
    _cart.clear(); 
    notifyListeners();
  } 
  double get totalPrice => 
  _cart.fold(0.0, (sum,item)=>sum+(item.price??0.0));
}