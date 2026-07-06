part of '../settings_page_view.dart';

class BusinessContactDetailsheet extends GetView<SettingsPageController> {
  const BusinessContactDetailsheet({super.key});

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
                      'Contact Details',
                      style: TextStyles.semiBold(25.sp,
                          fontColor: AppColors.black),
                    ),
                    Gap(10.h),
                    Text(
                      'Contact Person',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Person',
                      controller: controller.contactPersonController,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9 ]')),
                      ],
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Contact Person Required';
                        }
                        if (val.trim().isEmpty) {
                          controller.contactPersonController.clear();
                          return 'Contact Person Required';
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'Phone Number',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    // SizedBox(
                    //   child: Row(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       InkWell(
                    //         onTap: () {
                    //           showCountryPicker(
                    //             context: context,
                    //             searchAutofocus: true,
                    //             showPhoneCode: true,
                    //             onSelect: (Country country) {
                    //               controller.selectedCountry =
                    //                   country.countryCode;
                    //               appController.country = country;
                    //               controller.update();
                    //               log('${country.toJson()}');
                    //             },
                    //           );
                    //         },
                    //         child: Container(
                    //           width: 64,
                    //           height: 58.sp,
                    //           decoration: BoxDecoration(
                    //             color: AppColors.white,
                    //             border: Border.all(
                    //               color: const Color(0xffD8DDE3),
                    //               width: 1,
                    //             ),
                    //             borderRadius: BorderRadius.circular(10.r),
                    //           ),
                    //           child: Center(
                    //             child: Row(
                    //               mainAxisSize: MainAxisSize.min,
                    //               children: [
                    //                 Obx(() => Text(
                    //                       Utils.countryCodeToEmoji(appController
                    //                               .country?.countryCode ??
                    //                           appController.selectedBusiness
                    //                               ?.countryCode ??
                    //                           'IN'),
                    //                       style: TextStyle(fontSize: 16.sp),
                    //                     )),
                    //                 const Gap(5),
                    //                 Assets.icons.dropdown.svg(),
                    //               ],
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //       const Gap(5),
                    //       Expanded(
                    //         child: CommonTextField(
                    //           inputFormatters: [
                    //             FilteringTextInputFormatter.allow(
                    //                 RegExp(r'[0-9]')),
                    //             LengthLimitingTextInputFormatter(
                    //                 appController.country?.example.length ??
                    //                     10),
                    //           ],
                    //           keyboardType:
                    //               const TextInputType.numberWithOptions(
                    //             signed: true,
                    //             decimal: true,
                    //           ),
                    //           controller: controller.phoneNumberController,
                    //           hintText: S.of(context).phoneNumber,
                    //           prefixIcon: SizedBox(
                    //             height: 18.sp,
                    //             width: 18.sp,
                    //             child: Center(
                    //                 child: Assets.icons.call
                    //                     .svg(height: 18.sp, width: 18.sp)),
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    CommonTextField(
                      hintText: 'Enter Mobile Number',
                      controller: controller.phoneNumberController,
                      // focusNode: clientNameFocusNode,
                      onChanged: (val) {
                        controller.update();
                      },
                      // validator: (val) =>
                      //     controller.validator(val, 'Phone Number'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                        LengthLimitingTextInputFormatter(
                          controller.maxMobileLength,
                        ),
                      ],
                      keyboardType: const TextInputType.numberWithOptions(
                        signed: true,
                        decimal: true,
                      ),
                    ),
                    /*    CommonPhoneField(
                      hintText: 'Mobile Number',
                      initialCountryCode: controller.selectedCountry,
                      controller: controller.phoneNumberController,
                      onCountryChanged: (country) {
                        controller.countryCode = country.code;
                        controller.phoneCode = country.dialCode;
                        controller.maxMobileLength = country.maxLength;
                        controller.phoneNumberController.clear();
                      },
                      validator: (val) =>
                          controller.validator(val!.number, 'Phone Number'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                        LengthLimitingTextInputFormatter(
                          controller.maxMobileLength,
                        ),
                      ],
                      keyboardType: const TextInputType.numberWithOptions(
                        signed: true,
                        decimal: true,
                      ),
                    ),*/
                    Gap(20.h),
                    // Text(
                    //   'Fax',
                    //   style: TextStyles.semiBold(16.sp),
                    // ),
                    // Gap(12.h),
                    // CommonTextField(
                    //   hintText: 'Enter Fax',
                    //   controller: controller.businessFaxController,
                    //   keyboardType: TextInputType.number,
                    // ),
                    // Gap(20.h),
                    // Text(
                    //   'Cell',
                    //   style: TextStyles.semiBold(16.sp),
                    // ),
                    // Gap(12.h),
                    // CommonTextField(
                    //   hintText: 'Enter Cell',
                    //   keyboardType: TextInputType.phone,
                    //   controller: controller.businessCellController,
                    // ),
                    // Gap(20.h),
                    Text(
                      'Email Address',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Email Address',
                      keyboardType: TextInputType.emailAddress,
                      controller: controller.businessEmailController,
                      validator: (p0) {
                        if (p0 == null || p0.isEmpty) {
                          return S.of(context).pleaseEnterYourEmail;
                        }
                        if (!p0.isEmail) {
                          return S.of(context).pleaseEnterAValidEmail;
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'Website',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Website',
                      controller: controller.businessWebsiteController,
                      keyboardType: TextInputType.url,
                      validator: (val) {
                        // if (val != null || val!.isNotEmpty) {
                        //   if (val.isURL == false) {
                        //     return 'Enter valid url';
                        //   } /*else if (val.startsWith('http://') == false &&
                        //             val.startsWith('https://') == false) {
                        //           return 'Enter url with http:// or https:// format';
                        //         }*/
                        // }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    CommonButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            controller.onPressedDoneBusinessContactDetails(pl);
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
