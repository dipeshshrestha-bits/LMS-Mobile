import 'package:lms_mobile/core/services/zoom_service.dart';

class ZoomRepository {
  final ZoomService service;

  ZoomRepository({required this.service});

  Future<void> joinZoomSession({
    required String sessionName,
    required String sessionPassword,
    required String jwtToken,
    required String displayName,
  }) async {
    await service.joinSession(
      sessionName: sessionName,
      sessionPassword: sessionPassword,
      token: jwtToken,
      displayName: displayName,
    );
  }
}
