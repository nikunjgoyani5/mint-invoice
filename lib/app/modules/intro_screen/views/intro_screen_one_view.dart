import '../../../../exports.dart';
import '../controllers/intro_screen_controller.dart';

class IntroScreenOneView extends StatefulWidget {
  const IntroScreenOneView({super.key});

  @override
  State<IntroScreenOneView> createState() => _IntroScreenOneViewState();
}

class _IntroScreenOneViewState extends State<IntroScreenOneView> {
  @override
  Widget build(BuildContext context) {
    bool isSmallDevice = Get.size.height < 650;
    return GetBuilder<IntroScreenController>(builder: (controller) {
      return Column(
        children: [
          SizedBox(
            height: 400.h,
            width: Get.width,
            child: Lottie.asset(Assets.animation.introScreenOne.path,
                fit: BoxFit.fill),
          ),
          // Gap(50.h),
          const Spacer(),
          Text(
            'Manage Invoice with Flexibility',
            style: TextStyles.bold(26.sp),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 50.w),
          Gap(20.h),
          // const Spacer(),
          Text(
            'Keep track of every Transaction, including the cost of products purchased or services rendered to the buyer.',
            style: TextStyles.medium(16.sp, fontColor: AppColors.grey929da9),
            textAlign: TextAlign.center,
          ).paddingSymmetric(
            horizontal: 20.w,
          ),
          const Spacer(),
          // isSmallDevice ? Gap(10.h) : const Spacer(),
        ],
      );
    });
  }
}
