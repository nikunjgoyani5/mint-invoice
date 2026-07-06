import '../../../exports.dart';

class CommonTextButtonWidget extends StatelessWidget {
  const CommonTextButtonWidget(
      {super.key, this.onPressed, required this.widget, this.color});

  final VoidCallback? onPressed;
  final Widget widget;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: widget,
    );
  }
}
