part of 'create_purchase_return_page_view.dart';

class EditPurchaseReturnNumberBottomsheetView
    extends GetView<CreatePurchaseReturnPageController> {
  const EditPurchaseReturnNumberBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // controller: controller.scrollController,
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
                  'Edit Purchase return Date & Number',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(20.h),
                Text(
                  'Purchase Return Date',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                  controller: controller.purchaseReturnDateController,
                  hintText: 'Select Date',
                  readOnly: true,
                  onTap: controller.pickPurchaseReturnDate,
                  suffixIcon: const Icon(
                    Icons.calendar_today,
                    color: AppColors.grey929da9,
                  ),
                ),
                Gap(20.h),
                Text(
                  'Purchase Return Name',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                  controller: controller.purchaseReturnNumberController,
                  hintText: 'Enter Name',
                  inputFormatters: [appController.stringAndDigitTextFormat],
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
                  onPressed: controller.onPressEditPurchaseReturn,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
