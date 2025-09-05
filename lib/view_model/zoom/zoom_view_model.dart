import 'package:flutter/foundation.dart';
import 'package:lms_mobile/repository/zoom/zoom_repository.dart';

class ZoomViewModel extends ChangeNotifier {
  final ZoomRepository _zoomRepo = ZoomRepository();

  Future<void> joinMeeting({
    required String sessionName,
    required String sessionPassword,
    required String jwtToken,
    required String displayName,
  }) async {
    await _zoomRepo.joinZoomSession(
      sessionName: sessionName,
      sessionPassword: sessionPassword,
      jwtToken: jwtToken,
      displayName: displayName,
    );
  }
}
