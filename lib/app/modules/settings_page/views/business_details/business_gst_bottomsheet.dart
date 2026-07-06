part of '../settings_page_view.dart';

class BusinessGstBottomsheet extends GetView<SettingsPageController> {
  const BusinessGstBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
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
                  Gap(10.h),
                  Text(
                    (appController.selectedBusiness != null &&
                            appController.selectedBusiness?.countryCode
                                    ?.toLowerCase() ==
                                'in')
                        ? 'GST Number'
                        : 'Tax Number',
                    style:
                        TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                  ),
                  Gap(10.h),
                  Text(
                    (appController.selectedBusiness != null &&
                            appController.selectedBusiness?.countryCode
                                    ?.toLowerCase() ==
                                'in')
                        ? 'GST Number'
                        : 'Tax Number',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  (appController.selectedBusiness != null &&
                          appController.selectedBusiness?.countryCode
                                  ?.toLowerCase() ==
                              'in')
                      ? CommonTextField(
                          hintText: 'GST Number',
                          controller: controller.businessGstController,
                          keyboardType: TextInputType.name,
                          inputFormatters: [
                            UpperCaseTextFormatter(),
                            LengthLimitingTextInputFormatter(15),
                          ],
                          onChanged: (val) {
                            controller.gstValidator(val);
                            controller.update();
                          },
                          validator: (val) {
                            if (val!.isNotEmpty &&
                                val.length <= 15 &&
                                controller.gstNumberIsValid == false) {
                              return 'Enter valid GST number';
                            }
                            return null;
                          },
                          errorBorderSide:
                              const BorderSide(color: AppColors.red),
                          focusedErrorBorderSide:
                              const BorderSide(color: AppColors.red),
                          suffixIcon: SizedBox(
                            height: 16,
                            width: 16,
                            child: Center(
                              child: GetBuilder<SettingsPageController>(
                                  builder: (ctrl) {
                                if (controller.gstNumberIsValid) {
                                  return Assets.icons.checked.svg(
                                    height: 16,
                                    width: 16,
                                  );
                                } else if (controller.businessGstController.text
                                            .length ==
                                        15 &&
                                    controller.gstNumberIsValid == false) {
                                  return IconButton(
                                    onPressed: () {
                                      ctrl.businessGstController.clear();
                                      ctrl.update();
                                    },
                                    icon: const Icon(
                                      Icons.cancel_rounded,
                                      size: 16,
                                      color: AppColors.red,
                                    ),
                                  );
                                } else {
                                  return const SizedBox.shrink();
                                  /*return Assets.icons.unchecked.svg(
                                    height: 16,
                                    width: 16,
                                  );*/
                                }
                              }),
                            ),
                          ),
                        )
                      : CommonTextField(
                          hintText: 'Tax Number',
                          controller: controller.businessTaxIdController,
                          /*suffixIcon: Assets.icons.checked.svg(
                            height: 16.h,
                            width: 16.w,
                            fit: BoxFit.scaleDown,
                          ),*/
                        ),
                  Gap(20.h),
                  Visibility(
                    visible: (appController.selectedBusiness != null &&
                        appController.selectedBusiness?.countryCode
                                ?.toLowerCase() ==
                            'in'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TIN Number',
                          style: TextStyles.bold(16.sp),
                        ),
                        Gap(10.h),
                        CommonTextField(
                          controller: controller.businessTinNumberController,
                          keyboardType: TextInputType.emailAddress,
                          hintText: 'Enter TIN Number',
                          validator: (p0) {
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  Gap(
                    (appController.selectedBusiness != null &&
                            appController.selectedBusiness?.countryCode
                                    ?.toLowerCase() ==
                                'in')
                        ? 20.h
                        : 0.h,
                  ),
                  Text(
                    'FSSAI Number',
                    style: TextStyles.bold(16.sp),
                  ),
                  Gap(20.h),
                  CommonTextField(
                    controller: controller.businessFssaiNumberController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'Enter FSSAI Number',
                    validator: (p0) {
                      return null;
                    },
                  ),
                  Gap(20.h),
                  CommonButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          controller.onPressedDoneBusinessGstDetails(pl);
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
    );
  }
}
