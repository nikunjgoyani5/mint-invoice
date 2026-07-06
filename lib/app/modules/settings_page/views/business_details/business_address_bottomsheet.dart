part of '../settings_page_view.dart';

class BusinessAddressBottomsheet extends GetView<SettingsPageController> {
  const BusinessAddressBottomsheet({super.key});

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
                  Text(
                    'Add/Edit Business Address',
                    style:
                        TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                  ),
                  Gap(10.h),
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
                    onChanged: (val) async {
                      controller.isSelectedLocation = false;
                      await controller.fetchSearchLocation(value: val);
                      controller.update();
                    },
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red),
                  ),
                  // (controller.streetAddressController.text.isNotEmpty &&
                  //         !controller.isSelectedLocation)
                  //     ? Container(
                  //         margin: EdgeInsets.symmetric(vertical: 10.h),
                  //         decoration: BoxDecoration(
                  //             color: AppColors.f9f9f9,
                  //             borderRadius: BorderRadius.circular(10.r),
                  //             boxShadow: const [
                  //               BoxShadow(
                  //                   color: AppColors.f9f9f9,
                  //                   spreadRadius: 2,
                  //                   blurRadius: 2)
                  //             ]),
                  //         child: Column(
                  //           children: [
                  //             Container(
                  //               constraints: BoxConstraints(maxHeight: 210.h),
                  //               child: Scrollbar(
                  //                 child: ListView.builder(
                  //                   padding: EdgeInsets.zero,
                  //                   shrinkWrap: true,
                  //                   itemCount:
                  //                       controller.searchedLocation.length,
                  //                   itemBuilder:
                  //                       (BuildContext context, int index) {
                  //                     return InkWell(
                  //                       onTap: () {
                  //                         log(jsonEncode(controller
                  //                             .searchedLocation[index]));
                  //                         controller.streetAddressController
                  //                             .text = controller
                  //                                 .searchedLocation[index]
                  //                                 .formattedAddress ??
                  //                             '';
                  //                         controller.cityController.text =
                  //                             controller.searchedLocation[index]
                  //                                     .city ??
                  //                                 '';
                  //                         controller.stateController.text =
                  //                             controller.searchedLocation[index]
                  //                                     .state ??
                  //                                 controller
                  //                                     .searchedLocation[index]
                  //                                     .stateCode ??
                  //                                 '';
                  //                         controller.postalCodeController.text =
                  //                             controller.searchedLocation[index]
                  //                                     .postalCode ??
                  //                                 '';
                  //                         controller.countryController.text =
                  //                             controller.searchedLocation[index]
                  //                                     .country ??
                  //                                 '';
                  //                         controller.isSelectedLocation = true;
                  //                         controller.update();
                  //                         appController.closeKeyboard();
                  //                       },
                  //                       child: Container(
                  //                         margin: EdgeInsets.all(2.h),
                  //                         width: double.infinity,
                  //                         decoration: const BoxDecoration(
                  //                             color: AppColors.white,
                  //                             boxShadow: [
                  //                               BoxShadow(
                  //                                   color: AppColors.f9f9f9,
                  //                                   spreadRadius: 2,
                  //                                   blurRadius: 2)
                  //                             ]),
                  //                         child: Align(
                  //                             alignment: Alignment.centerLeft,
                  //                             child: Container(
                  //                               height: 45,
                  //                               padding: EdgeInsets.all(10.sp),
                  //                               child: Text(
                  //                                 appController
                  //                                         .searchedLocation[
                  //                                             index]
                  //                                         .formattedAddress ??
                  //                                     '',
                  //                                 style: TextStyles.semiBold(
                  //                                     16.sp,
                  //                                     fontColor:
                  //                                         AppColors.black),
                  //                               ),
                  //                             )),
                  //                       ),
                  //                     );
                  //                   },
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       )
                  //     : const SizedBox.shrink(),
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
                              validator: (p0) {
                                if (p0 == null || p0.isEmpty) {
                                  return S.of(context).pleaseEnterACity;
                                }
                                return null;
                              },
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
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
                              hintText: S.of(context).postalCode395006,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                signed: true,
                                decimal: true,
                              ),
                              inputFormatters: [
                                appController.stringAndDigitTextFormat
                              ],
                              validator: (p0) {
                                if (p0 == null || p0.isEmpty) {
                                  return S.of(context).pleaseEnterAPostalCode;
                                }
                                return null;
                              },
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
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
                              validator: (p0) {
                                if (p0 == null || p0.isEmpty) {
                                  return S.of(context).pleaseEnterAState;
                                }
                                return null;
                              },
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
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
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Gap(20.sp),
                  OutlinedButton.icon(
                    onPressed: () {
                      controller.fetchLocation(pl);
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
                  Gap(20.sp),
                  CommonButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          controller.onPressedDoneBusinessAddress(pl);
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
                  Gap(20.h)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
