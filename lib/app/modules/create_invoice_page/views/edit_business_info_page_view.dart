part of 'create_invoice_page_view.dart';

class EditBusinessInfoPageView extends GetView<CreateInvoicePageController> {
  const EditBusinessInfoPageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          title: Text(
            'Edit Business Info',
            style: TextStyles.bold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
        ),
        body: Obx(
          () => ListView(
            controller: controller.scrollController,
            padding: EdgeInsets.all(20.sp),
            children: [
              DottedBorder(
                radius: Radius.circular(10.r),
                dashPattern: const [5],
                borderType: BorderType.RRect,
                color: AppColors.d9d9d9,
                child: Container(
                  height: 130.sp,
                  width: Get.width,
                  padding: EdgeInsets.all(14.sp),
                  decoration: BoxDecoration(
                    color: AppColors.f5f5f5,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 100.sp,
                        width: 100.sp,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: AppColors.white,
                        ),
                        child: (controller.businessLogoPath == null)
                            ? Center(child: Assets.icons.addImage.svg())
                            : (controller.businessLogoPath
                                    .toString()
                                    .startsWith('http'))
                                ? Container(
                                    height: 100.sp,
                                    width: 100.sp,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                        color: AppColors.white,
                                        image: DecorationImage(
                                            image: NetworkImage(
                                                controller.businessLogoPath ??
                                                    ''),
                                            fit: BoxFit.cover)),
                                  )
                                : Container(
                                    height: 100.sp,
                                    width: 100.sp,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                        color: AppColors.white,
                                        image: DecorationImage(
                                            image: FileImage(File(
                                                controller.businessLogoPath ??
                                                    '')),
                                            fit: BoxFit.cover)),
                                  ),
                      ),
                      Gap(15.sp),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Business Logo',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Text(
                            'Size should be below 4 MB',
                            style: TextStyles.medium(14.sp,
                                fontColor: AppColors.grey929da9),
                          ),
                          Gap(10.sp),
                          Row(
                            children: [
                              InkWell(
                                onTap: controller.importbusinesslogo,
                                child: Container(
                                  height: 30.h,
                                  width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors().dynamicThemeColor,
                                    borderRadius: BorderRadius.circular(2.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Upload Image',
                                      style: TextStyles.semiBold(14.sp,
                                          fontColor: AppColors.white),
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () async {
                                  if (appController.selectedBusiness!.logo !=
                                      null) {
                                    controller.businessLogoPath = null;
                                    await controller.removeBusinessImage(pl);
                                    controller.update();
                                    controller.settingController.update();
                                    controller.homePageController.update();
                                  } else {
                                    controller.businessLogoPath = null;
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  color: AppColors.transparent,
                                  child: Center(
                                    child: Text(
                                      'Delete',
                                      style: TextStyles.semiBold(14.sp,
                                          fontColor: AppColors.red),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Gap(25.sp),
              Text(
                S.of(context).businessName,
                style: TextStyles.bold(16.sp),
              ),
              Gap(10.sp),
              CommonTextField(
                controller: controller.businessNameController,
                keyboardType: TextInputType.name,
                hintText: S.of(context).businessName,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return S.of(context).pleaseEnterABusinessName;
                  }
                  return null;
                },
              ),
              Gap(20.sp),
              Text(
                S.of(context).phoneNumber,
                style: TextStyles.bold(16.sp),
              ),
              Gap(10.sp),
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
                focusedErrorBorderSide: const BorderSide(color: AppColors.red),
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
              //               controller.selectedCountry = country.countryCode;
              //               controller.country = country;
              //               controller.update();
              //               log('${country.toJson()}');
              //             },
              //           );
              //         },
              //         child: Container(
              //           width: 64,
              //           height: 53,
              //           decoration: BoxDecoration(
              //             color: AppColors.f9f9f9,
              //             borderRadius: BorderRadius.circular(10.r),
              //           ),
              //           child: Center(
              //             child: Row(
              //               mainAxisSize: MainAxisSize.min,
              //               children: [
              //                 Obx(() => Text(
              //                       controller.country?.iswWorldWide == true
              //                           ? '\uD83C\uDF0D'
              //                           : Utils.countryCodeToEmoji(
              //                               controller.country?.countryCode ??
              //                                   'IN'),
              //                       style: const TextStyle(fontSize: 14),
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
              //           keyboardType: TextInputType.phone,
              //           inputFormatters: [
              //             FilteringTextInputFormatter.digitsOnly,
              //             LengthLimitingTextInputFormatter(
              //                 controller.country?.example.length ?? 10),
              //           ],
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

              Gap(20.sp),
              Text(
                S.of(context).email,
                style: TextStyles.bold(16.sp),
              ),
              Gap(10.sp),
              CommonTextField(
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                hintText: S.of(context).enterYourEmail,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return S.of(context).pleaseEnterYourEmail;
                  }
                  if (!p0.isEmail) {
                    return S.of(context).pleaseEnterAValidEmail;
                  }
                  return null;
                },
              ),
              Gap(20.sp),
              Text(
                'Website',
                style: TextStyles.bold(16.sp),
              ),
              Gap(10.sp),
              CommonTextField(
                controller: controller.websiteController,
                keyboardType: TextInputType.url,
                hintText: 'Website',
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return 'Please enter your website';
                  }
                  return null;
                },
              ),
              Gap(20.sp),
              OutlinedButton.icon(
                onPressed: controller.fetchLocation,
                icon: Assets.icons.gps.svg(
                    colorFilter: ColorFilter.mode(
                  AppColors().dynamicThemeColor,
                  BlendMode.srcIn,
                )),
                label: Text(
                  S.of(context).useMyCurrentLocation,
                  style: TextStyles.semiBold(
                    14,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  fixedSize: Size(Get.width, 50),
                  backgroundColor: AppColors.white,
                  side: const BorderSide(
                    color: AppColors.f5f5f5,
                    width: 1,
                    style: BorderStyle.solid,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              Gap(20.sp),
              Text(
                S.of(context).streetAddress,
                style: TextStyles.bold(16.sp),
              ),
              Gap(10.sp),
              CommonTextField(
                controller: controller.streetAddressController,
                keyboardType: TextInputType.streetAddress,
                hintText: S.of(context).streetAddress,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return S.of(context).pleaseEnterAStreetAddress;
                  }
                  return null;
                },
              ),
              Gap(20.sp),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          S.of(context).city,
                          style: TextStyles.bold(16.sp),
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.cityController,
                          keyboardType: TextInputType.streetAddress,
                          hintText: S.of(context).city,
                          validator: (p0) {
                            if (p0 == null || p0.isEmpty) {
                              return S.of(context).pleaseEnterACity;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  Gap(12.sp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          S.of(context).postalCode,
                          style: TextStyles.bold(16.sp),
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.postalCodeController,
                          keyboardType: TextInputType.streetAddress,
                          hintText: S.of(context).postalCode395006,
                          validator: (p0) {
                            if (p0 == null || p0.isEmpty) {
                              return S.of(context).pleaseEnterAPostalCode;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(20.sp),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          S.of(context).state,
                          style: TextStyles.bold(16.sp),
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.stateController,
                          keyboardType: TextInputType.streetAddress,
                          hintText: S.of(context).state,
                          validator: (p0) {
                            if (p0 == null || p0.isEmpty) {
                              return S.of(context).pleaseEnterAState;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  Gap(12.sp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          S.of(context).country,
                          style: TextStyles.bold(16.sp),
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.countryController,
                          keyboardType: TextInputType.streetAddress,
                          hintText: S.of(context).country,
                          validator: (p0) {
                            if (p0 == null || p0.isEmpty) {
                              return S.of(context).pleaseEnterACountry;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(35.sp),
              CommonButton(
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
                onPressed: () {
                  controller.onSavePressed(pl);
                },
              ),
            ],
          ),
        ));
  }
}
