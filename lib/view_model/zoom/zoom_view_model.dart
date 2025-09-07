import 'dart:convert';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_zoom_videosdk/native/zoom_videosdk_event_listener.dart';
import 'package:flutter_zoom_videosdk/native/zoom_videosdk_user.dart';
import 'package:lms_mobile/core/constant/zoom/zoom_constants.dart';
import 'package:lms_mobile/repository/zoom/zoom_repository.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_zoom_videosdk/native/zoom_videosdk.dart';

class ZoomViewModel extends ChangeNotifier {
  final ZoomRepository zoomRepo; // Injected repository
  late ZoomVideoSdk _zoom; // assigned after SDK ready
  final _eventListener = ZoomVideoSdkEventListener();

  // UI state
  List<ZoomVideoSdkUser> users = [];
  ZoomVideoSdkUser? fullScreenUser;
  bool isMuted = true;
  bool isVideoOn = false;
  bool isInSession = false;
  bool isLoading = false;
  bool _isSdkReady = false;
  bool get isSdkReady => _isSdkReady; // getter for UI
  String? errorMessage; // store init/join errors

  ZoomViewModel({required this.zoomRepo});

  /// Called once after SDK initialization
  void onSdkReady() {
    if (_isSdkReady) return;
    _zoom = zoomRepo.service.sdk;
    _setupEventListeners();
    _isSdkReady = true;
    notifyListeners();
  }

  /// JWT generator
  String generateJwtToken(String sessionName, int roleType) {
    final jwt = JWT({
      'sdkKey': ZOOM_SDK_KEY,
      'role': roleType,
      'sessionName': sessionName,
      'iat': DateTime.now().millisecondsSinceEpoch ~/ 1000,
      'exp':
          DateTime.now()
              .add(const Duration(minutes: 60))
              .millisecondsSinceEpoch ~/
          1000,
    });

    return jwt.sign(SecretKey(ZOOM_SDK_SECRET));
  }

  /// Join Zoom meeting
  Future<void> joinMeeting({
    required String sessionName,
    required String sessionPassword,
    required String jwtToken,
    required String displayName,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      // Initialize SDK if not already
      try {
        await zoomRepo.service.initSdk(
          config: InitConfig(domain: "zoom.us", enableLog: true),
        );
        onSdkReady(); // call only after SDK init
      } catch (e) {
        errorMessage = "Zoom SDK initialization failed: $e";
        isLoading = false;
        notifyListeners();
        return; // stop execution if init fails
      }

      // Join meeting
      await zoomRepo.joinZoomSession(
        sessionName: sessionName,
        sessionPassword: sessionPassword,
        jwtToken: jwtToken,
        displayName: displayName,
      );

      isLoading = false;
      notifyListeners();
    } catch (e, st) {
      isLoading = false;
      errorMessage = "Failed to join Zoom session: $e";
      notifyListeners();
      print("Failed to join Zoom session: $e\n$st");
    }
  }

  void _setupEventListeners() {
    final emitter = _eventListener.eventEmitter;

    emitter.addListener(EventType.onSessionJoin, (sessionUser) async {
      final mySelf = ZoomVideoSdkUser.fromJson(
        jsonDecode(sessionUser['sessionUser']),
      );
      final remoteUsers = await _zoom.session.getRemoteUsers() ?? [];
      remoteUsers.insert(0, mySelf);
      users = remoteUsers;
      fullScreenUser = mySelf;
      isInSession = true;
      isMuted = await mySelf.audioStatus?.isMuted() ?? true;
      isVideoOn = await mySelf.videoStatus?.isOn() ?? false;
      isLoading = false;
      notifyListeners();
    });

    emitter.addListener(EventType.onSessionLeave, (_) async {
      users = [];
      fullScreenUser = null;
      isInSession = false;
      notifyListeners();
    });

    emitter.addListener(EventType.onUserAudioStatusChanged, (data) async {
      final userListJson = jsonDecode(data['changedUsers']) as List;
      final userList =
          userListJson.map((json) => ZoomVideoSdkUser.fromJson(json)).toList();
      final mySelf = await _zoom.session.getMySelf();
      for (var user in userList) {
        if (user.userId == mySelf?.userId) {
          isMuted = await mySelf?.audioStatus?.isMuted() ?? true;
          notifyListeners();
        }
      }
    });

    emitter.addListener(EventType.onUserVideoStatusChanged, (data) async {
      final userListJson = jsonDecode(data['changedUsers']) as List;
      final userList =
          userListJson.map((json) => ZoomVideoSdkUser.fromJson(json)).toList();
      final mySelf = await _zoom.session.getMySelf();
      for (var user in userList) {
        if (user.userId == mySelf?.userId) {
          isVideoOn = await mySelf?.videoStatus?.isOn() ?? false;
          notifyListeners();
        }
      }
    });

    emitter.addListener(EventType.onUserJoin, (data) async {
      final userListJson = jsonDecode(data['remoteUsers']) as List;
      final remoteUserList =
          userListJson.map((json) => ZoomVideoSdkUser.fromJson(json)).toList();
      final mySelf = await _zoom.session.getMySelf();
      remoteUserList.insert(0, mySelf!);
      users = remoteUserList;
      notifyListeners();
    });

    emitter.addListener(EventType.onUserLeave, (data) async {
      final remoteUserListJson = jsonDecode(data['remoteUsers']) as List;
      final remoteUserList =
          remoteUserListJson
              .map((json) => ZoomVideoSdkUser.fromJson(json))
              .toList();
      final leftUserListJson = jsonDecode(data['leftUsers']) as List;
      final leftUserList =
          leftUserListJson
              .map((json) => ZoomVideoSdkUser.fromJson(json))
              .toList();
      final mySelf = await _zoom.session.getMySelf();

      ZoomVideoSdkUser? newFullScreenUser = fullScreenUser;
      for (var user in leftUserList) {
        if (fullScreenUser?.userId == user.userId) {
          newFullScreenUser = mySelf;
        }
      }
      remoteUserList.add(mySelf!);
      users = remoteUserList;
      fullScreenUser = newFullScreenUser;
      notifyListeners();
    });
  }

  Future<void> toggleAudio() async {
    if (!_isSdkReady) return;
    final mySelf = await _zoom.session.getMySelf();
    if (mySelf != null && mySelf.audioStatus != null) {
      if (!(await Permission.microphone.isGranted))
        await Permission.microphone.request();
      final muted = await mySelf.audioStatus!.isMuted();
      if (muted) {
        await _zoom.audioHelper.unMuteAudio(mySelf.userId);
      } else {
        await _zoom.audioHelper.muteAudio(mySelf.userId);
      }
      isMuted = await mySelf.audioStatus!.isMuted();
      notifyListeners();
    }
  }

  Future<void> toggleVideo() async {
    if (!_isSdkReady) return;
    final mySelf = await _zoom.session.getMySelf();
    if (mySelf != null && mySelf.videoStatus != null) {
      if (!(await Permission.camera.isGranted))
        await Permission.camera.request();
      final videoOn = await mySelf.videoStatus!.isOn();
      if (videoOn) {
        await _zoom.videoHelper.stopVideo();
      } else {
        await _zoom.videoHelper.startVideo();
      }
      isVideoOn = await mySelf.videoStatus!.isOn();
      notifyListeners();
    }
  }

  Future<void> leaveSession(bool isEndSession) async {
    if (!_isSdkReady) return;
    await _zoom.leaveSession(isEndSession);
    users = [];
    fullScreenUser = null;
    isInSession = false;
    notifyListeners();
  }

  void selectUser(ZoomVideoSdkUser user) {
    fullScreenUser = user;
    notifyListeners();
  }
}
