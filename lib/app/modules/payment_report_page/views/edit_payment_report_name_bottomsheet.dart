part of 'payment_report_page_view.dart';

class EditPaymentReportNameBottomsheet extends StatelessWidget {
  const EditPaymentReportNameBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentReportPageController>(
      builder: (controller) => GestureDetector(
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
                  'Edit Payment Report Name',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(10.sp),
                Text(
                  'Payment Report Name',
                  style: TextStyles.bold(16.sp),
                ),
                Gap(12.sp),
                CommonTextField(
                    controller: controller.paymentReportNameController,
                    hintText: 'Enter Payment Report Name',
                    keyboardType: TextInputType.name,
                    readOnly: false),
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
                  onPressed: controller.onPressedSaveReportName,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
