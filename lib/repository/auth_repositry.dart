import 'package:lms_mobile/cart/service/auth_services.dart';
import 'package:lms_mobile/model/login_response.dart';

class AuthRepositry { 
  final AuthServices _authServices=AuthServices(); 
  Future<LoginResponse> login(String email,String password){ 
    return _authServices.Login(email, password);
  }
}