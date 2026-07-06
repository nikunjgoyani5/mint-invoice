import '../../../../../exports.dart';
import '../../controllers/payment_out_controller.dart';

class EditPaymentOutBottomsheet extends GetView<PaymentOutController> {
  const EditPaymentOutBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: CommonBottomSheet(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Payout number',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ),
              Gap(20.sp),
              Text(
                'Due Date',
                style: TextStyles.semiBold(16.sp),
              ),
              Gap(12.sp),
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
              // Gap(9.h),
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
              Text(
                'Payment Out Number',
                style: TextStyles.semiBold(16.sp),
              ),
              Gap(12.sp),
              CommonTextField(
                controller: controller.paymentOutNumController,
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
              GetBuilder<PaymentOutController>(builder: (ctrl) {
                return CommonButton(
                  onPressed: () {
                    controller.payOutNumber =
                        controller.paymentOutNumController.text;
                    controller.update();
                    Get.back();
                  },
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
    );
  }
}
