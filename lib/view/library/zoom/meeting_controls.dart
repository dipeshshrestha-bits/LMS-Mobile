import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lms_mobile/view_model/zoom/zoom_view_model.dart';

class MeetingControlsWidget extends StatelessWidget {
  const MeetingControlsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ZoomViewModel>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          icon: Icon(vm.isVideoOn ? Icons.videocam : Icons.videocam_off),
          color: Colors.white,
          onPressed: vm.isSdkReady ? vm.toggleVideo : null,
        ),
        IconButton(
          icon: Icon(vm.isMuted ? Icons.mic_off : Icons.mic),
          color: Colors.white,
          onPressed: vm.isSdkReady ? vm.toggleAudio : null,
        ),
        IconButton(
          icon: Icon(Icons.call_end),
          color: Colors.red,
          onPressed: vm.isSdkReady ? () => vm.leaveSession(true) : null,
        ),
      ],
    );
  }
}
