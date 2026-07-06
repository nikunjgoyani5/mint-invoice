import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../../exports.dart';

class YoutubeGuidDialog extends StatefulWidget {
  final String videoId;
  final double? videoHeight;

  const YoutubeGuidDialog({super.key, this.videoHeight, required this.videoId});

  @override
  State<YoutubeGuidDialog> createState() => _YoutubeGuidDialogState();
}

class _YoutubeGuidDialogState extends State<YoutubeGuidDialog> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        hideControls: true,
        hideThumbnail: true,
        enableCaption: false,
        controlsVisibleAtStart: false,
        disableDragSeek: true,
        loop: true,
        // forceHD: true,
        showLiveFullscreenButton: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InkWell(
          onTap: () {
            if (_controller.value.isPlaying) {
              _controller.pause();
            } else {
              _controller.play();
            }
          },
          child: _controller.value.isPlaying
              ? null
              : const Icon(Icons.play_circle_fill_sharp),
        ),
        Stack(
          children: [
            SizedBox(
              height: widget.videoHeight ?? 730.h,
              width: 350.w,
              child: YoutubePlayer(

                aspectRatio: 16 / 9,
                actionsPadding: EdgeInsets.zero,
                onEnded: (metaData) {
                  _controller.play();
                },
                controller: _controller,
              ),
            ),
            Positioned(
              right: 0,
              child: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Assets.icons.closeWhite.svg(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
