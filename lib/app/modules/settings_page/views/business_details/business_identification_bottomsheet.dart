part of '../settings_page_view.dart';

class BusinessIdentificationBottomsheet
    extends GetView<SettingsPageController> {
  const BusinessIdentificationBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: Obx(
        () => GestureDetector(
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
                      'Identification',
                      style: TextStyles.semiBold(25.sp,
                          fontColor: AppColors.black),
                    ),
                    Gap(10.h),
                    Text(
                      'Business Name',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      controller: controller.businessNameController,
                      keyboardType: TextInputType.name,
                      hintText: S.of(context).businessName,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Business Name is Required';
                        }
                        if (val.trim().isEmpty) {
                          controller.businessNameController.clear();
                          return 'Business Name is Required';
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      inputFormatters: [appController.stringAndDigitTextFormat],
                    ),
                    Gap(20.h),
                    Text(
                      'Business I’d',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Business I’d',
                      controller: controller.businessIdController,
                    ),
                    Gap(20.h),
                    Text(
                      'Tax',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    Container(
                      height: 55,
                      padding: EdgeInsets.symmetric(horizontal: 10.sp),
                      width: Get.width,
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          border: Border.all(
                            color: const Color(0xffD8DDE3),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(10.r)),
                      child: Row(
                        children: [
                          Text(
                            'Apply Tax to Invoices',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          const Spacer(),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.sp),
                            child: CustomCupertinoSwitch(
                                value: controller.isTaxAppiled,
                                onChanged: (val) {
                                  controller.isTaxAppiled = val;
                                }),
                          )
                        ],
                      ),
                    ),
                    Gap(20.h),
                    (appController.selectedBusiness?.countryCode
                                ?.toLowerCase() ==
                            'in')
                        ? Text(
                            'GST Number',
                            style: TextStyles.semiBold(16.sp),
                          )
                        : Text(
                            'Tax I’d',
                            style: TextStyles.semiBold(16.sp),
                          ),
                    Gap(12.h),
                    (appController.selectedBusiness?.countryCode
                                ?.toLowerCase() ==
                            'in')
                        ? CommonTextField(
                            hintText: 'Enter GST Number',
                            controller: controller.businessGstController,
                          )
                        : CommonTextField(
                            hintText: 'Enter Tax I’d',
                            controller: controller.businessTaxIdController,
                          ),
                    Gap(20.h),
                    CommonButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            controller.onPressedDoneBusinessIdentification(pl);
                          }
                        },
                        widget: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Save',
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
      ),
    );
  }
}
