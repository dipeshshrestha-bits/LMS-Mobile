import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:lms_mobile/data/network/api_response.dart';

abstract class BaseApiService {
  Future<ApiResponse<dynamic>> getResponse(String url);
  Future<ApiResponse<dynamic>> postResponse(String url, dynamic data);
  Future<ApiResponse<dynamic>> patchResponse(String url, dynamic data);
  Future<ApiResponse<dynamic>> deleteResponse(String url);

  // multipart
  Future<http.Response>  multiPartPostRequest(String url, Map<String, dynamic> body, File file, String fieldName);

}