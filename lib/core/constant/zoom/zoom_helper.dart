import 'package:flutter/material.dart';
import 'package:lms_mobile/view_model/zoom/zoom_view_model.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

Future<void> openZoomMeeting(
  BuildContext context, {
  required String sessionName,
  required String displayName,
  required String sessionPassword,
  required int roleType, 
}) async {
  final zoomViewModel = context.read<ZoomViewModel>();

  final jwtToken = zoomViewModel.generateJwtToken(sessionName, roleType);

  context.go(
    '/meeting-screen',
    extra: {
      'sessionName': sessionName,
      'displayName': displayName,
      'sessionPassword': sessionPassword,
      'jwtToken': jwtToken,
    },
  );
}
