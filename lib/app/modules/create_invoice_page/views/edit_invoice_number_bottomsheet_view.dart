part of 'create_invoice_page_view.dart';

class EditInvoiceNumberBottomsheetView
    extends GetView<CreateInvoicePageController> {
  const EditInvoiceNumberBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateInvoicePageController>(builder: (controller) {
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
                    'Edit Number',
                    // 'Edit Invoice Date & Number',
                    style:
                        TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                  ),
                  // Gap(20.h),
                  // Text(
                  //   'Invoice date',
                  //   style: TextStyles.semiBold(16.sp),
                  // ),
                  // Gap(12.h),
                  // CommonTextField(
                  //   controller: controller.invoiceDateController,
                  //   hintText: 'Select Date',
                  //   readOnly: true,
                  //   onTap: controller.pickInvoiceDate,
                  //   suffixIcon: const Icon(
                  //     Icons.calendar_today,
                  //     color: AppColors.grey929da9,
                  //   ),
                  // ),
                  // Gap(20.h),
                  // Text(
                  //   'Due date',
                  //   style: TextStyles.semiBold(16.sp),
                  // ),
                  // Gap(12.h),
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
                  // // Gap(20.h),
                  // // Gap(9.h),
                  // if (controller.dueDate != null)
                  //   Row(
                  //     children: [
                  //       TextButton.icon(
                  //         onPressed: controller.removeDueDate,
                  //         style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  //         icon: const Icon(
                  //           Icons.cancel_rounded,
                  //           color: AppColors.green,
                  //         ),
                  //         label: Text(
                  //           'Remove Due Date',
                  //           style: TextStyles.semiBold(
                  //             14.sp,
                  //             fontColor: AppColors.green,
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  Gap(20.sp),
                  Text(
                    'Invoice Name',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  CommonTextField(
                    keyboardType: TextInputType.text,
                    controller: controller.invoiceNumberController,
                    hintText: 'Enter Invoice Name',
                    // inputFormatters: [appController.stringAndDigitTextFormat],
                  ),
                  // if (!controller.isOpenPreffix)
                  //   Padding(
                  //     padding: EdgeInsets.only(top: 20.h),
                  //     child: Align(
                  //       alignment: Alignment.centerRight,
                  //       child: InkWell(
                  //         onTap: () {
                  //           controller.isOpenPreffix =
                  //               !controller.isOpenPreffix;
                  //           controller.update();
                  //         },
                  //         child: Row(
                  //           mainAxisAlignment: MainAxisAlignment.end,
                  //           mainAxisSize: MainAxisSize.min,
                  //           children: [
                  //             Icon(
                  //               Icons.add,
                  //               color: AppColors.green,
                  //               size: 22.sp,
                  //             ),
                  //             Text(
                  //               'Add Prefix',
                  //               style: TextStyles.medium(
                  //                 16.sp,
                  //                 fontColor: AppColors.green,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // if (controller.isOpenPreffix)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(20.h),
                      Text(
                        'Prefix',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(12.sp),
                      CommonTextField(
                        controller: controller.prefixController,
                        hintText: 'BN/SL/',
                        onChanged: (p0) {
                          controller.invoiceNumberPrefix = p0;
                        },
                        // inputFormatters: [
                        //   appController.stringAndDigitTextFormat
                        // ],
                      ),
                    ],
                  ),
                  Gap(35.h),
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
