import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lms_mobile/view_model/zoom/zoom_view_model.dart';

class ZoomMeetingScreen extends StatefulWidget {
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
  State<ZoomMeetingScreen> createState() => _ZoomMeetingScreenState();
}

class _ZoomMeetingScreenState extends State<ZoomMeetingScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _joinSession();
  }

  Future<void> _joinSession() async {
    final zoomVM = Provider.of<ZoomViewModel>(context, listen: false);
    try {
      await zoomVM.joinMeeting(
        sessionName: widget.sessionName,
        sessionPassword: widget.sessionPassword,
        jwtToken: widget.jwtToken,
        displayName: widget.displayName,
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to join meeting: $e')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child:
            isLoading
                ? const CircularProgressIndicator()
                : const Text(
                  'Zoom Session Opened',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
      ),
    );
  }
}
