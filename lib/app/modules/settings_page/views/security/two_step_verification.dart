part of '../settings_page_view.dart';

class TwoStepVerificationView extends GetView<SettingsPageController> {
  const TwoStepVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: controller.backFromTwoStepVerificaion,
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Two-step verification',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: CommonButton(
            onPressed: controller.saveTSVData,
            widget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Done',
                  style: TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                ),
                Gap(20.h),
                Assets.icons.nextArrow.svg()
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 21.15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(36.h),
                Text(
                  'Two-step verification',
                  style: TextStyles.semiBold(
                    19.sp,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ),
                Gap(10.h),
                commonSwitchTileView(
                  'Turn On',
                  controller.isTwoStepVerificationOn,
                  (val) {
                    controller.isTwoStepVerificationOn = val;
                    controller.isTSVSwitched = true;
                    controller.update();
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
