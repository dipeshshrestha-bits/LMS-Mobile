import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:flutter_zoom_videosdk/native/zoom_videosdk.dart';
import 'package:lms_mobile/core/constant/zoom/zoom_constants.dart';

class ZoomService {
  final ZoomVideoSdk _zoom = ZoomVideoSdk();
  bool _isInitialized = false;

  ZoomVideoSdk get sdk => _zoom;

  Future<void> initSdk() async {
    if (_isInitialized) return;
    final initConfig = InitConfig(domain: 'zoom.us', enableLog: true);
    await _zoom.initSdk(initConfig);
    _isInitialized = true;
  }

  String generateJwt(String sessionName, int roleType) {
    final now = DateTime.now();
    final jwt = JWT({
      'app_key': ZOOM_SDK_KEY,
      'version': 1,
      'user_identity': 'FlutterUser_${now.millisecondsSinceEpoch}',
      'iat': (now.millisecondsSinceEpoch / 1000).round(),
      'exp':
          (now.add(Duration(hours: 1)).millisecondsSinceEpoch / 1000).round(),
      'tpc': sessionName,
      'role_type': roleType,
    });
    return jwt.sign(SecretKey(ZOOM_SDK_SECRET));
  }

  Future<void> joinSession({
    required String sessionName,
    required String sessionPassword,
    required String token,
    required String displayName,
  }) async {
    final joinConfig = JoinSessionConfig(
      sessionName: sessionName,
      sessionPassword: sessionPassword,
      token: token,
      userName: displayName,
      audioOptions: {"connect": true, "mute": false},
      videoOptions: {"localVideoOn": true},
      sessionIdleTimeoutMins: 30,
    );

    try {
      await _zoom.joinSession(joinConfig);
    } catch (e) {
      print("Zoom joinSession failed: $e");
      rethrow;
    }
  }
}
