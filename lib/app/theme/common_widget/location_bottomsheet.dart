import 'dart:convert';
import 'package:intl_phone_field/countries.dart' as cs;
import '../../../exports.dart';
import '../../../main.dart';
import '../../modules/business_details_page/controllers/business_details_page_controller.dart';

class LocationBottomsheet extends GetView<AppController> {
  const LocationBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return SingleChildScrollView(
      child: GetBuilder<AppController>(builder: (controller) {
        return GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: CommonBottomSheet(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Business Location',
                          style: TextStyles.bold(22.sp,
                              fontColor: AppColors.black),
                        ),
                        Text(
                          'Provide location it will appear publicly',
                          style: TextStyles.regular(16.sp,
                              fontColor: AppColors.black),
                        ),
                      ],
                    ),
                    Gap(20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Enter Your Business location',
                          style: TextStyles.semiBold(20.sp),
                        ),
                      ],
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
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      onChanged: (val) async {
                        appController.isSelectedLocation = false;
                        await appController.fetchSearchLocation(value: val);
                        controller.update();
                      },
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      validator: (p0) {
                        if (p0 == null || p0.isEmpty) {
                          return S.of(context).pleaseEnterAStreetAddress;
                        }
                        return null;
                      },
                    ),
                    (controller.streetAddressController.text.isNotEmpty &&
                            !appController.isSelectedLocation)
                        ? Container(
                            margin: EdgeInsets.symmetric(vertical: 10.h),
                            decoration: BoxDecoration(
                                color: AppColors.f9f9f9,
                                borderRadius: BorderRadius.circular(10.r),
                                boxShadow: const [
                                  BoxShadow(
                                      color: AppColors.f9f9f9,
                                      spreadRadius: 2,
                                      blurRadius: 2)
                                ]),
                            child: Column(
                              children: [
                                Container(
                                  constraints: BoxConstraints(maxHeight: 210.h),
                                  child: Scrollbar(
                                    child: ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      itemCount:
                                          appController.searchedLocation.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return InkWell(
                                          onTap: () async {
                                            log(jsonEncode(appController
                                                .searchedLocation[index]));
                                            controller.streetAddressController
                                                .text = appController
                                                    .searchedLocation[index]
                                                    .formattedAddress ??
                                                '';
                                            controller.cityController.text =
                                                appController
                                                        .searchedLocation[index]
                                                        .city ??
                                                    '';
                                            controller.stateController.text =
                                                appController
                                                        .searchedLocation[index]
                                                        .state ??
                                                    appController
                                                        .searchedLocation[index]
                                                        .stateCode ??
                                                    '';
                                            controller.postalCodeController
                                                .text = appController
                                                    .searchedLocation[index]
                                                    .postalCode ??
                                                '';
                                            controller.countryController.text =
                                                appController
                                                        .searchedLocation[index]
                                                        .country ??
                                                    '';
                                            appController.isSelectedLocation =
                                                true;
                                            final country =
                                                allCountries.firstWhere((c) {
                                              return c.name.toLowerCase() ==
                                                  controller
                                                      .countryController.text
                                                      .toLowerCase();
                                            });

                                            String tempExample = '1234567890';
                                            int tempLength = country.maxLength;
                                            StringBuffer countryExample =
                                                StringBuffer();
                                            for (int i = 0;
                                                i < tempLength;
                                                i++) {
                                              countryExample.write(tempExample[
                                                  i % tempExample.length]);
                                            }
                                            controller.country = Country(
                                              phoneCode: country.dialCode,
                                              countryCode: country.code,
                                              e164Sc: -1,
                                              geographic: true,
                                              level: -1,
                                              name: country.name,
                                              example:
                                                  countryExample.toString(),
                                              displayName: country.name,
                                              displayNameNoCountryCode:
                                                  country.name,
                                              e164Key: '',
                                            );

                                            /// == == == == == == == == == == == == ==

                                            /// == == == CURRENCY == == ==
                                            final countries =
                                                await getAllCountries();
                                            final currency =
                                                countries.where((e) {
                                              return e.name.toLowerCase() ==
                                                  controller
                                                      .countryController.text
                                                      .toLowerCase();
                                            });

                                            /// == == == == == == == == == == == == ==
                                            controller.update();
                                            if (Get.isRegistered<
                                                BusinessDetailsPageController>()) {
                                              BusinessDetailsPageController
                                                  businessController =
                                                  Get.find();

                                              businessController
                                                          .phoneNumberController
                                                          .text
                                                          .toLowerCase() !=
                                                      controller.country!.name
                                                  ? businessController
                                                      .phoneNumberController
                                                      .clear()
                                                  : null;

                                              /// =================================
                                              final currencyData =
                                                  currency.toList();
                                              businessController.countryCode =
                                                  controller.country
                                                          ?.countryCode ??
                                                      'US';
                                              businessController.phoneCode =
                                                  '${controller.country?.phoneCode ?? 1}';
                                              businessController.currencyName =
                                                  currencyData[0].currency;
                                              NumberFormat format =
                                                  NumberFormat.simpleCurrency(
                                                name: currencyData[0].currency,
                                              );
                                              businessController
                                                      .currencySymbol =
                                                  format.currencySymbol;
                                              businessController.currency =
                                                  null;
                                              businessController.update();
                                              controller.update();
                                              appController.closeKeyboard();
                                            }
                                          },
                                          child: Container(
                                            margin: EdgeInsets.all(2.h),
                                            width: double.infinity,
                                            decoration: const BoxDecoration(
                                                color: AppColors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: AppColors.f9f9f9,
                                                      spreadRadius: 2,
                                                      blurRadius: 2)
                                                ]),
                                            child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: Container(
                                                  height: 45,
                                                  padding:
                                                      EdgeInsets.all(10.sp),
                                                  child: Text(
                                                    appController
                                                            .searchedLocation[
                                                                index]
                                                            .formattedAddress ??
                                                        '1233',
                                                    style: TextStyles.semiBold(
                                                        16.sp,
                                                        fontColor:
                                                            AppColors.black),
                                                  ),
                                                )),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                    Gap(20.sp),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                errorBorderSide:
                                    const BorderSide(color: AppColors.red),
                                focusedErrorBorderSide:
                                    const BorderSide(color: AppColors.red),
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

                                // hintText: S.of(context).postalCode395006,
                                hintText: 'Zip/Postal Code',

                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  signed: true,
                                  decimal: true,
                                ),
                                inputFormatters: [
                                  appController.stringAndDigitTextFormat
                                ],
                                errorBorderSide:
                                    const BorderSide(color: AppColors.red),
                                focusedErrorBorderSide:
                                    const BorderSide(color: AppColors.red),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                errorBorderSide:
                                    const BorderSide(color: AppColors.red),
                                focusedErrorBorderSide:
                                    const BorderSide(color: AppColors.red),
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
                                errorBorderSide:
                                    const BorderSide(color: AppColors.red),
                                focusedErrorBorderSide:
                                    const BorderSide(color: AppColors.red),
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
                    const Gap(20),
                    OutlinedButton.icon(
                      onPressed: () async {
                        try {
                          await controller.checkLocationPermission(pl);

                          /// == == == PHONE NUMBER == == ==
                          /*final country = allCountries.firstWhere((c) {
                                return c.name.toLowerCase() ==
                                    controller.countryController.text
                                        .toLowerCase();
                              });*/

                          cs.Country? country;
                          for (cs.Country element in allCountries) {
                            if (element.name.toLowerCase() ==
                                controller.countryController.text
                                    .toLowerCase()) {
                              country = element;
                            }
                          }

                          String tempExample = '1234567890';
                          int tempLength = country?.maxLength ?? 0;
                          StringBuffer countryExample = StringBuffer();
                          for (int i = 0; i < tempLength; i++) {
                            countryExample
                                .write(tempExample[i % tempExample.length]);
                          }
                          controller.country = Country(
                            phoneCode: country?.dialCode ?? '',
                            countryCode: country?.code ?? '',
                            e164Sc: -1,
                            geographic: true,
                            level: -1,
                            name: country?.name ?? '',
                            example: countryExample.toString(),
                            displayName: country?.name ?? '',
                            displayNameNoCountryCode: country?.name ?? '',
                            e164Key: '',
                          );

                          /// == == == == == == == == == == == == ==

                          /// == == == CURRENCY == == ==
                          final countries = await getAllCountries();
                          final currency = countries.where((e) {
                            return e.name.toLowerCase() ==
                                controller.countryController.text.toLowerCase();
                          });

                          /// == == == == == == == == == == == == ==
                          controller.update();
                          if (Get.isRegistered<
                              BusinessDetailsPageController>()) {
                            BusinessDetailsPageController businessController =
                                Get.find();

                            businessController.phoneNumberController.text
                                        .toLowerCase() !=
                                    controller.country!.name
                                ? businessController.phoneNumberController
                                    .clear()
                                : null;

                            /// =================================
                            final currencyData = currency.toList();
                            businessController.countryCode =
                                controller.country?.countryCode ?? 'US';
                            businessController.phoneCode =
                                '${controller.country?.phoneCode ?? 1}';
                            businessController.currencyName =
                                currencyData[0].currency;
                            NumberFormat format = NumberFormat.simpleCurrency(
                              name: currencyData[0].currency,
                            );
                            businessController.currencySymbol =
                                format.currencySymbol;
                            businessController.currency = null;
                            businessController.update();
                          }
                        } catch (e) {
                          log('ERROR == $e');
                        }
                        formKey.currentState?.validate();
                      },
                      icon: Assets.icons.gps.svg(),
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
                    const Gap(10),
                    CommonButton(
                        widget: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Continue',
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
                          if (formKey.currentState!.validate()) {
                            controller.onPressContinueLocationSheet();
                          }
                        }
                        // onPressed: () {
                        //   Get.back();
                        // },
                        // onPressed: controller.goToBusinessDetailsPage,
                        ),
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
