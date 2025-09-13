
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/subscription/start_subscription_model.dart';

class SubscriptionRepository {
  final NetworkApiService _apiService = NetworkApiService();

  /// Start subscription for a given course slug
  Future<ApiResponse<SubscriptionData>> startSubscription(String courseSlug) async {
    const String url = 'https://lms.neptechpal.com.np/api/start-subscribe';

    final Map<String, dynamic> requestBody = {
      'course_slug': courseSlug,
    };

    final rawResponse = await _apiService.postResponse(url, requestBody);

    // If the response is already an error, return early
    if (!rawResponse.success || rawResponse.data == null) {
      return ApiResponse<SubscriptionData>.error(
        rawResponse.message ?? 'Unknown error',
        rawResponse.statusCode,
      );
    }

    try {
      final subscriptionResponse = SubscriptionResponse.fromJson(rawResponse.data);
      final enrichedData = subscriptionResponse.data.copyWith(courseSlug: courseSlug);

      return ApiResponse<SubscriptionData>.success(
        enrichedData,
        rawResponse.message,
        rawResponse.statusCode,
      );
    } catch (e) {
      return ApiResponse<SubscriptionData>.error(
        'Failed to parse subscription response: $e',
        rawResponse.statusCode,
      );
    }
  }
}
