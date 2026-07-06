import '../../../../exports.dart';
import '../controllers/invoice_tracker_controller.dart';

class EditInvoiceTrackerBottomSheet extends GetView<InvoiceTrackerController> {
  const EditInvoiceTrackerBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(22),
            child: Text(
              'Edit Invoice Tracker',
              style: TextStyles.bold(22.sp, fontColor: AppColors.white),
            ),
          ),
          CommonBottomSheet(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      child: Assets.icons.close.svg(),
                      onTap: () {
                        Get.back();
                      },
                    ),
                  ),
                  Gap(20.sp),
                  Text(
                    'Expense number',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.sp),
                  CommonTextField(
                    controller: controller.expenseNumController,
                    hintText: 'Enter expense number',
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    onChanged: (val) {
                      controller.update();
                    },
                  ),
                  Gap(20.sp),
                  Text(
                    'Expense Date',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.sp),
                  CommonTextField(
                    controller: controller.expenseDateController,
                    hintText: 'Select Date',
                    readOnly: true,
                    onTap: controller.pickExpenseDate,
                    suffixIcon: const Icon(
                      Icons.calendar_today,
                      color: AppColors.grey929da9,
                    ),
                  ),
                  Gap(20.sp),
                  Text(
                    'Invoice Name',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(12.sp),
                  CommonTextField(
                    controller: controller.invoiceNumController,
                    hintText: 'Enter Number',
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    onChanged: (val) {
                      controller.update();
                    },
                  ),
                  Gap(50.sp),
                  GetBuilder<InvoiceTrackerController>(builder: (ctrl) {
                    return CommonButton(
                      onPressed: controller
                                  .expenseNumController.text.isNotEmpty ||
                              controller
                                  .expenseDateController.text.isNotEmpty ||
                              controller.invoiceNumController.text.isNotEmpty
                          ? () {
                              controller.invoiceNumber =
                                  controller.invoiceNumController.text;
                              Get.back();
                            }
                          : null,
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
                      // onPressed: controller.onSavePressed,
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
