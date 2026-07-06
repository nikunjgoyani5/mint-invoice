part of '../settings_page_view.dart';

class TempleteAdjustmentView extends GetView<SettingsPageController> {
  const TempleteAdjustmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Template Adjustments',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
          child: CommonButton(
              onPressed: null,
              widget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Done',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                  Gap(20.h),
                  Assets.icons.nextArrow.svg()
                ],
              )),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
              controller: controller.scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Gap(10.h),
                  Text(
                    'Quantity and Unit',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  commonSwitchTileView(
                      'Display quantity and unit columns on invoice',
                      textColor: AppColors.grey929da9,
                      controller.isQuantityAndUnit, (val) {
                    controller.isQuantityAndUnit = val;
                    controller.update();
                  }),
                  Gap(20.h),
                  Text(
                    'Tax Column',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  commonSwitchTileView(
                      textColor: AppColors.grey929da9,
                      'Tax per item for clarity',
                      controller.isTaxColumn, (val) {
                    controller.isTaxColumn = val;
                    controller.update();
                  }),
                  Gap(20.h),
                  Text(
                    'Show SKU',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  commonSwitchTileView(
                      textColor: AppColors.grey929da9,
                      'Show SKU code on documents',
                      controller.isShowSKU, (val) {
                    controller.isShowSKU = val;
                    controller.update();
                  }),
                  Gap(20.h),
                  Text(
                    'Due Date',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  commonSwitchTileView(
                      textColor: AppColors.grey929da9,
                      'Update invoice template to include due date ',
                      controller.isDueDate, (val) {
                    controller.isDueDate = val;
                    controller.update();
                  }),
                  Gap(20.h),
                  Text(
                    'Payment Method',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  commonSwitchTileView(
                      textColor: AppColors.grey929da9,
                      'Dummy text',
                      controller.isShowPaymentMethod, (val) {
                    controller.isShowPaymentMethod = val;
                    controller.update();
                  }),
                  Gap(20.h),
                  Text(
                    'Item Discount',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  commonSwitchTileView(
                      textColor: AppColors.grey929da9,
                      'Dummy text',
                      controller.isItemDiscount, (val) {
                    controller.isItemDiscount = val;
                    controller.update();
                  }),
                  Gap(20.h),
                  Text(
                    'Text Size',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  SizedBox(
                    width: Get.width,
                    height: 30.h,
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                          thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 12.0),
                          trackHeight: 10.0,
                          activeTrackColor: AppColors.f9f9f9,
                          inactiveTrackColor: AppColors.f9f9f9,
                          overlayShape: const RoundSliderOverlayShape(
                              overlayRadius: 24.0),
                          tickMarkShape:
                              const RoundSliderTickMarkShape(tickMarkRadius: 4),
                          inactiveTickMarkColor: AppColors.d9d9d9,
                          activeTickMarkColor: AppColors.d9d9d9),
                      child: Slider(
                        allowedInteraction: SliderInteraction.tapAndSlide,
                        thumbColor: AppColors().dynamicThemeColor,
                        value: controller.currentTextSize,
                        max: 20,
                        divisions: 8,
                        onChanged: (double value) {
                          controller.currentTextSize = value;
                          controller.update();
                        },
                      ),
                    ),
                  ),
                  Gap(20.h),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
