part of '../settings_page_view.dart';

class BankInfoBottomsheet extends GetView<SettingsPageController> {
  String? paymentMethodId;
  String? page;

  BankInfoBottomsheet({super.key, this.paymentMethodId, this.page});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: GetBuilder<SettingsPageController>(builder: (controller) {
        return GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: CommonBottomSheet(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bank Info',
                      style: TextStyles.semiBold(25.sp,
                          fontColor: AppColors.black),
                    ),
                    Gap(10.h),
                    Text(
                      'Bank Name',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Bank Name',
                      controller: controller.bankNameController,
                      validator: (val) =>
                          controller.validator(val, 'Bank name'),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9 ]')),
                      ],
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'Account Owner Name',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Owner Name',
                      controller: controller.acctOwnerNameController,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9 ]')),
                      ],
                      validator: (val) =>
                          controller.validator(val, 'Owner Name'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'Account Number',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Account Number',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      controller: controller.acctNumController,
                      validator: (val) =>
                          controller.validator(val, 'Account Number'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'IFSC Code',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter IFSC Code',
                      controller: controller.ifscCodeController,
                      inputFormatters: [
                        UpperCaseTextFormatter(),
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9 ]')),
                      ],
                      validator: (val) =>
                          controller.validator(val, 'IFSC Code'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'Branch Name',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Branch Name',
                      keyboardType: TextInputType.name,
                      controller: controller.branchNameController,
                      /*validator: (val) =>
                          controller.validator(val, 'Branch name'),*/
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9 ]')),
                      ],
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Obx(() => CommonButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            if (controller.isUpdatePaymentOption) {
                              controller.onPressedUpdateBank(
                                  paymentMethodId!, pl);
                            } else {
                              controller.onPressedSaveBankInfo(pl, page: page);
                            }
                          }
                        },
                        widget: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              controller.isUpdatePaymentOption
                                  ? 'Update'
                                  : 'Save',
                              style: TextStyles.semiBold(20.sp,
                                  fontColor: AppColors.white),
                            ),
                            Gap(20.h),
                            Assets.icons.nextArrow.svg()
                          ],
                        ))),
                    Gap(20.h),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
