import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class WatchTrailerButton extends StatefulWidget {
  final String youtubeUrl;

  const WatchTrailerButton({super.key, required this.youtubeUrl});

  @override
  State<WatchTrailerButton> createState() => _WatchTrailerButtonState();
}

class _WatchTrailerButtonState extends State<WatchTrailerButton> {
  late YoutubePlayerController _controller;
  bool isVisible = true;
  @override
  void initState() {
    _controller = YoutubePlayerController(initialVideoId: widget.youtubeUrl);
    const YoutubePlayerFlags(autoPlay: true, mute: false);

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (final didPop, final result) async {
        if (!didPop) {
          _controller.pause();

          if (mounted) {
            setState(() {
              isVisible = false;
            });
          }
          await Future.delayed(const Duration(microseconds: 300));

          if (mounted) {
            Navigator.pop(context);
          }
        }
      },

      child: isVisible
          ? Container(
              decoration: const BoxDecoration(color: Colors.black),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back_ios_new),
                      ),
                    ],
                  ),
                  Center(
                    child: YoutubePlayerBuilder(
                      player: YoutubePlayer(
                        controller: _controller,
                        showVideoProgressIndicator: true,
                        progressIndicatorColor: Colors.amber,
                        progressColors: const ProgressBarColors(
                          playedColor: Color.fromARGB(255, 231, 0, 0),
                          handleColor: Color.fromARGB(255, 231, 0, 0),
                        ),
                        onReady: () {},
                      ),
                      builder: (final context, final player) {
                        return Column(children: [player]);
                      },
                    ),
                  ),
                ],
              ),
            )
          : const SizedBox(),
    );
  }
}
