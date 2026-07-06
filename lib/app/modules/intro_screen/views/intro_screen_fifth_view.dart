import '../../../../exports.dart';
import '../controllers/intro_screen_controller.dart';

class IntroScreenFifthView extends StatefulWidget {
  const IntroScreenFifthView({super.key});

  @override
  State<IntroScreenFifthView> createState() => _IntroScreenFifthViewState();
}

class _IntroScreenFifthViewState extends State<IntroScreenFifthView> {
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
              Assets.images.introFive.path,
              fit: BoxFit.cover,
            ),
          ),
          // Gap(50.h),
          const Spacer(),
          Text(
            'Massive Professional Templates',
            style: TextStyles.bold(26.sp),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 50.sp),
          Gap(20.h),
          // Spacer(),
          Text(
            'Choose from a wide range of professional templates to fit your business need. Customize and use them for invoices, estimates, and more to ensure a polished, professional look every time.',
            style: TextStyles.medium(16.sp, fontColor: AppColors.grey929da9),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 20.sp),
          const Spacer(),
          // isSmallDevice ? Gap(10.h) : const Spacer(),
        ],
      );
    });
  }
}
