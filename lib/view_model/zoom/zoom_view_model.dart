import 'package:flutter/foundation.dart';
import 'package:lms_mobile/repository/zoom/zoom_repository.dart';
import 'package:flutter_zoom_videosdk/native/zoom_videosdk_event_listener.dart';

class ZoomViewModel extends ChangeNotifier {
  final ZoomRepository _zoomRepo = ZoomRepository();
  final _eventListener = ZoomVideoSdkEventListener();

  ZoomViewModel() {
    _setupEventListeners();
  }

  Future<void> joinMeeting({
    required String sessionName,
    required String sessionPassword,
    required String jwtToken,
    required String displayName,
  }) async {
    try {
      await _zoomRepo.service.initSdk();

      await _zoomRepo.joinZoomSession(
        sessionName: sessionName,
        sessionPassword: sessionPassword,
        jwtToken: jwtToken,
        displayName: displayName,
      );

      print("Successfully joined Zoom session: $sessionName");
    } catch (e) {
      print("Failed to join Zoom session: $e");
    }
  }

  void _setupEventListeners() {
    final emitter = _eventListener.eventEmitter;

    emitter.addListener(EventType.onError, (data) {
      print("Zoom SDK error: $data");
    });

    emitter.addListener(EventType.onSessionJoin, (sessionUser) {
      print("Joined session successfully: $sessionUser");
    });

    emitter.addListener(EventType.onSessionLeave, (_) {
      print("Left the session");
    });
  }
}
