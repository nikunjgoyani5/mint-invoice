import '../../../../exports.dart';
import '../controllers/intro_screen_controller.dart';

class IntroScreenThirdView extends StatefulWidget {
  const IntroScreenThirdView({super.key});

  @override
  State<IntroScreenThirdView> createState() => _IntroScreenThirdViewState();
}

class _IntroScreenThirdViewState extends State<IntroScreenThirdView> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<IntroScreenController>(builder: (controller) {
      return Column(
        children: [
          SizedBox(
            height: 400.h,
            width: Get.width,
            child: Image.asset(
              Assets.images.introThree.path,
              fit: BoxFit.cover,
            ),
          ),
          // Gap(50.h),
          const Spacer(),
          Text(
            'POS software made simple!',
            style: TextStyles.bold(26.sp),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 50.w),
          Gap(20.h),
          // const Spacer(),
          Text(
            'Simplify sales with our user-friendly POS software, Quickly handle transactions, Monitor sales, and manage inventory easily',
            style: TextStyles.medium(16.sp, fontColor: AppColors.grey929da9),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 20.w),
          const Spacer(),
        ],
      );
    });
  }
}
