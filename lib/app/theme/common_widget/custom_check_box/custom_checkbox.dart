import '../../../../exports.dart';

class CustomCheckbox extends StatefulWidget {
  bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;
  final Color checkColor;
  final double size;
  final BoxShape? shape;

  CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.shape,
    this.activeColor = Colors.blue,
    this.checkColor = Colors.white,
    this.size = 24.0,
  });

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  void _toggleCheckbox() {
    setState(() {
      widget.value = !widget.value;
      widget.onChanged(widget.value);
      widget.value ? _controller.forward() : _controller.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        _toggleCheckbox();
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: 1.0 + 0.2,
            child: child,
          );
        },
        child: Container(
          padding: const EdgeInsets.all(1.5),
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: widget.shape == null ? BoxShape.rectangle : widget.shape!,
            color: widget.value ? widget.activeColor : Colors.white,
            border: Border.all(
              color: widget.value ? widget.activeColor : AppColors.grey929da9,
              width: 2.0,
            ),
            borderRadius:
                widget.shape == null ? BorderRadius.circular(4.0) : null,
          ),
          child: widget.value
              ? Assets.icons.checkTick.svg(color: AppColors.white)
              : null,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
