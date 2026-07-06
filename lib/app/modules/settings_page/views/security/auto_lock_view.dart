part of '../settings_page_view.dart';

class AutoLockView extends GetView<SettingsPageController> {
  const AutoLockView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: controller.backFromAutoLock,
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Auto Lock',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: CommonButton(
            onPressed: controller.saveAutoLockData,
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
            padding: EdgeInsets.symmetric(horizontal: 21.15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(50.h),
                Text(
                  'Use Touch ID',
                  style: TextStyles.semiBold(
                    21.sp,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ),
                Gap(13.h),
                commonSwitchTileView(
                  'Open app with Touch ID',
                  controller.isOpenWitTouchId,
                  (val) {
                    controller.isOpenWitTouchId = val;
                    controller.isSwitched = true;
                    controller.update();
                  },
                ),
                Gap(10.h),
                CommonDropDownWithValueWidget(
                  isOpenDropDown: false,
                  displayText: 'Open app with Touch ID',
                  value: controller.touchIdTime,
                  widget: Container(
                    constraints: const BoxConstraints(
                      minHeight: 100,
                      maxHeight: 300,
                    ),
                    padding: EdgeInsets.all(5.sp),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.blueShade2nd.withOpacity(0.1),
                          blurRadius: 2.0,
                          spreadRadius: 1.0,
                          offset: const Offset(0.0, 2.0),
                        ),
                      ],
                    ),
                    child: Scrollbar(
                      interactive: true,
                      thickness: 5,
                      thumbVisibility: true,
                      scrollbarOrientation: ScrollbarOrientation.right,
                      child: SingleChildScrollView(
                        child: Column(
                          children: List.generate(
                            controller.touchIdTimeList.length,
                            (i) => GestureDetector(
                              onTap: () {
                                controller.touchIdTime =
                                    controller.touchIdTimeList[i];
                                controller.update();
                              },
                              child: ListTile(
                                horizontalTitleGap: 5.sp,
                                title: Text(
                                  controller.touchIdTimeList[i],
                                  style: TextStyles.medium(
                                    17.sp,
                                    fontColor: AppColors.blueShade2nd,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
