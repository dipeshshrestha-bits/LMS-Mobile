import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lms_mobile/view_model/zoom/zoom_view_model.dart';

class ZoomMeetingScreen extends StatelessWidget {
  final String sessionName;
  final String sessionPassword;
  final String jwtToken; 
  final String displayName;

  const ZoomMeetingScreen({
    super.key,
    required this.sessionName,
    required this.sessionPassword,
    required this.jwtToken,
    required this.displayName,
  });

  @override
  Widget build(BuildContext context) {
    final zoomVM = Provider.of<ZoomViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Zoom Meeting')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await zoomVM.joinMeeting(
              sessionName: sessionName,
              sessionPassword: sessionPassword,
              jwtToken: jwtToken,
              displayName: displayName,
            );
          },
          child: Text('Join Meeting'),
        ),
      ),
    );
  }
}
