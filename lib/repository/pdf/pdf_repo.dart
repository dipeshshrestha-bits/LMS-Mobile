// This is the test repo and it doesn't reflect the real implemetation of the fetching pdf

import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:lms_mobile/model/pdf/pdf_model.dart';

class PdfRepository {
  final NetworkApiService _networkApiService = NetworkApiService();

  Future<List<PdfItem>> fetchPdf(String courseUrl) async {
    final apiResponse = await _networkApiService.getResponse(courseUrl);

    if (apiResponse.status == Status.success) {
      try {
        final courseJson = apiResponse.data["data"]["course"];
        final pdfJson = courseJson["pdf"] ?? [];

        if (pdfJson is List && pdfJson.isNotEmpty) {
          return pdfJson.map((p) => PdfItem.fromJson(p)).toList();
        }
      } catch (e) {
        print("Failed to parse pdf: $e");
      }
    } else {
      print("Error fetching pdf: ${apiResponse.message}");
    }

    return [];
  }
}
