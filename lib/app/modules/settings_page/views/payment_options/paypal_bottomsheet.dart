part of '../settings_page_view.dart';

class PaypalBottomsheet extends GetView<SettingsPageController> {
  String? paymentMethodId;
  String? page;

  PaypalBottomsheet({super.key, this.paymentMethodId, this.page});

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
                      'Paypal',
                      style: TextStyles.semiBold(25.sp,
                          fontColor: AppColors.black),
                    ),
                    Gap(10.h),
                    Text(
                      'Account Owner Name',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter name',
                      controller: controller.paypalNameController,
                      validator: (val) =>
                          controller.validator(val, 'Owner Name'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9 ]')),
                      ],
                    ),
                    Gap(20.h),
                    Text(
                      'PayPal Id',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Paypal Id',
                      controller: controller.paypalIdController,
                      validator: (val) =>
                          controller.validator(val, 'Paypal id'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    CommonButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            if (controller.isUpdatePaymentOption) {
                              controller.onPressedPaypalUpdate(
                                  paymentMethodId!, pl);
                            } else {
                              controller.onPressedSavePaypal(pl, page: page);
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
                        )),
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
