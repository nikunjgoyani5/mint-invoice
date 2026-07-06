import '../../../exports.dart';

Widget commonSwitchTileView(
    String displayText, bool switchValue, void Function(bool)? onChanged,
    {Color? textColor}) {
  return Container(
    height: 55.h,
    padding: EdgeInsets.symmetric(horizontal: 10.sp),
    width: Get.width,
    decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          width: 1,
          color: const Color(0xffD8DDE3),
        ),
        borderRadius: BorderRadius.circular(10.r)),
    child: Row(
      children: [
        Expanded(
          child: Text(
            displayText,
            style: TextStyles.semiBold(16.sp, fontColor: textColor),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Gap(20),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.sp),
          child: Transform.scale(
            scale: 0.7,
            child: CustomCupertinoSwitch(
              value: switchValue,
              onChanged: onChanged,
              activeColor: AppColors().dynamicThemeColor,
            ),
          ),
        )
      ],
    ),
  );
}
