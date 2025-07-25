import 'package:flutter/material.dart';
import 'package:lms_mobile/cart/model/cartt_model.dart';

class CourseProvider extends ChangeNotifier{ 
  List<CourseModel> _cart=[]; 
  List<CourseModel> get cart => _cart;  
  
  bool addTocart(CourseModel course){ 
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
  void removeFromcart(CourseModel course){ 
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