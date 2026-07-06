import '../../../exports.dart';
import 'youtube_guid_dialog.dart';

class HelpVideoDialog extends StatefulWidget {
  final String subTitleText;
  final String videoId;
  final double? videoHeight;

  const HelpVideoDialog(
      {super.key,
      required this.subTitleText,
      required this.videoId,
      this.videoHeight});

  @override
  State<HelpVideoDialog> createState() => _HelpVideoDialogState();
}

class _HelpVideoDialogState extends State<HelpVideoDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      iconPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.zero,
      titlePadding: EdgeInsets.zero,
      buttonPadding: EdgeInsets.zero,
      actionsPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.symmetric(horizontal: 50.w),
      backgroundColor: Colors.transparent,
      content: YoutubeGuidDialog(
        videoId: widget.videoId,
        videoHeight: widget.videoHeight,
      ),
    );
  }
}
