import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/course/course_category_data.dart';
import 'package:lms_mobile/core/constant/app_urls.dart';

class CourseCategoryRepo {
  final NetworkApiService _networkApiService = NetworkApiService();

  Future<ApiResponse<CategoriesData>> getCourseCategories() async {
    try {
      final response = await _networkApiService.getResponse(AppUrls.courseCategory);//fetching the data

      print("Raw API response: ${response.data}");

      if (response.success && response.data != null) {     ///checking the response
        try {
          final categoriesData = CategoriesData.fromJson(response.data);
          print("Parsed categories count: ${categoriesData.data?.categories?.length}");
          return ApiResponse<CategoriesData>.success(
            categoriesData,
            response.message ?? "Categories fetched successfully",
          );
        } catch (e) {
          print("Parsing error: $e");         
          return ApiResponse<CategoriesData>.error("Failed to parse categories data: $e");
        }
      }

      return ApiResponse<CategoriesData>.error(response.message ?? "Failed to fetch categories");
    } catch (e) {
      print("Repository error: $e");
      return ApiResponse<CategoriesData>.error("Failed to fetch course categories: $e");
    }
  }
}
