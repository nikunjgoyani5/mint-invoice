import '../../../exports.dart';

class TutorialVideoWidget extends StatelessWidget {
  final String text;
  final Color? bgColor;
  final Color? fontColor1;
  final Color? fontColor2;
  final Function() onTap;
  const TutorialVideoWidget(
      {super.key,
      required this.onTap,
      required this.text,
      this.bgColor,
      this.fontColor1,
      this.fontColor2});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 70.h,
        width: Get.width,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        color: bgColor ?? AppColors().dynamicThemeColor.withOpacity(0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: TextStyles.semiBold(16.sp,
                  fontColor: fontColor1 ?? AppColors().dynamicThemeColor),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Watch Video',
                    style: TextStyles.medium(16.sp,
                        fontColor: fontColor2 ?? AppColors.grey929da9),
                  ),
                  Gap(5.w),
                  CircleAvatar(
                    radius: 7,
                    backgroundColor: AppColors().dynamicThemeColor,
                    child: const Icon(
                      Icons.play_arrow,
                      color: AppColors.white,
                      size: 12,
                    ),
                  ),
                ])
          ],
        ),
      ),
    );
  }
}
