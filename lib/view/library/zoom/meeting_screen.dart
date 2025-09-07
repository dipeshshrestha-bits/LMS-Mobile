import 'package:flutter/material.dart';
import 'package:lms_mobile/core/services/zoom_service.dart';
import 'package:lms_mobile/repository/zoom/zoom_repository.dart';
import 'package:provider/provider.dart';
import 'package:lms_mobile/view_model/zoom/zoom_view_model.dart';
import 'meeting_controls.dart';
import 'video_tile.dart';

class MeetingScreen extends StatelessWidget {
  final String sessionName;
  final String sessionPassword;
  final String jwtToken;
  final String displayName;

  const MeetingScreen({
    super.key,
    required this.sessionName,
    required this.sessionPassword,
    required this.jwtToken,
    required this.displayName,
  });

  @override
  Widget build(BuildContext context) {
    final zoomService = ZoomService();
    final zoomRepository = ZoomRepository(service: zoomService);

    return ChangeNotifierProvider(
      create: (_) => ZoomViewModel(zoomRepo: zoomRepository),
      child: Consumer<ZoomViewModel>(
        builder: (context, vm, _) {
          // Join meeting after first frame safely
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!vm.isInSession && !vm.isLoading) {
              vm.joinMeeting(
                sessionName: sessionName,
                sessionPassword: sessionPassword,
                jwtToken: jwtToken,
                displayName: displayName,
              );
            }
          });

          if (vm.isLoading || !vm.isInSession) {
            return const Center(child: CircularProgressIndicator());
          }

          return Stack(
            children: [
              GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 4 / 5,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: vm.users.length,
                itemBuilder: (_, index) {
                  final user = vm.users[index];
                  return VideoTile(
                    user: user,
                    isMuted: vm.isMuted,
                    isVideoOn: vm.isVideoOn,
                  );
                },
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: const MeetingControlsWidget(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
