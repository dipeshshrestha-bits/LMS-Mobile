import 'package:flutter/material.dart';
import 'package:lms_mobile/view/demand/fullvideo_screen.dart';
import 'package:video_player/video_player.dart';

class MyVideoPlayerScreen extends StatefulWidget {
  const MyVideoPlayerScreen({super.key});

  @override
  State<MyVideoPlayerScreen> createState() => _MyVideoPlayerScreenState();
}

class _MyVideoPlayerScreenState extends State<MyVideoPlayerScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
        Uri.parse(
          "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4"
        ),
      )
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _skipForward() {
    final current = _controller.value.position;
    final duration = _controller.value.duration;
    final newPosition = current + const Duration(seconds: 10);
    _controller.seekTo(newPosition < duration ? newPosition : duration);
  }

  void _skipBackward() {
    final current = _controller.value.position;
    final newPosition = current - const Duration(seconds: 10);
    _controller.seekTo(
      newPosition > Duration.zero ? newPosition : Duration.zero,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Video Player"),
        backgroundColor: Colors.amber,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _controller.value.isInitialized
              ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
              : CircularProgressIndicator(),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.replay_10),
                iconSize: 40,
                onPressed: _skipBackward,
              ),
              const SizedBox(width: 20),
              IconButton(
                icon: Icon(
                  _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                ),
                iconSize: 40,
                onPressed: () {
                  setState(() {
                    _controller.value.isPlaying
                        ? _controller.pause()
                        : _controller.play();
                  });
                },
              ),
              const SizedBox(width: 20),
              IconButton(
                icon: const Icon(Icons.forward_10, color: Colors.white),
                iconSize: 40,
                onPressed: _skipForward,
              ),

              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: IconButton(
                  icon: const Icon(Icons.fullscreen, color: Colors.white),
                  iconSize: 40,
                  onPressed: () async {
                    final wasPlaying = _controller.value.isPlaying;
                    if (wasPlaying) _controller.pause();

                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                                FullScreenVideoPage(controller: _controller),
                      ),
                    );

                    if (wasPlaying) _controller.play();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
