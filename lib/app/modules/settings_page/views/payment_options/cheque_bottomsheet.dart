part of '../settings_page_view.dart';

class ChequeBottomsheet extends GetView<SettingsPageController> {
  String? paymentMethodId;
  String? page;

  ChequeBottomsheet({super.key, this.paymentMethodId, this.page});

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
                      'Cheque',
                      style: TextStyles.semiBold(25.sp,
                          fontColor: AppColors.black),
                    ),
                    Gap(10.h),
                    Text(
                      'Cheque',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Payable to',
                      controller: controller.chequePayableNameController,
                      validator: (val) =>
                          controller.validator(val, 'Payable to'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    // Gap(20.h),
                    // Text(
                    //   'Cheque Id',
                    //   style: TextStyles.semiBold(16.sp),
                    // ),
                    // Gap(12.h),
                    // CommonTextField(
                    //   hintText: 'Enter id',
                    //   controller: controller.chequeIdController,
                    //   keyboardType: TextInputType.number,
                    //   validator: (val) {
                    //     RegExp regExp = RegExp(r'^\d{6}$');
                    //     if (val == null || val.isEmpty) {
                    //       return 'Cheque Id is Required';
                    //     } else if (regExp.hasMatch(val) == false) {
                    //       return 'Enter valid id';
                    //     }
                    //     return Future.error(e);
                    //   },
                    //   // validator: (val) =>
                    //   //     controller.validator(val, 'Cheque Id'),
                    //   errorBorderSide: const BorderSide(color: AppColors.red),
                    //   focusedErrorBorderSide:
                    //       const BorderSide(color: AppColors.red),
                    // ),
                    Gap(84.h),
                    CommonButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            if (controller.isUpdatePaymentOption) {
                              controller.onPressedChequeUpdate(
                                  paymentMethodId!, pl);
                            } else {
                              controller.onPressedSaveCheque(pl, page: page);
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
