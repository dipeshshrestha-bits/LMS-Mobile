import 'package:flutter_zoom_videosdk/native/zoom_videosdk.dart';

class ZoomService {
  final ZoomVideoSdk _sdk = ZoomVideoSdk(); // native wrapper instance
  bool _isInitialized = false;

  ZoomVideoSdk get sdk {
    if (!_isInitialized) {
      throw StateError('Zoom SDK not initialized. Call initSdk() first.');
    }
    return _sdk;
  }

  Future<void> initSdk({required InitConfig config}) async {
    if (_isInitialized) return;

    try {
      // ensure this is called after Flutter binding is initialized
      await _sdk.initSdk(config);
      _isInitialized = true;
    } catch (e, st) {
      print('ZoomService.initSdk failed: $e\n$st');
      rethrow;
    }
  }

  Future<void> joinSession({
    required String sessionName,
    required String sessionPassword,
    required String token,
    required String displayName,
  }) async {
    if (!_isInitialized) {
      throw StateError('Cannot join session: Zoom SDK not initialized.');
    }

    final joinConfig = JoinSessionConfig(
      sessionName: sessionName,
      sessionPassword: sessionPassword,
      token: token,
      userName: displayName,
    );

    await _sdk.joinSession(joinConfig);
  }
}
