part of '../settings_page_view.dart';

class PaymentMethodSheet extends GetView<SettingsPageController> {
  const PaymentMethodSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: CommonBottomSheet(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(10.h),
              Text(
                'Add Payment Method',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ),
              Gap(30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.back();
                      controller.openBankInfoBottomsheet();
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 29,
                          backgroundColor: AppColors.green,
                          child: Assets.icons.bankTransfer.svg(),
                        ),
                        Gap(10.sp),
                        Text(
                          'Bank Transfer',
                          style: TextStyles.bold(14.sp),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                      controller.openPaypalBottomsheet();
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 29,
                          backgroundColor: AppColors.green,
                          child: Assets.icons.paypal.svg(),
                        ),
                        Gap(10.sp),
                        Text(
                          'Paypal',
                          style: TextStyles.bold(14.sp),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                      controller.openChequeBottomsheet();
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 29,
                          backgroundColor: AppColors.green,
                          child: Assets.icons.cheque.svg(),
                        ),
                        Gap(10.sp),
                        Text(
                          'Cheque',
                          style: TextStyles.bold(14.sp),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                      controller.openOtherPaymentBottomsheet();
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 29,
                          backgroundColor: AppColors.green,
                          child: Assets.icons.add.svg(
                              color: AppColors.white, height: 22, width: 22),
                        ),
                        Gap(10.sp),
                        Text(
                          'Any Other',
                          style: TextStyles.bold(14.sp),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              Gap(30.h)
            ],
          ),
        ),
      ),
    );
  }
}
