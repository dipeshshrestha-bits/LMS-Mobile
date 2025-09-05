import 'package:lms_mobile/core/services/zoom_service.dart';

class ZoomRepository {
  final ZoomService _service = ZoomService();

  ZoomService get service => _service;

  Future<void> joinZoomSession({
    required String sessionName,
    required String sessionPassword,
    required String jwtToken,
    required String displayName,
  }) async {
    await _service.joinSession(
      sessionName: sessionName,
      sessionPassword: sessionPassword,
      token: jwtToken,
      displayName: displayName,
    );
  }
}
