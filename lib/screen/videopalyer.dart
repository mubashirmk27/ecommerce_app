import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class EmbeddedVideoPlayer extends StatefulWidget {
  final String videoUrl;
  const EmbeddedVideoPlayer({super.key, required this.videoUrl});

  @override
  State<EmbeddedVideoPlayer> createState() => _EmbeddedVideoPlayerState();
}

class _EmbeddedVideoPlayerState extends State<EmbeddedVideoPlayer> {
  late VideoPlayerController _controller;
  bool _hasError = false;
  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    _loadVideo();
  }

  Future<void> _loadVideo() async {
    if (widget.videoUrl.isEmpty) {
      setState(() => _hasError = true);
      return;
    }

    try {
      _controller = VideoPlayerController.network(widget.videoUrl);
      await _controller.initialize();
      _controller.setLooping(true); // optional
          // _controller.play(); 
      setState(() => _isInitializing = false);
    } catch (e) {
      print(" Video initialization failed: $e");
      setState(() {
        _hasError = true;
        _isInitializing = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.pause(); // ensure paused
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (!_controller.value.isInitialized) return;

    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }

    setState(() {}); // rebuild to update play icon
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Container(
        height: 200,
        margin: const EdgeInsets.symmetric(vertical: 8),
        color: Colors.grey.shade300,
        child: const Center(
          child: Icon(Icons.error, color: Colors.red, size: 50),
        ),
      );
    }

    if (_isInitializing) {
      return Container(
        height: 200,
        margin: const EdgeInsets.symmetric(vertical: 8),
        color: Colors.grey.shade200,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    return GestureDetector(
      onTap: _togglePlay,
      child: AspectRatio(
        aspectRatio: _controller.value.aspectRatio,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              
              child: VideoPlayer(_controller),
            ),
            if (!_controller.value.isPlaying)
              const Icon(Icons.play_circle, color: Colors.white, size: 50),
          ],
        ),
      ),
    );
  }
}
