import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class EmbeddedVideoPlayer extends StatefulWidget {
  final String videoUrl;
  const EmbeddedVideoPlayer({super.key, required this.videoUrl});

  @override
  State<EmbeddedVideoPlayer> createState() => _EmbeddedVideoPlayerState();
}

class _EmbeddedVideoPlayerState extends State<EmbeddedVideoPlayer> {
  VideoPlayerController? _controller;
  bool _isPlaying = false;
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
    final controller = VideoPlayerController.network(widget.videoUrl);
    await controller.initialize(); // await ensures this runs off main frame
    setState(() {
      _controller = controller;
      _isInitializing = false;
    });
  } catch (e) {
    print("❌ Video initialization failed: $e");
    setState(() {
      _hasError = true;
      _isInitializing = false;
    });
  }
}


  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (_controller == null || !_controller!.value.isInitialized) return;

    setState(() {
      _isPlaying = !_isPlaying;
      _isPlaying ? _controller!.play() : _controller!.pause();
    });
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

    if (_isInitializing || _controller == null || !_controller!.value.isInitialized) {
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
        aspectRatio: _controller!.value.aspectRatio,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
            
              child: VideoPlayer(_controller!),
            ),
            if (!_isPlaying)
              const Icon(Icons.play_circle, color: Colors.white, size: 50),
          ],
        ),
      ),
    );
  }
}
