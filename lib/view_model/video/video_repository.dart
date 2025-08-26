import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/video/video_model.dart';

class VideoRepository {
  final NetworkApiService _networkService = NetworkApiService();

  Future<List<VideoItem>> fetchVideos(String courseUrl) async {
    final apiResponse = await _networkService.getResponse(courseUrl);

    if (apiResponse.status == 200) {
      try {
        final courseJson = apiResponse.data["data"]["course"];
        final videoJson = courseJson["video"] ?? [];

        if (videoJson is List) {
          return videoJson.map((v) => VideoItem.fromJson(v)).toList();
        }
      } catch (e) {
        print("Failed to parse videos: $e");
      }
    } else {
      print("Error fetching videos: ${apiResponse.message}");
    }

    return [];
  }
}
