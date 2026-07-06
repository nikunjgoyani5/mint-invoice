import '../../../../exports.dart';
import '../controllers/intro_screen_controller.dart';

class IntroScreenForthView extends StatefulWidget {
  const IntroScreenForthView({super.key});

  @override
  State<IntroScreenForthView> createState() => _IntroScreenForthViewState();
}

class _IntroScreenForthViewState extends State<IntroScreenForthView> {
  @override
  Widget build(BuildContext context) {
    bool isSmallDevice = Get.size.height < 650;
    return GetBuilder<IntroScreenController>(builder: (controller) {
      return Column(
        children: [
          SizedBox(
            height: 400.h,
            width: Get.width,
            child: Image.asset(
              Assets.images.introFour.path,
              fit: BoxFit.cover,
            ),
          ),
          // Gap(50.h),
          const Spacer(),
          Text(
            'Inventory Management software ',
            style: TextStyles.bold(26.sp),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 50.w),
          Gap(20.h),
          // Spacer(),
          Text(
            'Detailed item cards, batches, quick stock reports, and accurate inventory Management',
            style: TextStyles.medium(16.sp, fontColor: AppColors.grey929da9),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 20.w),
          // isSmallDevice ? Gap(10.h) : const Spacer(),
          const Spacer(),
        ],
      );
    });
  }
}
