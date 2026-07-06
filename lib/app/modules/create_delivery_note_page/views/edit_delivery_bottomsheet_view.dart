part of 'create_delivery_note_page_view.dart';

class EditDeliveryNumberBottomPageView
    extends GetView<CreateDeliveryNotePageController> {
  const EditDeliveryNumberBottomPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateDeliveryNotePageController>(
      builder: (controller) => SingleChildScrollView(
        controller: controller.scrollController,
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: CommonBottomSheet(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Edit Delivery Date & Number',
                    style:
                        TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                  ),
                  Gap(12.sp),
                  Text(
                    'Delivery note no.',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.sp),
                  CommonTextField(
                      controller: controller.deliveryNoteNoController,
                      hintText: 'Enter delivery note no',
                      keyboardType: const TextInputType.numberWithOptions(
                          signed: true, decimal: true),
                      inputFormatters: [appController.digitWithoutPoint],
                      readOnly: false),
                  Gap(12.sp),
                  Text(
                    'Issue date',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.sp),
                  CommonTextField(
                    controller: controller.issueDateController,
                    hintText: 'Select Date',
                    readOnly: true,
                    onTap: controller.pickIssueDate,
                    suffixIcon: const Icon(Icons.calendar_today,
                        color: AppColors.grey929da9),
                  ),
                  Gap(12.sp),
                  Text(
                    'Delivery date',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.sp),
                  CommonTextField(
                    controller: controller.deliveryDateController,
                    hintText: 'Select Date',
                    readOnly: true,
                    onTap: controller.pickDeliveryDate,
                    suffixIcon: const Icon(Icons.calendar_today,
                        color: AppColors.grey929da9),
                  ),
                  // Row(
                  //   children: [
                  //     TextButton.icon(
                  //       onPressed: controller.removeissueDate,
                  //       style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  //       icon: const Icon(
                  //         Icons.cancel_rounded,
                  //         color: AppColors.green,
                  //       ),
                  //       label: Text('Remove Issue Date',
                  //           style: TextStyles.semiBold(14.sp,
                  //               fontColor: AppColors.green)),
                  //     ),
                  //   ],
                  // ),
                  Gap(12.h),
                  Text('Order Number', style: TextStyles.bold(16.sp)),
                  Gap(12.h),
                  CommonTextField(
                    keyboardType: const TextInputType.numberWithOptions(
                        signed: true, decimal: true),
                    controller: controller.deliveryNumberController,
                    hintText: 'Enter Number',
                    onChanged: (p0) {
                      // controller.deliveryNumber = p0;
                    },
                    inputFormatters: [appController.digitWithoutPoint],
                  ),
                  Gap(12.h),
                  Text(
                    'Delivery Type',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.h),
                  CommonDropDownWidget(
                    isOpenDropDown: controller.isDropDown,
                    displayText: controller.selectdDropValue,
                    widget: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.d9d9d9),
                          borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: controller.dropDownList.map(
                          (e) {
                            return GestureDetector(
                              onTap: () => controller.onDropSelect(e),
                              child: Container(
                                  padding: EdgeInsets.only(
                                      bottom: 10.h, left: 10.w, top: 10.h),
                                  decoration: BoxDecoration(
                                      border: Border(
                                          bottom: e == 'Freight Transport'
                                              ? BorderSide.none
                                              : const BorderSide(
                                                  color: AppColors.d9d9d9))),
                                  width: double.infinity,
                                  child: Row(
                                    children: [
                                      controller.selectdDropValue == e
                                          ? Icon(Icons.check_box,
                                              size: 18.h,
                                              color: AppColors.green)
                                          : Icon(Icons.check_box,
                                              size: 18.h,
                                              color: Colors.transparent),
                                      Gap(10.w),
                                      Text(e,
                                          style: TextStyles.medium(15.sp,
                                              fontColor:
                                                  controller.selectdDropValue ==
                                                          e
                                                      ? AppColors()
                                                          .dynamicThemeColor
                                                      : AppColors.black)),
                                    ],
                                  )),
                            );
                          },
                        ).toList(),
                      ),
                    ),
                  ),
                  // CustomDropDownTextField(
                  //   dropDownList: controller.dropDownList.map(
                  //     (deliveryType) {
                  //       return DropDownValueModel(
                  //           name: deliveryType, value: deliveryType);
                  //     },
                  //   ).toList(),
                  //   textFieldDecoration: const InputDecoration(
                  //       hintText: 'Select Delivery Type',
                  //       border: InputBorder.none,
                  //       enabledBorder: InputBorder.none,
                  //       focusedBorder: InputBorder.none,
                  //       filled: true,
                  //       fillColor: AppColors.f9f9f9),
                  // ),
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Column(
                  //         crossAxisAlignment: CrossAxisAlignment.start,
                  //         children: [
                  //           Text(
                  //             'Prefix',
                  //             style: TextStyles.bold(16.sp),
                  //           ),
                  //           Gap(12.sp),
                  //           CommonTextField(
                  //             controller: controller.prefixController,
                  //             hintText: 'BN/SL/',
                  //             onChanged: (p0) {
                  //               controller.deliveryNumberPrefix = p0;
                  //             },
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //     Gap(20.sp),
                  //     Expanded(
                  //       child: Column(
                  //         crossAxisAlignment: CrossAxisAlignment.start,
                  //         children: [
                  //           Text(
                  //             'Starting Number',
                  //             style: TextStyles.bold(16.sp),
                  //           ),
                  //           Gap(12.sp),
                  //           CommonTextField(
                  //             keyboardType: TextInputType.number,
                  //             controller: controller.deliveryNumberController,
                  //             hintText: 'Enter Number',
                  //             onChanged: (p0) {
                  //               controller.deliveryNumber = p0;
                  //             },
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),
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
                    onPressed: controller.onSavePressed,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
