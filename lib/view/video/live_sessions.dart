import 'package:flutter/material.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/data/network/network_api_service.dart';
import 'package:video_player/video_player.dart';
import 'package:lms_mobile/model/video/video_model.dart';
import 'package:lms_mobile/core/constant/app_color.dart';

class LiveSessions extends StatefulWidget {
  const LiveSessions({super.key});

  @override
  _LiveSessionsState createState() => _LiveSessionsState();
}

class _LiveSessionsState extends State<LiveSessions> {
  final String courseUrl = "https://lms.neptechpal.com.np/api/course/nasu-1st";

  List<VideoItem> videos = [];
  VideoPlayerController? _controller;
  bool loading = true;
  String? errorMessage;
  bool isMuted = false;

  @override
  void initState() {
    super.initState();
    fetchVideos();
  }

  Future<void> fetchVideos() async {
    setState(() {
      loading = true;
      errorMessage = null;
    });

    final networkService = NetworkApiService();

    try {
      final response = await networkService.getResponse(courseUrl);

      if (response.status == Status.success) {
        final jsonData = response.data as Map<String, dynamic>;
        final courseJson = jsonData["data"]["course"];
        final videoJson = courseJson["video"] ?? [];

        if (videoJson is List && videoJson.isNotEmpty) {
          videos = videoJson.map((v) => VideoItem.fromJson(v)).toList();
          loading = false;
          setState(() {});
        } else {
          setState(() {
            loading = false;
            errorMessage = "No videos available";
          });
        }
      } else {
        setState(() {
          loading = false;
          errorMessage = response.message ?? "Failed to fetch videos";
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        errorMessage = "Error: $e";
      });
    }
  }

  Future<void> initializeVideo(VideoItem video) async {
    try {
      if (_controller != null) {
        await _controller!.pause();
        await _controller!.dispose();
      }

      _controller = VideoPlayerController.networkUrl(
        Uri.parse(video.filePath!),
      );
      await _controller!.initialize();
      setState(() {});
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load video: $e";
      });
    }
  }

  void togglePlayPause() {
    if (_controller == null) return;

    if (_controller!.value.isPlaying) {
      _controller!.pause();
    } else {
      _controller!.play();
    }
    setState(() {});
  }

  void seekForward() {
    if (_controller == null) return;
    final newPosition =
        _controller!.value.position + const Duration(seconds: 5);
    _controller!.seekTo(newPosition);
  }

  void seekBackward() {
    if (_controller == null) return;
    final newPosition =
        _controller!.value.position - const Duration(seconds: 5);
    _controller!.seekTo(newPosition);
  }

  void toggleMute() {
    if (_controller == null) return;
    if (isMuted) {
      _controller!.setVolume(1.0);
      isMuted = false;
    } else {
      _controller!.setVolume(0.0);
      isMuted = true;
    }
    setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bodyColor,
      appBar: AppBar(
        backgroundColor: AppColor.bodyColor,
        title: const Text(
          "Live Sessions",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child:
            loading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  children: [
                    if (_controller != null && _controller!.value.isInitialized)
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          AspectRatio(
                            aspectRatio: _controller!.value.aspectRatio,
                            child: VideoPlayer(_controller!),
                          ),
                          VideoProgressIndicator(
                            _controller!,
                            allowScrubbing: true,
                            padding: const EdgeInsets.all(8.0),
                          ),
                          Positioned(
                            bottom: 10,
                            left: 10,
                            child: Row(
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.replay_5,
                                    color: Colors.white,
                                    size: 35,
                                  ),
                                  onPressed: seekBackward,
                                ),
                                IconButton(
                                  icon: Icon(
                                    _controller!.value.isPlaying
                                        ? Icons.pause_circle
                                        : Icons.play_circle,
                                    color: Colors.white,
                                    size: 50,
                                  ),
                                  onPressed: togglePlayPause,
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.forward_5,
                                    color: Colors.white,
                                    size: 35,
                                  ),
                                  onPressed: seekForward,
                                ),
                                IconButton(
                                  icon: Icon(
                                    isMuted
                                        ? Icons.volume_off
                                        : Icons.volume_up,
                                    color: Colors.white,
                                    size: 35,
                                  ),
                                  onPressed: toggleMute,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: videos.length,
                        itemBuilder: (context, index) {
                          final video = videos[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            color: Colors.white,
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              leading: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.play_circle_fill,
                                  color: Colors.blue,
                                  size: 40,
                                ), // Video logo/icon
                              ),
                              title: Text(
                                video.title ?? "Untitled",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              onTap: () => initializeVideo(video),
                            ),
                          );
                        },
                      ),
                    ),
                    if (errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          errorMessage!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
      ),
    );
  }
}
