part of '../settings_page_view.dart';

class CurencyAndLanguageView extends GetView<SettingsPageController> {
  const CurencyAndLanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: GetBuilder<SettingsPageController>(builder: (controller) {
        return CommonBottomSheet(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Currency & Language',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(10.h),
                Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Assets.icons.close.svg())),
                Gap(10.h),
                Text(
                  'Currency',
                  style: TextStyles.bold(17.sp),
                ),
                Gap(13.h),
                CommonDropDownWidget(
                    displayText: 'Select Currency',
                    isOpenDropDown: false,
                    widget: Container(
                      constraints: const BoxConstraints(
                        minHeight: 100,
                        maxHeight: 250,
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
                          ]),
                      child: Scrollbar(
                        interactive: true,
                        thickness: 5,
                        thumbVisibility: true,
                        scrollbarOrientation: ScrollbarOrientation.right,
                        child: SingleChildScrollView(
                          child: Column(
                            children: List.generate(
                              controller.invoiceColorsList.length,
                              (i) => GestureDetector(
                                onTap: () {
                                  controller.selectedColor = controller
                                      .invoiceColorsList[i]
                                      .toString();
                                  controller.update();
                                },
                                child: ListTile(
                                  leading: CircleAvatar(
                                    radius: 20.r,
                                    backgroundColor:
                                        controller.invoiceColorsList[i],
                                    child: (controller.invoiceColorsList[i]
                                                .toString() !=
                                            controller.selectedColor)
                                        ? null
                                        : Assets.icons.checkTick
                                            .svg(color: AppColors.white),
                                  ),
                                  title: Text(
                                    'Dummy Text',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )),
                Gap(20.h),
                Text(
                  'Language',
                  style: TextStyles.bold(17.sp),
                ),
                Gap(13.h),
                CommonDropDownWidget(
                    displayText: 'Select Languages',
                    isOpenDropDown: false,
                    widget: Container(
                      constraints: const BoxConstraints(
                        minHeight: 100,
                        maxHeight: 250,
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
                          ]),
                      child: Scrollbar(
                        interactive: true,
                        thickness: 5,
                        thumbVisibility: true,
                        scrollbarOrientation: ScrollbarOrientation.right,
                        child: SingleChildScrollView(
                          child: Column(
                              children: List.generate(
                                  controller.invoiceColorsList.length,
                                  (i) => GestureDetector(
                                      onTap: () {
                                        controller.selectedColor = controller
                                            .invoiceColorsList[i]
                                            .toString();
                                        controller.update();
                                      },
                                      child: ListTile(
                                        leading: CircleAvatar(
                                          radius: 20.r,
                                          backgroundColor:
                                              controller.invoiceColorsList[i],
                                          child: (controller
                                                      .invoiceColorsList[i]
                                                      .toString() !=
                                                  controller.selectedColor)
                                              ? null
                                              : Assets.icons.checkTick
                                                  .svg(color: AppColors.white),
                                        ),
                                        title: Text(
                                          'Dummy Text',
                                          style: TextStyles.semiBold(16.sp),
                                        ),
                                      )))),
                        ),
                      ),
                    )),
                Gap(20.h),
                CommonButton(
                    onPressed: null,
                    widget: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          controller.isUpdatePaymentOption ? 'Update' : 'Save',
                          style: TextStyles.semiBold(20.sp,
                              fontColor: AppColors.white),
                        ),
                        Gap(20.h),
                        Assets.icons.nextArrow.svg()
                      ],
                    )),
                Gap(20.h),
              ],
            ),
          ),
        );
      }),
    );
  }
}
