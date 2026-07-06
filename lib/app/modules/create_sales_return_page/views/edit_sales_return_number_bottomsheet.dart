part of 'create_sales_return_page_view.dart';

class EditSalesReturnNumberBottomsheetView
    extends GetView<CreateSalesReturnPageController> {
  const EditSalesReturnNumberBottomsheetView({super.key});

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
                  'Edit Sales return Date & Number',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(20.h),
                Text(
                  'Sales Return Date',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                  controller: controller.salesReturnDateController,
                  hintText: 'Select Date',
                  readOnly: true,
                  onTap: controller.pickSalesReturnDate,
                  suffixIcon: const Icon(
                    Icons.calendar_today,
                    color: AppColors.grey929da9,
                  ),
                ),
                Gap(20.h),
                Text(
                  'Sales Return Name',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                  controller: controller.salesReturnNumberController,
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
                  onPressed: controller.onPressEditSalesReturn,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
