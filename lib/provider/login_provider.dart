import 'package:flutter/material.dart';
import 'package:lms_mobile/model/login_response.dart';
import 'package:lms_mobile/repository/auth_repositry.dart';

class LoginProvider extends ChangeNotifier{ 
  final AuthRepositry _authRepositry= AuthRepositry(); 
  bool isLoading=false; 
  String? errorMessage; 
  LoginResponse? loginResponse; 

  Future<void> login(String email,String password) async 
{ 
  isLoading=true; 
  errorMessage=null; 
  notifyListeners(); 
 try{ 
  loginResponse=await _authRepositry.login(email, password); 
 }catch(e){ 
  errorMessage=e.toString();
 }finally{ 
  isLoading=false; 
  notifyListeners();
 }
}

}