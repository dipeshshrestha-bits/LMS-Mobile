import 'dart:developer';
import 'dart:convert';
import 'package:lms_mobile/core/services/shared_preference_services.dart';
import 'package:lms_mobile/data/network/base_api_service.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:http/http.dart' as http;
import 'dart:io';

class NetworkApiService extends BaseApiService {

  final SharedPreferenceServices _sharedPreferenceServices = SharedPreferenceServices();

  Future<Map<String, String>> defaultHeaders() async {
    final token = await _sharedPreferenceServices.getToken();
    log("the token is $token");
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  ApiResponse<dynamic> _handleResponse(http.Response response) {
    try {
      final jsonData = json.decode(response.body);
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResponse.success(jsonData, "Request successful");
      } else if (response.statusCode == 400) {
        final errorMessage = jsonData['message'] ?? 'Bad request';
        return ApiResponse.error(errorMessage);
      } else if (response.statusCode == 401) {
        return ApiResponse.error("Unauthorized access. Please login again.");
      } else if (response.statusCode == 404) {
        return ApiResponse.error("Resource not found.");
      } else if (response.statusCode == 422) {
        final errorMessage = jsonData['message'] ?? 'Validation error';
        return ApiResponse.error(errorMessage);
      } else if (response.statusCode >= 500) {
        return ApiResponse.error("Server error. Please try again later.");
      } else {
        return ApiResponse.error("Request failed with status: ${response.statusCode}");
      }
    } catch (e) {
      return ApiResponse.error("Invalid response format: $e");
    }
  }

  @override
  Future<ApiResponse<dynamic>> getResponse(String url) async {
    try {
      log("Making GET request to: $url");
      
      final response = await http.get(
        Uri.parse(url), 
        headers: await defaultHeaders()
      ).timeout(const Duration(seconds: 60));

      log("Response status code: ${response.statusCode}");
      log("Response body: ${response.body}");

      return _handleResponse(response);
    } catch (e) {
      log("GET request error: $e");
      if (e.toString().contains('TimeoutException')) {
        return ApiResponse.error("Request timeout. Please check your connection.");
      }
      return ApiResponse.error("Network error: ${e.toString()}");
    }
  }

  @override
  Future<ApiResponse<dynamic>> postResponse(String url, dynamic data) async {
    try {
      log("Making POST request to: $url");
      log("Request data: $data");
      
      final response = await http.post(
        Uri.parse(url),
        headers: await defaultHeaders(),
        body: json.encode(data),
      ).timeout(const Duration(seconds: 60));

      log("Response status code: ${response.statusCode}");
      log("Response body: ${response.body}");

      return _handleResponse(response);
    } catch (e) {
      log("POST request error: $e");
      if (e.toString().contains('TimeoutException')) {
        return ApiResponse.error("Request timeout. Please check your connection.");
      }
      return ApiResponse.error("Network error: ${e.toString()}");
    }
  }

  @override
  Future<ApiResponse<dynamic>> patchResponse(String url, dynamic data) async {
    try {
      log("Making PATCH request to: $url");
      log("Request data: $data");
      
      final response = await http.patch(
        Uri.parse(url),
        headers: await defaultHeaders(),
        body: json.encode(data),
      ).timeout(const Duration(seconds: 60));

      log("Response status code: ${response.statusCode}");
      log("Response body: ${response.body}");

      return _handleResponse(response);
    } catch (e) {
      log("PATCH request error: $e");
      if (e.toString().contains('TimeoutException')) {
        return ApiResponse.error("Request timeout. Please check your connection.");
      }
      return ApiResponse.error("Network error: ${e.toString()}");
    }
  }

  @override
  Future<ApiResponse<dynamic>> deleteResponse(String url) async {
    try {
      log("Making DELETE request to: $url");
      
      final response = await http.delete(
        Uri.parse(url),
        headers: await defaultHeaders(),
      ).timeout(const Duration(seconds: 60));

      log("Response status code: ${response.statusCode}");
      log("Response body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 204) {
        return ApiResponse.success({"message": "Resource deleted successfully"}, "Resource deleted successfully");
      }
      return _handleResponse(response);
    } catch (e) {
      log("DELETE request error: $e");
      if (e.toString().contains('TimeoutException')) {
        return ApiResponse.error("Request timeout. Please check your connection.");
      }
      return ApiResponse.error("Network error: ${e.toString()}");
    }
  }

  @override
  Future<http.Response> multiPartPostRequest(String url, Map<String, dynamic> body, File file, String fieldName) async {
    try {
      log("Making multipart POST request to: $url");
      
      var request = http.MultipartRequest('POST', Uri.parse(url));
      
      // Add headers
      final headers = await defaultHeaders();
      request.headers.addAll(headers);
      
      // Add text fields
      body.forEach((key, value) {
        if (value != null) {
          request.fields[key] = value.toString();
        }
      });
      
      // Add file
      request.files.add(await http.MultipartFile.fromPath(fieldName, file.path));
      
      final streamedResponse = await request.send().timeout(const Duration(seconds: 120));
      final response = await http.Response.fromStream(streamedResponse);
      
      log("Multipart response status code: ${response.statusCode}");
      log("Multipart response body: ${response.body}");
      
      return response;
    } catch (e) {
      log("Multipart request error: $e");
      rethrow;
    }
  }

  Future<ApiResponse<dynamic>> handleMultipartResponse(String url, Map<String, dynamic> body, File file, String fieldName) async {
    try {
      final response = await multiPartPostRequest(url, body, file, fieldName);
      return _handleResponse(response);
    } catch (e) {
      log("Multipart response handling error: $e");
      if (e.toString().contains('TimeoutException')) {
        return ApiResponse.error("Request timeout. Please check your connection.");
      }
      return ApiResponse.error("Network error: ${e.toString()}");
    }
  }

  Future<ApiResponse<dynamic>> startSubscription({required String courseSlug}) async {
    final String url = 'https://lms.neptechpal.com.np/api/start-subscribe';  // तपाईँको API endpoint

    final Map<String, dynamic> data = {
      'course_slug': courseSlug,
    };

    // postResponse method प्रयोग गरेर request पठाउने
    return await postResponse(url, data);
  }
}