import '../../../../exports.dart';
import '../../../theme/common_widget/common_expantiontile.dart';
import '../../../utils/firebase_events.dart';
import '../controllers/business_details_page_controller.dart';

class BusinessDetailsPageView extends GetView<BusinessDetailsPageController> {
  const BusinessDetailsPageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<BusinessDetailsPageController>(builder: (ctrl) {
      return PopScope(
        canPop: controller.screen != null ? true : false,
        onPopInvoked: (didPop) {
          if (controller.screen == null) {
            controller.onPressedExitAppDailoge();
          }
        },
        child: GestureDetector(
          onTap: appController.closeKeyboard,
          child: Scaffold(
            backgroundColor: AppColors.white,
            bottomNavigationBar: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10) +
                  (Platform.isIOS
                      ? const EdgeInsets.only(bottom: 10)
                      : EdgeInsets.zero),
              child: CommonButton(
                widget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Done',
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
                  if (controller.formKey.currentState!.validate()) {
                    FirebaseEvents.setFirebaseEvent(
                        'Business_Details_Done_Event', {});
                    controller.continuePressed(pl);
                  }
                },
              ),
            ),
            body: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 290.sp,
                        width: Get.width,
                        color: AppColors.blueShade2nd,
                        child: Stack(
                          children: [
                            Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Gap(40.h),
                                  SizedBox(
                                    height: 70.h,
                                    width: 120.w,
                                    child: Image.asset(
                                        Assets.images.businessScreenLogo.path),
                                  ),
                                  Gap(15.sp),
                                  Text(
                                    'Information collected will be used for your invoice,\ncan be edited later.',
                                    textAlign: TextAlign.center,
                                    style: TextStyles.medium(14.sp,
                                        fontColor: AppColors.white),
                                  ),

                                  GestureDetector(
                                    onTap: controller.openLocationSheet,
                                    child: Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 20.w, vertical: 20.h),
                                      padding: EdgeInsets.all(15.sp),
                                      decoration: BoxDecoration(
                                          color: AppColors.white,
                                          borderRadius:
                                              BorderRadius.circular(10.sp),
                                          boxShadow: const [
                                            BoxShadow(
                                                color: Color(0xff41505F),
                                                offset: Offset(0, 4))
                                          ]),
                                      child: Column(
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Icon(
                                                Icons.location_on,
                                                color: AppColors()
                                                    .dynamicThemeColor,
                                                size: 25.sp,
                                              ),
                                              Gap(5.w),
                                              Expanded(
                                                child: Text(
                                                  appController.cityController
                                                              .text.isEmpty ||
                                                          appController
                                                              .stateController
                                                              .text
                                                              .isEmpty ||
                                                          appController
                                                              .countryController
                                                              .text
                                                              .isEmpty
                                                      ? 'Address not Found'
                                                      : '${appController.cityController.text} ${appController.stateController.text} ${appController.countryController.text}',
                                                  style: TextStyles.semiBold(
                                                      20.sp),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              Gap(10.w),
                                              Text(
                                                'Edit',
                                                style: TextStyles.medium(
                                                  18.sp,
                                                  fontColor: AppColors()
                                                      .dynamicThemeColor,
                                                ),
                                              ),
                                              Gap(5.w),
                                            ],
                                          ),
                                          Gap(10.h),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  appController
                                                          .streetAddressController
                                                          .text
                                                          .isEmpty
                                                      ? 'Address not Found'
                                                      : appController
                                                          .streetAddressController
                                                          .text,
                                                  style: TextStyles.medium(
                                                      15.sp,
                                                      fontColor:
                                                          AppColors.grey929da9),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ).paddingOnly(left: 5.w),
                                              ),
                                              Gap(5.w),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  )

                                  // IconButton(
                                  //     onPressed: () {
                                  //       Get.bottomSheet(
                                  //         const LocationBottomsheet(),
                                  //         isScrollControlled: true,
                                  //         enableDrag: false,
                                  //       );
                                  //     },
                                  //     icon: const Icon(
                                  //       Icons.location_on_rounded,
                                  //       color: AppColors.white,
                                  //     )),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 50,
                        left: 10,
                        child: IconButton(
                          onPressed: () {
                            if (controller.screen != null) {
                              Get.back();
                            } else {
                              controller.openLogOutPopUp();
                            }
                            // Get.back();
                          },
                          icon: Assets.icons.backArrowWhite.svg(),
                        ),
                      ),
                      Positioned(
                        top: 50,
                        right: 10,
                        child: (MediaQuery.of(context).viewInsets.bottom != 0)
                            ? TextButton(
                                onPressed: () {
                                  appController.closeKeyboard();
                                },
                                child: Text(
                                  'Done',
                                  style: TextStyles.semiBold(
                                    20.sp,
                                    fontColor: AppColors().dynamicThemeColor,
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                  Gap(20.sp),
                  Expanded(
                    child: ListView(
                      // controller: controller.scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        Text.rich(
                          TextSpan(
                            text: S.of(context).businessName,
                            children: <InlineSpan>[
                              TextSpan(
                                text: '*',
                                style: TextStyles.semiBold(
                                  16.sp,
                                  fontColor: AppColors.red,
                                ),
                              ),
                            ],
                          ),
                          style: TextStyles.semiBold(16.sp),
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.businessNameController,
                          keyboardType: TextInputType.name,
                          hintText: S.of(context).businessName,
                          focusNode: controller.businessNameFocusNode,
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
                          errorBorderSide:
                              const BorderSide(color: AppColors.red),
                          focusedErrorBorderSide:
                              const BorderSide(color: AppColors.red),
                          inputFormatters: [
                            appController.stringAndDigitTextFormat
                          ],
                        ),
                        Gap(20.sp),
                        Text.rich(
                          TextSpan(
                            text: S.of(context).phoneNumber,
                          ),
                          style: TextStyles.semiBold(16.sp),
                        ),
                        Gap(10.sp),
                        /*CommonPhoneField(
                          hintText: 'Phone Number',
                          initialCountryCode: controller.countryCode,
                          controller: controller.phoneNumberController,
                          onCountryChanged: (country) {
                            controller.countryCode = country.code;
                            controller.phoneCode = country.dialCode;
                            // controller.maxMobileLength = country.maxLength;
                            controller.phoneNumberController.clear();
                          },
                          validator: (val) {
                            if (controller.phoneNumberController.text.isEmpty) {
                              return 'Phone Number is Required';
                            }
                            if (controller.phoneNumberController.text.length !=
                                appController.country?.example.length) {
                              return 'Enter valid mobile number';
                            }
                            return null;
                          },
                          // validator: (val) => controller.validator(
                          //     val?.number ?? '', 'Phone Number'),
                          errorBorderSide: const BorderSide(color: AppColors.red),
                          focusedErrorBorderSide:
                              const BorderSide(color: AppColors.red),
                          inputFormatters: [appController.onlyDigitTextInput],
                        ),*/
                        GetBuilder<BusinessDetailsPageController>(
                            builder: (ctrl) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () {
                                  showCountryPicker(
                                    context: context,
                                    searchAutofocus: true,
                                    showPhoneCode: true,
                                    onSelect: (Country country) async {
                                      appController.country = country;
                                      controller.countryCode =
                                          country.countryCode;
                                      controller.phoneCode = country.phoneCode;
                                      // controller.maxMobileLength = country.;
                                      controller.phoneNumberController.clear();
                                      final countries = await getAllCountries();
                                      final currency = countries.where((e) {
                                        return e.phoneCode.toLowerCase() ==
                                            controller.phoneCode.toLowerCase();
                                      }).toList();
                                      controller.currencyName =
                                          currency[0].currency;
                                      NumberFormat format =
                                          NumberFormat.simpleCurrency(
                                              name: currency[0].currency);
                                      controller.currencySymbol =
                                          format.currencySymbol;
                                      controller.currency = null;
                                      controller.update();
                                    },
                                  );
                                },
                                child: Container(
                                  width: 64.w,
                                  height: 66.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    border: Border.all(
                                      width: 1,
                                      color: const Color(0xffD8DDE3),
                                    ),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Obx(() => Text(
                                              Utils.countryCodeToEmoji(
                                                  controller.countryCode),
                                              // appController.country
                                              //             ?.iswWorldWide ==
                                              //         true
                                              //     ? '\uD83C\uDF0D'
                                              //     : Utils.countryCodeToEmoji(
                                              //         appController.country
                                              //                 ?.countryCode ??
                                              //             'IN'),
                                              style: TextStyle(fontSize: 16.sp),
                                            )),
                                        const Gap(5),
                                        Assets.icons.dropdown.svg(),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Gap(3.w),
                              Expanded(
                                child: CommonTextField(
                                  onChanged: (p0) {},
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    signed: true,
                                    decimal: true,
                                  ),
                                  inputFormatters: [
                                    appController.digitWithoutPoint,
                                    LengthLimitingTextInputFormatter(
                                      appController.country?.example.length !=
                                                  null &&
                                              appController
                                                  .country!.example.isNotEmpty
                                          ? appController
                                              .country!.example.length
                                          : 7,
                                    ),
                                  ],
                                  controller: controller.phoneNumberController,
                                  hintText: S.of(context).phoneNumber,
                                  prefixIcon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '+${appController.country?.phoneCode ?? 1}',
                                        style: TextStyles.semiBold(
                                          17.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                  validator: (val) =>
                                      controller.validator(val, 'Phone Number'),
                                  errorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  focusedErrorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                ),
                              ),
                            ],
                          );
                        }),

                        Gap(20.sp),
                        Text(
                          S.of(context).email,
                          style: TextStyles.semiBold(16.sp),
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          hintText: S.of(context).enterYourEmail,
                          // readOnly: true,
                          validator: (val) =>
                              controller.validator(val, 'Email'),
                          errorBorderSide:
                              const BorderSide(color: AppColors.red),
                          focusedErrorBorderSide:
                              const BorderSide(color: AppColors.red),
                        ),
                        Gap(20.sp),
                        Row(
                          children: [
                            Text(
                              'Website',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ],
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.websiteController,
                          keyboardType: TextInputType.url,
                          hintText: 'Enter your Website',
                          validator: (p0) {
                            if (p0!.isNotEmpty) {
                              if (p0.isURL == false) {
                                return 'Enter valid URL';
                              }
                            }
                            return null;
                          },
                          inputFormatters: [appController.webTextInput],
                          errorBorderSide:
                              const BorderSide(color: AppColors.red),
                          focusedErrorBorderSide:
                              const BorderSide(color: AppColors.red),
                        ),
                        Gap(20.sp),
                        /*      Text(
                            'Fax Number',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(10.sp),
                          CommonTextField(
                            controller: controller.faxNumberController,
                            keyboardType: TextInputType.number,
                            hintText: 'Enter Fax Number',
                            validator: (p0) {
                              return null;
                            },
                          ),
                          Gap(20.sp),*/
                        GetBuilder<AppController>(builder: (ctrl) {
                          if (controller.countryCode == 'IN') {
                            return Row(
                              children: [
                                Text(
                                  'GST Number',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                              ],
                            );
                          } else {
                            return Text(
                              'Tax Id',
                              style: TextStyles.semiBold(16.sp),
                            );
                          }
                        }),
                        Gap(10.sp),
                        GetBuilder<AppController>(builder: (ctrl) {
                          if (controller.countryCode == 'IN') {
                            return CommonTextField(
                              controller: controller.gstNumberController,
                              keyboardType: TextInputType.name,
                              hintText: 'GST Number',
                              onChanged: (p0) {
                                controller.gstValidator(p0);
                                controller.update();
                              },
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              inputFormatters: [
                                appController.stringAndDigitTextFormat,
                                UpperCaseTextFormatter(),
                                LengthLimitingTextInputFormatter(15),
                              ],
                              validator: (val) =>
                                  controller.validator(val, 'GST Number'),
                              suffixIcon: SizedBox(
                                height: 16,
                                width: 16,
                                child: Center(
                                  child:
                                      GetBuilder<BusinessDetailsPageController>(
                                          builder: (ctrl) {
                                    if (controller.gstNumberIsValid) {
                                      return Assets.icons.checked.svg(
                                        height: 16,
                                        width: 16,
                                      );
                                    } else if (controller.gstNumberController
                                                .text.length ==
                                            15 &&
                                        controller.gstNumberIsValid == false) {
                                      return IconButton(
                                        onPressed: () {
                                          controller.gstNumberController
                                              .clear();
                                          controller.update();
                                        },
                                        icon: const Icon(
                                          Icons.cancel_rounded,
                                          size: 16,
                                          color: AppColors.red,
                                        ),
                                      );
                                    } else {
                                      return const SizedBox.shrink();
                                    }
                                  }),
                                ),
                              ),
                            );
                          } else {
                            return CommonTextField(
                              controller: controller.taxIdController,
                              keyboardType: TextInputType.emailAddress,
                              hintText: 'Enter Tax Id',
                              validator: (p0) {
                                return null;
                              },
                            );
                          }
                        }),
                        Gap(20.sp),

                        Row(
                          children: [
                            Text(
                              'TIN Number',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ],
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.tinNumberController,
                          keyboardType: TextInputType.emailAddress,
                          hintText: 'Enter TIN Number',
                          validator: (p0) {
                            return null;
                          },
                          inputFormatters: [
                            appController.stringAndDigitTextFormat
                          ],
                        ),
                        Gap(20.sp),
                        Row(
                          children: [
                            Text(
                              'FSSAI Number',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ],
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.fssaiNumberController,
                          keyboardType: TextInputType.emailAddress,
                          hintText: 'Enter FSSAI Number',
                          validator: (p0) {
                            return null;
                          },
                          inputFormatters: [
                            appController.stringAndDigitTextFormat
                          ],
                        ),
                        Gap(20.sp),
                        // Gap(10.sp),
                        // Gap(20.sp),
                        Row(
                          children: [
                            Text(
                              'Business Size',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ],
                        ),
                        Gap(10.sp),
                        CommonTextField(
                          controller: controller.employeeStrengthController,
                          keyboardType: TextInputType.phone,
                          hintText: 'Enter Employee Strength',
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            // LengthLimitingTextInputFormatter(
                            //     appController.country?.example.length ?? 10),
                          ],
                          validator: (p0) {
                            return null;
                          },
                        ),
                        Gap(20.sp),
                        Row(
                          children: [
                            Text(
                              'Revenue Currency',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ],
                        ),
                        Gap(10.sp),
                        GestureDetector(
                          onTap: () {
                            showCurrencyPicker(
                              theme: CurrencyPickerThemeData(
                                backgroundColor: AppColors.white,
                                titleTextStyle: TextStyles.semiBold(16.sp),
                                subtitleTextStyle: TextStyles.medium(15.sp,
                                    fontColor: AppColors.grey929da9),
                                currencySignTextStyle: TextStyles.medium(20.sp),
                                inputDecoration: InputDecoration(
                                  border: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: AppColors.grayDividerColor,
                                    ),
                                  ),
                                  focusedBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: AppColors.grayDividerColor,
                                    ),
                                  ),
                                  enabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: AppColors.grayDividerColor,
                                    ),
                                  ),
                                  labelStyle: TextStyles.medium(
                                    16.sp,
                                    fontColor: AppColors.black,
                                  ),
                                  helperStyle: TextStyles.medium(
                                    16.sp,
                                    fontColor: AppColors.black,
                                  ),
                                  floatingLabelStyle: TextStyles.medium(
                                    16.sp,
                                    fontColor: AppColors.black,
                                  ),
                                  hintText: 'Search Currency',
                                  hintStyle: TextStyles.medium(
                                    16.sp,
                                    fontColor: AppColors.grey929da9,
                                  ),
                                ),
                              ),
                              context: context,
                              showFlag: true,
                              showCurrencyName: true,
                              showCurrencyCode: true,
                              onSelect: (Currency? currency) {
                                controller.currency = currency;
                              },
                            );
                          },
                          child: Container(
                            height: 55.h,
                            width: Get.width,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              border: Border.all(
                                width: 1,
                                color: const Color(0xffD8DDE3),
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Obx(
                                  () => Text(
                                    controller.currency?.code ??
                                        controller.currencyName ??
                                        S.of(context).indianRupee,
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                                const Icon(Icons.keyboard_arrow_down),
                              ],
                            ),
                          ),
                        ),
                        Gap(20.sp),
                        Row(
                          children: [
                            Text(
                              'Revenue Amount',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ],
                        ),
                        Gap(10.sp),
                        Obx(() => CommonDropDownWidget(
                            widget: Container(
                              constraints: const BoxConstraints(maxHeight: 240),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 12.h),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(color: AppColors.d9d9d9)),
                              child: Scrollbar(
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: BusinessRevenue.values.map(
                                      (category) {
                                        return GestureDetector(
                                          onTap: () {
                                            controller.selectedRevenueValue =
                                                category.name;
                                            controller.businessRevenue =
                                                category;
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            decoration: const BoxDecoration(
                                                color: Colors.transparent),
                                            margin:
                                                EdgeInsets.only(bottom: 8.h),
                                            child: Row(
                                              children: [
                                                controller.selectedRevenueValue ==
                                                        category.name
                                                    ? Icon(Icons.check_box,
                                                        size: 26.h,
                                                        color: AppColors()
                                                            .dynamicThemeColor)
                                                    : Icon(
                                                        Icons
                                                            .check_box_outline_blank,
                                                        size: 26.h,
                                                        color: Colors.black),
                                                Gap(10.w),
                                                Text(category.name,
                                                    style: TextStyles.medium(
                                                        17.sp,
                                                        fontColor: controller
                                                                    .selectedRevenueValue ==
                                                                category.name
                                                            ? AppColors()
                                                                .dynamicThemeColor
                                                            : AppColors.black)),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ).toList(),
                                  ),
                                ),
                              ),
                            ),
                            isOpenDropDown: controller.isDropDown,
                            displayText: controller.selectedRevenueValue)),
                        Gap(20.sp),
                        Row(
                          children: [
                            Text(
                              'Business Logo',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ],
                        ),
                        Gap(12.sp),
                        CommonTextField(
                          hintText: 'Add Business Logo',
                          controller: controller.photoController,
                          readOnly: true,
                          onTap: controller.addPhotoClicked,
                          maxLines: 1,
                          prefixIcon: SizedBox(
                            height: 16,
                            width: 16,
                            child: Center(
                              child: Assets.icons.attachPhoto.svg(),
                            ),
                          ),
                          suffixIcon:
                              (controller.photoController.text.isNotEmpty)
                                  ? IconButton(
                                      onPressed: () {
                                        controller.photoController.clear();
                                        controller.update();
                                      },
                                      iconSize: 22.sp,
                                      icon: const Icon(
                                        Icons.cancel,
                                        color: AppColors.red,
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                        ),
                        Gap(20.sp),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
