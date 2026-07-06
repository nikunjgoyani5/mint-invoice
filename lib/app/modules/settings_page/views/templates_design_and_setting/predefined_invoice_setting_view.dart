part of '../settings_page_view.dart';

class PredefinedInvoiceSettingView extends GetView<SettingsPageController> {
  const PredefinedInvoiceSettingView({super.key});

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
                  'Predefined Invoice Setting',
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
                  'Payment Method',
                  style: TextStyles.bold(17.sp),
                ),
                Gap(13.h),
                CommonDropDownWidget(
                  isOpenDropDown: false,
                  displayText: controller.userSelectedPaymentMethod.isEmpty
                      ? controller.selectedPaymentMethod
                      : controller.userSelectedPaymentMethod.join(','),
                  widget: Container(
                    constraints: const BoxConstraints(maxHeight: 240),
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: AppColors.d9d9d9)),
                    child: Scrollbar(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: controller.invoicePaymentMethodList.map(
                            (i) {
                              return GestureDetector(
                                onTap: () {
                                  controller.userSelectedPaymentMethod
                                          .contains(i)
                                      ? controller.userSelectedPaymentMethod
                                          .remove(i)
                                      : controller.userSelectedPaymentMethod
                                          .add(i);
                                  controller.update();
                                  // controller.onDropSelect(category);
                                },
                                child: Container(
                                  width: double.infinity,
                                  decoration: const BoxDecoration(
                                      color: Colors.transparent),
                                  margin: EdgeInsets.only(bottom: 8.h),
                                  child: Row(
                                    children: [
                                      controller.userSelectedPaymentMethod
                                              .contains(i)
                                          ? Icon(Icons.check_box,
                                              size: 26.h,
                                              color: AppColors.green)
                                          : Icon(Icons.check_box_outline_blank,
                                              size: 26.h, color: Colors.black),
                                      Gap(10.w),
                                      Text(i,
                                          style: TextStyles.medium(17.sp,
                                              fontColor: controller
                                                      .userSelectedPaymentMethod
                                                      .contains(i)
                                                  ? AppColors()
                                                      .dynamicThemeColor
                                                  : AppColors.black)),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ).toList(),
                        ),
                      ),
                    ),
                  ),
                ),
                Gap(20.h),
                Text(
                  'Due Date',
                  style: TextStyles.bold(16.sp),
                ),
                Gap(12.sp),
                CommonDropDownWidget(
                  isOpenDropDown: false,
                  displayText: controller.selectedDueDateTime,
                  displayTextColor: AppColors.black,
                  widget: Container(
                    constraints: const BoxConstraints(maxHeight: 240),
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: AppColors.d9d9d9)),
                    child: Scrollbar(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: controller.dueDateTimeSeries.map(
                            (i) {
                              return RadioListTile<String>(
                                activeColor: AppColors.green,
                                value: i,
                                contentPadding: EdgeInsets.zero,
                                groupValue: controller.selectedDueDateTime,
                                title: Text(i,
                                    style: TextStyles.medium(17.sp,
                                        fontColor: controller
                                                .userSelectedPaymentMethod
                                                .contains(i)
                                            ? AppColors.green
                                            : AppColors.black)),
                                visualDensity: VisualDensity.compact,
                                onChanged: (value) {
                                  controller.selectedDueDateTime =
                                      value ?? '14 Days';
                                  controller.update();
                                },
                              );
                              // GestureDetector(
                              //   onTap: () {
                              //     controller.userSelectedPaymentMethod
                              //             .contains(i)
                              //         ? controller.userSelectedPaymentMethod
                              //             .remove(i)
                              //         : controller.userSelectedPaymentMethod
                              //             .add(i);
                              //     controller.update();
                              //     // controller.onDropSelect(category);
                              //   },
                              //   child: Container(
                              //     width: double.infinity,
                              //     decoration: const BoxDecoration(
                              //         color: Colors.transparent),
                              //     margin: EdgeInsets.only(bottom: 8.h),
                              //     child: Row(
                              //       children: [
                              //         controller.userSelectedPaymentMethod
                              //                 .contains(i)
                              //             ? Icon(Icons.check_box,
                              //                 size: 26.h,
                              //                 color: AppColors.green)
                              //             : Icon(
                              //                 Icons.check_box_outline_blank,
                              //                 size: 26.h,
                              //                 color: Colors.black),
                              //         Gap(10.w),
                              //         Text(i,
                              //             style: TextStyles.medium(17.sp,
                              //                 fontColor: controller
                              //                         .userSelectedPaymentMethod
                              //                         .contains(i)
                              //                     ? AppColors.green
                              //                     : AppColors.black)),
                              //       ],
                              //     ),
                              //   ),
                              // );
                            },
                          ).toList(),
                        ),
                      ),
                    ),
                  ),
                ),

                // CommonTextField(
                //   controller: controller.dueDateController,
                //   hintText: 'Select Date',
                //   readOnly: true,
                //   onTap: controller.pickDueDate,
                //   suffixIcon: const Icon(
                //     Icons.calendar_today,
                //     color: AppColors.grey929da9,
                //   ),
                // ),
                Gap(20.h),
                CommonButton(
                    onPressed: controller.userSelectedPaymentMethod.isEmpty ||
                            controller.dueDateController.text.isEmpty
                        ? null
                        : () {},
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
