import '../../../exports.dart';

Widget commonExpantionTileWidget({
  required String tileTitle,
  bool? initiallyOpenTile,
  required List<Widget> widget,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(10.sp),
    child: ExpansionTile(
      collapsedBackgroundColor: AppColors.f9f9f9,
      dense: false,
      maintainState: false,
      clipBehavior: Clip.antiAlias,
      visualDensity: VisualDensity.standard,
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      initiallyExpanded: initiallyOpenTile ?? false,
      trailing: Assets.icons.backArrow.svg(),
      title: Text(
        tileTitle,
        style: TextStyles.medium(17.sp, fontColor: AppColors.grey929da9),
      ),
      children: widget,
    ),
  );
}

class CommonDropDownWidget extends StatefulWidget {
  String displayText;
  Color? displayTextColor;
  bool isOpenDropDown;
  Widget? widget;
  CommonDropDownWidget(
      {super.key,
      required this.isOpenDropDown,
      this.widget,
      this.displayTextColor,
      required this.displayText});

  @override
  State<CommonDropDownWidget> createState() => _CommonDropDownWidgetState();
}

class _CommonDropDownWidgetState extends State<CommonDropDownWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(10.r),
          onTap: (widget.widget == null)
              ? null
              : () {
                  setState(() {
                    widget.isOpenDropDown = !widget.isOpenDropDown;
                  });
                },
          child: Container(
            height: 55.h,
            padding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 5.h),
            decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(width: 1, color: const Color(0xffD8DDE3)),
                borderRadius: BorderRadius.circular(10.r)),
            // height: 60.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.displayText,
                  style: TextStyles.medium(17.sp,
                      fontColor:
                          widget.displayTextColor ?? AppColors.grey929da9),
                ),
                widget.isOpenDropDown != false
                    ? const Icon(Icons.keyboard_arrow_up)
                    : const Icon(Icons.keyboard_arrow_down)
              ],
            ),
          ),
        ),
        if (widget.isOpenDropDown == true && widget.widget != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: widget.widget,
          )
      ],
    );
  }
}

class CommonDropDownWithValueWidget extends StatefulWidget {
  String displayText;
  bool isOpenDropDown;
  Widget? widget;
  String? value;
  CommonDropDownWithValueWidget({
    super.key,
    required this.isOpenDropDown,
    this.widget,
    required this.displayText,
    this.value,
  });

  @override
  State<CommonDropDownWithValueWidget> createState() =>
      _CommonDropDownWithValueWidgetState();
}

class _CommonDropDownWithValueWidgetState
    extends State<CommonDropDownWithValueWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (widget.widget == null)
              ? null
              : () {
                  setState(() {
                    widget.isOpenDropDown = !widget.isOpenDropDown;
                  });
                },
          child: Container(
            padding: EdgeInsets.all(20.sp),
            decoration: BoxDecoration(
                color: AppColors.f9f9f9,
                borderRadius: BorderRadius.circular(10.r)),
            height: 60.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.displayText,
                  style:
                      TextStyles.medium(17.sp, fontColor: AppColors.grey929da9),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.value!.isEmpty ? '' : widget.value!,
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors.blueShade2nd,
                      ),
                    ),
                    widget.isOpenDropDown != false
                        ? const Icon(Icons.keyboard_arrow_up)
                        : const Icon(Icons.keyboard_arrow_down)
                  ],
                ),
              ],
            ),
          ),
        ),
        if (widget.isOpenDropDown == true && widget.widget != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: widget.widget,
          )
      ],
    );
  }
}
