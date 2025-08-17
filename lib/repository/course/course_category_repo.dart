import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/core/constant/app_urls.dart';

class CourseCategoryRepo {
  final NetworkApiService _networkApiService = NetworkApiService();

  /// Get all course categories
  Future<ApiResponse<CategoriesData>> getCourseCategories() async {
    try {
      final response = await _networkApiService.getResponse(
        AppUrls.courseCategory,
      );
      
      // If the response is successful, parse the data
      if (response.success && response.data != null) {
        try {
          final categoriesData = CategoriesData.fromJson(response.data);
          return ApiResponse<CategoriesData>.success(categoriesData, response.message ?? "Categories fetched successfully");
        } catch (e) {
          return ApiResponse<CategoriesData>.error("Failed to parse categories data: $e");
        }
      }
      
      return ApiResponse<CategoriesData>.error(response.message ?? "Failed to fetch categories");
    } catch (e) {
      return ApiResponse<CategoriesData>.error("Failed to fetch course categories: $e");
    }
  }


}