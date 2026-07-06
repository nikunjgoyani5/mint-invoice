import '../../../../exports.dart';
import '../../../utils/firebase_events.dart';
import '../controllers/intro_screen_controller.dart';

class IntroScreenView extends GetView<IntroScreenController> {
  const IntroScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IntroScreenController>(
        initState: (state) {
          FirebaseEvents.setFirebaseEvent('onboard_screen', {});
        },
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Row(
                children: [
                  Assets.icons.logo.svg(height: 50.h, width: 50.w),
                  Gap(5.w),
                  Text(
                    'Mint Invoices',
                    style: TextStyles.bold(25.sp),
                  )
                ],
              ),
              actions: [
                (controller.activePage != controller.pages.length - 1)
                    ? GestureDetector(
                        onTap: controller.onSkipPage,
                        child: Container(
                          margin: EdgeInsets.only(right: 20.w),
                          height: 30.h,
                          width: 60.w,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50.r),
                              color: AppColors()
                                  .dynamicThemeColor
                                  .withOpacity(.15)),
                          child: Center(
                            child: Text(
                              'Skip',
                              style: TextStyles.bold(14.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
            body: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    itemCount: controller.pages.length,
                    // physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: (int page) {
                      controller.activePage = page;
                      controller.update();
                    },
                    itemBuilder: (BuildContext context, int index) {
                      return controller.pages[index];
                    },
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 40.w, vertical: 30.h),
                  child: CommonButton(
                    height: 70.h,
                    onPressed:
                        (controller.activePage != controller.pages.length - 1)
                            ? controller.onNextPage
                            : controller.onPressedFinalContinue,
                    widget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'CONTINUE',
                          style: TextStyles.semiBold(
                            26.sp,
                            fontColor: AppColors.white,
                          ),
                        ),
                        Gap(10.w),
                        Assets.icons.nextArrow.svg(),
                      ],
                    ),
                  ),
                ),
                Gap(42.h),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: controller.buildIndicator()),
                Gap(50.h),
              ],
            ),
          );
        });
  }
}
