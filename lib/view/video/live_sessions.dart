import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:http/http.dart' as http;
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

  @override
  void initState() {
    super.initState();
    fetchVideos();
  }

  Future<void> fetchVideos() async {
    try {
      final response = await http.get(Uri.parse(courseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final courseJson = jsonData["data"]["course"];
        final videoJson = courseJson["video"] ?? [];

        if (videoJson is List && videoJson.isNotEmpty) {
          final fetchedVideos =
              videoJson.map((v) => VideoItem.fromJson(v)).toList();

          setState(() {
            videos = fetchedVideos;
            loading = false;
          });

          // Initialize first video
          _controller = VideoPlayerController.networkUrl(
              Uri.parse(fetchedVideos[0].filePath!))
            ..initialize().then((_) {
              setState(() {});
              _controller!.play();
            });
        } else {
          setState(() {
            loading = false;
            errorMessage = "No videos available";
          });
        }
      } else {
        setState(() {
          loading = false;
          errorMessage = "Failed to fetch videos";
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        errorMessage = "Error: $e";
      });
    }
  }

  void playVideo(VideoItem video) {
    _controller?.dispose();
    _controller = VideoPlayerController.networkUrl(Uri.parse(video.filePath!))
      ..initialize().then((_) {
        setState(() {});
        _controller!.play();
      });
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
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  if (_controller != null && _controller!.value.isInitialized)
                    AspectRatio(
                      aspectRatio: _controller!.value.aspectRatio,
                      child: VideoPlayer(_controller!),
                    ),
                  if (_controller != null)
                    VideoProgressIndicator(
                      _controller!,
                      allowScrubbing: true,
                    ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: videos.length,
                      itemBuilder: (context, index) {
                        final video = videos[index];
                        return ListTile(
                          title: Text(video.title ?? "Untitled"),
                          onTap: () => playVideo(video),
                        );
                      },
                    ),
                  ),
                  if (errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(errorMessage!),
                    ),
                ],
              ),
      ),
    );
  }
}
