import '../../../../exports.dart';
import '../controllers/intro_screen_controller.dart';

class IntroScreenTwoView extends StatefulWidget {
  const IntroScreenTwoView({super.key});

  @override
  State<IntroScreenTwoView> createState() => _IntroScreenTwoViewState();
}

class _IntroScreenTwoViewState extends State<IntroScreenTwoView> {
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
              Assets.images.introTwo.path,
              fit: BoxFit.cover,
            ),
          ),
          // Gap(50.h),
          const Spacer(),
          Text(
            'Add tax, payment and discount information',
            style: TextStyles.bold(26.sp),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 50.w),
          Gap(20.h),
          // const Spacer(),
          Text(
            'Easily customize your invoices by adding tax, payment, and discount details. Input applicable taxes and apply discounts to give your clients a clear overview of their transactions.',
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
