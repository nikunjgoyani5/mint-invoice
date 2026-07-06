part of 'create_purchase_list_page_view.dart';

class EditPurchaseListNumberBottomsheetView
    extends GetView<CreatePurchaseListPageController> {
  const EditPurchaseListNumberBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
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
                  'Edit Purchase List Date & Number',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(28.h),
                Text(
                  'Purchase List Date',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                  controller: controller.purchaseOrderDateController,
                  hintText: 'Select Date',
                  readOnly: true,
                  onTap: controller.pickPurchaseOrderDate,
                  suffixIcon: const Icon(
                    Icons.calendar_today,
                    color: AppColors.grey929da9,
                  ),
                ),
                Gap(20.h),
                // Text(
                //   'Validity Date',
                //   style: TextStyles.semiBold(16.sp),
                // ),
                // Gap(12.h),
                // CommonTextField(
                //   controller: controller.validityDateController,
                //   hintText: 'Select Date',
                //   readOnly: true,
                //   onTap: controller.pickValidityDate,
                //   suffixIcon: const Icon(
                //     Icons.calendar_today,
                //     color: AppColors.grey929da9,
                //   ),
                // ),
                // Gap(20.h),
                Text(
                  'Purchase List Number',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                  controller: controller.purchaseListNumberController,
                  hintText: 'Enter Number',
                  keyboardType: TextInputType.number,
                  inputFormatters: [appController.digitWithoutPoint],
                ),
                Gap(10.h),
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
                  onPressed: controller.onPressPurchaseList,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
