part of '../settings_page_view.dart';

class AnyOtherPaymentModeBottomSheet extends GetView<SettingsPageController> {
  String? paymentMethodId;
  String? page;

  AnyOtherPaymentModeBottomSheet({super.key, this.paymentMethodId, this.page});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return SingleChildScrollView(
        controller: controller.scrollController,
        child: GestureDetector(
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
                      'Anyother mode',
                      style: TextStyles.semiBold(25.sp,
                          fontColor: AppColors.black),
                    ),
                    Gap(10.h),
                    ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (context, i) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Anyother mode',
                                style: TextStyles.semiBold(16.sp),
                              ),
                              Gap(12.h),
                              CommonTextField(
                                hintText: 'Mode Name',
                                controller:
                                    controller.otherModeNameController[i],
                                validator: (val) =>
                                    controller.validator(val, 'Mode name'),
                                onChanged: (p0) {
                                  controller.update();
                                },
                                errorBorderSide:
                                    const BorderSide(color: AppColors.red),
                                focusedErrorBorderSide:
                                    const BorderSide(color: AppColors.red),
                              ),
                              Gap(5.h),
                              CommonTextField(
                                hintText: 'Receiving Address',
                                controller:
                                    controller.otherModeAddressController[i],
                                onChanged: (p0) {
                                  controller.update();
                                },
                                validator: (val) => controller.validator(
                                    val, 'Receiving Address'),
                                errorBorderSide:
                                    const BorderSide(color: AppColors.red),
                                focusedErrorBorderSide:
                                    const BorderSide(color: AppColors.red),
                              ),
                            ],
                          );
                        },
                        separatorBuilder: (context, index) => Gap(15.h),
                        itemCount:
                            controller.otherModeAddressController.length),
                    // Gap(10.h),
                    // if (!controller.isUpdatePaymentOption)
                    //   Align(
                    //       alignment: Alignment.centerRight,
                    //       child: InkWell(
                    //         onTap: () {
                    //           appController.closeKeyboard();
                    //           if (formKey.currentState!.validate()) {
                    //             controller.otherModeAddressController
                    //                 .add(TextEditingController());
                    //             controller.otherModeNameController
                    //                 .add(TextEditingController());
                    //             controller.update();
                    //           }
                    //           // appController.closeKeyboard();
                    //           // if (controller.otherModeAddressController.last
                    //           //     .text.isEmpty) {
                    //           //   showSnackBar(
                    //           //       title: 'Payment Details',
                    //           //       message: 'Please Enter mode address first.',
                    //           //       bgColor: AppColors.red);
                    //           // } else if (controller
                    //           //     .otherModeNameController.last.text.isEmpty) {
                    //           //   showSnackBar(
                    //           //       title: 'Payment Details',
                    //           //       message: 'Please Enter mode name first.',
                    //           //       bgColor: AppColors.red);
                    //           // } else {
                    //           //   controller.otherModeAddressController
                    //           //       .add(TextEditingController());
                    //           //   controller.otherModeNameController
                    //           //       .add(TextEditingController());
                    //           //   controller.update();
                    //           // }
                    //         },
                    //         child: Text(
                    //           '+ Add More',
                    //           style: TextStyles.semiBold(16.sp,
                    //               fontColor: AppColors.green),
                    //         ),
                    //       )),

                    Gap(20.h),
                    CommonButton(
                        onPressed: (controller.otherModeAddressController.first
                                    .text.isEmpty ||
                                controller
                                    .otherModeNameController.first.text.isEmpty)
                            ? null
                            : controller.isUpdatePaymentOption
                                ? () {
                                    controller.onPressedAnyOtherModeUpdate(
                                        paymentMethodId!, pl);
                                  }
                                : () {
                                    controller.onPressedSaveOtherMode(pl,
                                        page: page);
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
        ),
      );
    });
  }
}
