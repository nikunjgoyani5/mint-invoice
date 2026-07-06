part of 'create_estimate_page_view.dart';

class EditEstimateNumberBottomsheetView
    extends GetView<CreateEstimatePageController> {
  const EditEstimateNumberBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateEstimatePageController>(builder: (controller) {
      return SingleChildScrollView(
        controller: controller.scrollController,
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: CommonBottomSheet(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Edit Estimate Date & Number',
                    style:
                        TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                  ),
                  Gap(20.h),
                  Text(
                    'Estimate date',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.h),
                  CommonTextField(
                    controller: controller.estimateDateController,
                    hintText: 'Select Date',
                    readOnly: true,
                    onTap: controller.pickEstimateDate,
                    suffixIcon: const Icon(
                      Icons.calendar_today,
                      color: AppColors.grey929da9,
                    ),
                  ),
                  Gap(20.h),

                  /// CHANGED DUE DATE TO FOLLOW UP DATE BECAUSE VEDANT SIR TOLD ME (NEEL)
                  Text(
                    'Follow up date',
                    // 'Due date',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.h),
                  CommonTextField(
                    controller: controller.dueDateController,
                    hintText: 'Select Date',
                    readOnly: true,
                    onTap: controller.pickDueDate,
                    suffixIcon: const Icon(
                      Icons.calendar_today,
                      color: AppColors.grey929da9,
                    ),
                  ),
                  // Row(
                  //   children: [
                  //     TextButton.icon(
                  //       onPressed: controller.removeDueDate,
                  //       style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  //       icon: const Icon(
                  //         Icons.cancel_rounded,
                  //         color: AppColors.green,
                  //       ),
                  //       label: Text(
                  //         'Remove Due Date',
                  //         style: TextStyles.semiBold(
                  //           14.sp,
                  //           fontColor: AppColors.green,
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // Gap(20.sp),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(20.h),
                      Text(
                        'Estimate name',
                        style: TextStyles.bold(16.sp),
                      ),
                      Gap(12.sp),
                      CommonTextField(
                        keyboardType: TextInputType.text,
                        controller: controller.estimateNumberController,
                        hintText: 'Enter estimate name',
                        // inputFormatters: [
                        //   appController.stringAndDigitTextFormat
                        // ],
                      ),
                    ],
                  ),
                  if (!controller.isOpenPreffix)
                    Padding(
                      padding: EdgeInsets.only(top: 20.h),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () {
                            controller.isOpenPreffix =
                                !controller.isOpenPreffix;
                            controller.update();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.add,
                                color: AppColors.green,
                                size: 22.sp,
                              ),
                              Text(
                                'Add Prefix',
                                style: TextStyles.medium(
                                  16.sp,
                                  fontColor: AppColors.green,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (controller.isOpenPreffix)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(20.h),
                        Text(
                          'Prefix',
                          style: TextStyles.bold(16.sp),
                        ),
                        Gap(12.sp),
                        CommonTextField(
                          controller: controller.prefixController,
                          hintText: 'BN/SL/',
                          onChanged: (p0) {
                            controller.estimateNumberPrefix = p0;
                          },
                          // inputFormatters: [
                          //   appController.stringAndDigitTextFormat
                          // ],
                        ),
                      ],
                    ),
                  Gap(35.sp),
                  CommonButton(
                    widget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Save',
                          style: TextStyles.semiBold(
                            18,
                            fontColor: AppColors.white,
                          ),
                        ),
                        const Gap(10),
                        Assets.icons.nextArrow.svg(),
                      ],
                    ),
                    onPressed: controller.onPressedEditInvoiceNumber,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
