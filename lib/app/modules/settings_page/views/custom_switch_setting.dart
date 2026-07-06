import '../../../../exports.dart';

class CustomSwitch extends StatefulWidget {
  final bool value;
  var icon1;
  var icon2;
  final ValueChanged<bool> onChanged;

  CustomSwitch(
      {super.key,
      required this.value,
      required this.onChanged,
      required this.icon1,
      required this.icon2});

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  bool _value = false;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  void _toggleSwitch() {
    setState(() {
      _value = !_value;
    });
    widget.onChanged(_value);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleSwitch,
      child: AnimatedContainer(
        padding: const EdgeInsets.all(2),
        duration: const Duration(milliseconds: 200),
        width: 50.w,
        height: 30.h,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.black, width: 2.5),
          color: _value ? AppColors().dynamicThemeColor : Colors.white,
        ),
        child: Stack(
          children: [
            Positioned(
              left: _value ? 21.w : 0,
              top: 0,
              bottom: 0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 20.w,
                height: 30.h,
                decoration: BoxDecoration(
                  color: AppColors().dynamicThemeColor,
                ),
                child: Center(
                    child: widget.icon1.svg(
                  color: !_value ? Colors.white : Colors.green,
                )),
              ),
            ),
            if (_value)
              Positioned(
                left: _value ? 21.w : 21.w,
                top: 0,
                bottom: 0,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 20.w,
                  height: 30.h,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Center(
                    child: widget.icon2.svg(
                        colorFilter: ColorFilter.mode(
                      AppColors().dynamicThemeColor,
                      BlendMode.srcIn,
                    )),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
