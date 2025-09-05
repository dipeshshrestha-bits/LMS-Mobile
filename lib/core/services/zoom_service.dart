import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:flutter_zoom_videosdk/native/zoom_videosdk.dart';

class ZoomService {
  final ZoomVideoSdk _zoom = ZoomVideoSdk();

  ZoomVideoSdk get sdk => _zoom;

  Future<void> initSdk() async {
    InitConfig initConfig = InitConfig(
      domain: 'zoom.us',
      enableLog: true,
    );
    await _zoom.initSdk(initConfig);
  }

  String generateJwt(String sdkKey, String sdkSecret, String sessionName, int roleType) {
    final now = DateTime.now();
    final jwt = JWT(
      {
        'app_key': sdkKey,
        'version': 1,
        'user_identity': 'FlutterUser_${now.millisecondsSinceEpoch}',
        'iat': (now.millisecondsSinceEpoch / 1000).round(),
        'exp': (now.add(Duration(hours: 1)).millisecondsSinceEpoch / 1000).round(),
        'tpc': sessionName,
        'role_type': roleType, 
      },
    );
    return jwt.sign(SecretKey(sdkSecret));
  }

  Future<void> joinSession({
    required String sessionName,
    required String sessionPassword,
    required String token,
    required String displayName,
  }) async {
    Map<String, bool> audioOptions = {"connect": true, "mute": false};
    Map<String, bool> videoOptions = {"localVideoOn": true};

    JoinSessionConfig joinConfig = JoinSessionConfig(
      sessionName: sessionName,
      sessionPassword: sessionPassword,
      token: token,
      userName: displayName,
      audioOptions: audioOptions,
      videoOptions: videoOptions,
      sessionIdleTimeoutMins: 30,
    );

    await _zoom.joinSession(joinConfig);
  }
}
