import 'package:flutter/material.dart';
import 'package:flutter_zoom_videosdk/flutter_zoom_view.dart'
    as flutter_zoom_view;
import 'package:flutter_zoom_videosdk/native/zoom_videosdk_user.dart';

class VideoTile extends StatelessWidget {
  final ZoomVideoSdkUser user;
  final bool isMuted;
  final bool isVideoOn;

  const VideoTile({
    super.key,
    required this.user,
    required this.isMuted,
    required this.isVideoOn,
  });

  Map<String, dynamic> _creationParams() => {
    'userId': user.userId,
    'sharing': false,
    'preview': false,
    'focused': false,
    'hasMultiCamera': false,
    'isPiPView': false,
    'videoAspect': 'Original',
    'fullScreen': true,
  };

  @override
  Widget build(BuildContext context) {
    return GridTile(
      footer: Container(
        padding: EdgeInsets.all(4),
        color: Colors.black87,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(user.userName ?? 'N/A', style: TextStyle(color: Colors.white)),
            Icon(isMuted ? Icons.mic_off : Icons.mic, color: Colors.white),
          ],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(12),
        ),
        child:
            isVideoOn
                ? flutter_zoom_view.View(
                  key: UniqueKey(),
                  creationParams: _creationParams(),
                )
                : Center(
                  child: Text('User', style: TextStyle(color: Colors.white)),
                ),
      ),
    );
  }
}
