import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:nova_flix/core/api/api_constant.dart';
import 'package:video_player/video_player.dart';

class VideoAppSafe extends StatefulWidget {
  final String type;
  final String typevideo;
  final String stermid;
  const VideoAppSafe({
    super.key,
    required this.type,
    required this.typevideo,
    required this.stermid,
  });

  @override
  _VideoAppSafeState createState() => _VideoAppSafeState();
}

class _VideoAppSafeState extends State<VideoAppSafe> {
  late VideoPlayerController _controller;
  ChewieController? _chewieController;
  bool _isError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
        "${ApiConstant.baseUrl}/${widget.type}/${ApiConstant.userName}/${ApiConstant.passWord}/${widget.stermid}.${widget.typevideo}",
      ),
    );

    try {
      await _controller.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _controller,
        autoPlay: true,
        looping: false,
        showControls: true,
        allowFullScreen: true,
        allowPlaybackSpeedChanging: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: const Color.fromARGB(255, 231, 0, 0),
          handleColor: const Color.fromARGB(255, 231, 0, 0),
          bufferedColor: Colors.grey,
        ),
      );
      if (mounted) setState(() {});
    } catch (e) {
      setState(() {
        _isError = true;
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: _isError
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 8),
                  Text(
                    'Failed to load video:\n$_errorMessage',
                    textAlign: TextAlign.center,
                  ),
                ],
              )
            : (_chewieController != null &&
                  _chewieController!.videoPlayerController.value.isInitialized)
            ? AspectRatio(
                aspectRatio:
                    _chewieController!.videoPlayerController.value.aspectRatio,
                child: Chewie(controller: _chewieController!),
              )
            : const CircularProgressIndicator(),
      ),
    );
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _controller.dispose();
    super.dispose();
  }
}
