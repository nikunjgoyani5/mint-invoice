import 'dart:convert';

import 'package:flutter_contacts/flutter_contacts.dart';

import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/search_location_model.dart';
import '../../../service/contacts/contact_utils.dart';
import '../../../theme/common_widget/common_app_dialogs.dart';
import '../../../../exports.dart';
import '../../../data/models/supplier_model.dart';
import '../../business_details_page/views/business_details_page_view.dart';
import '../../create_invoice_page/views/add_client_page_view.dart';
import '../controllers/supplier_page_controller.dart';

class CreateSupplierPageView extends StatefulWidget {
  final bool? fromAdd;
  final SupplierData? argData;
  final String? page;

  const CreateSupplierPageView(
      {super.key, this.argData, required this.fromAdd, this.page});

  @override
  State<CreateSupplierPageView> createState() => _CreateSupplierPageViewState();
}

class _CreateSupplierPageViewState extends State<CreateSupplierPageView> {
  SupplierPageController controller = Get.put(SupplierPageController());
  FocusNode supplierNameFocusNode = FocusNode();
  List<Contact> contactsList = [];

  @override
  void initState() {
    supplierNameFocusNode.requestFocus();
    if (widget.argData != null) {
      controller.setAllSupplierData(widget.argData!);
    }
    controller.page = widget.page;
    super.initState();
  }

  @override
  void dispose() {
    supplierNameFocusNode.dispose();
    controller.clearValues();
    super.dispose();
  }

  List<SearchAddress> searchedLocation = [];
  bool isLoadSearchAPI = false;
  bool isSelectedLocation = false;

  fetchSearchLocation({String value = ''}) async {
    setState(() {
      isLoadSearchAPI = true;
    });
    try {
      if (StorageService.getBusinessId() == '') return;
      SearchLocationModel? res =
          await appController.searchLocationFromAPI(value);
      searchedLocation = res?.addresses ?? [];
      isLoadSearchAPI = false;
      setState(() {});
    } on DioException catch (e) {
      log('GET ALL CLIENTS :: DIO EXCEPTION => $e');
      setState(() {
        isLoadSearchAPI = false;
      });
    } catch (e) {
      log('GET ALL CLIENTS :: ERROR => $e');
      setState(() {
        isLoadSearchAPI = false;
      });
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: Scaffold(
        appBar: AppBar(
          shape: const Border(
              bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () async {
              await adService.showInterAds(() {
                Get.back();
              }, AdsLabel.supplierIntrestitial);
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Supplier',
            style: TextStyles.semiBold(
              22.sp,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
          actions: [
            MediaQuery.of(context).viewInsets.bottom != 0
                ? TextButton(
                    onPressed: () async {
                      appController.closeKeyboard();
                      if (controller.formKey.currentState!.validate()) {
                        if (widget.argData != null) {
                          if (widget.fromAdd == true) {
                            await adService.showInterAds(() async {
                              await controller.createSupplier(pl);
                            }, AdsLabel.supplierIntrestitial);
                          } else {
                            await adService.showInterAds(() async {
                              await controller.updateSupplier(
                                  widget.argData!.id!, pl);
                            }, AdsLabel.supplierIntrestitial);
                          }
                        } else {
                          await adService.showInterAds(() async {
                            await controller.createSupplier(pl);
                          }, AdsLabel.supplierIntrestitial);
                        }
                      }
                    },
                    child: Text(
                      'Done',
                      style: TextStyles.semiBold(
                        20.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                  )
                : const SizedBox.shrink()
          ],
        ),
        bottomNavigationBar:
            GetBuilder<SupplierPageController>(builder: (ctrl) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // TutorialVideoWidget(
              //   onTap: () {},
              //   text: 'How to create Supplier in Mint Invoice App?',
              // ),
              Padding(
                padding: EdgeInsets.all(20.sp),
                child: CommonButton(
                  onPressed: () async {
                    appController.closeKeyboard();
                    if (controller.formKey.currentState!.validate()) {
                      if (widget.argData != null) {
                        if (widget.fromAdd == true) {
                          await adService.showInterAds(() async {
                            await controller.createSupplier(pl);
                          }, AdsLabel.supplierIntrestitial);
                        } else {
                          await adService.showInterAds(() async {
                            await controller.updateSupplier(
                                widget.argData!.id!, pl);
                          }, AdsLabel.supplierIntrestitial);
                        }
                      } else {
                        await adService.showInterAds(() async {
                          await controller.createSupplier(pl);
                        }, AdsLabel.supplierIntrestitial);
                      }
                    }
                  },
                  widget: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.argData != null
                            ? widget.fromAdd == true
                                ? 'Save'
                                : 'Update'
                            : 'Save',
                        style: TextStyles.semiBold(
                          20.sp,
                          fontColor: AppColors.white,
                        ),
                      ),
                      const Gap(10),
                      Assets.icons.nextArrow.svg(),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
        body: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(15.sp),
                Container(
                  // height: 42.h,
                  width: Get.size.width,
                  color: AppColors.f9f9f9,
                  child: TextButton(
                    onPressed: () async {
                      if (await FlutterContacts.requestPermission(
                          readonly: true)) {
                        contactsList = await ContactUtils.getContact();
                        if (contactsList.isNotEmpty) {
                          Get.bottomSheet(
                            ContactListBottomSheet(
                              contactsList: contactsList,
                              // selectedContact: selectedClient,
                              onContactSelected: (value) {
                                controller.selectedContactSupplier = value;
                                controller.update();
                              },
                              onTapAdd: () {
                                controller.fillSupplierDetails();
                                Get.back();
                              },
                            ),
                            isScrollControlled: true,
                          );
                        } else {
                          appController.showToast('No contacts found..');
                        }
                      } else {
                        showPermissionAlert(
                          title: 'Contact permission denied',
                          message:
                              'Your device contact permission permanently denied.\n Please turn it on manually.',
                          iconName: Assets.icons.client.svg(),
                        );
                      }
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: AppColors().dynamicThemeColor,
                          child: const Icon(
                            Icons.add,
                            color: AppColors.white,
                            size: 18,
                          ),
                        ),
                        Text(
                          'Add Contact ',
                          style: TextStyles.semiBold(16.sp),
                        ).paddingOnly(left: 5),
                      ],
                    ),
                  ),
                ),
                Gap(10.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22.sp),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Supplier Name',
                        style: TextStyles.medium(16.sp),
                      ),
                      Gap(10.sp),
                      CommonTextField(
                        hintText: 'Enter supplier name',
                        controller: controller.nameController,
                        focusNode: supplierNameFocusNode,
                        onChanged: (val) {
                          controller.update();
                        },
                        validator: (val) =>
                            controller.validator(val, 'Supplier Name'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                        inputFormatters: [appController.onlyStringTextInput],
                      ),
                      Gap(20.sp),
                      Text(
                        'Mobile Number',
                        style: TextStyles.medium(16.sp),
                      ),
                      Gap(10.sp),

                      /*CommonPhoneField(
                        hintText: 'Phone Number',
                        initialCountryCode: controller.countryCode,
                        controller: controller.mobileController,
                        onCountryChanged: (country) {
                          controller.countryCode = country.code;
                          controller.phoneCode = country.dialCode;
                          controller.maxMobileLength = country.maxLength;
                          controller.mobileController.clear();
                        },
                        validator: (val) =>
                            controller.validator(val!.number, 'Phone Number'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(
                          signed: true,
                          decimal: true,
                        ),
                      ),*/

                      // Row(
                      //   children: [
                      //     InkWell(
                      //       onTap: () {
                      //         showCountryPicker(
                      //           context: context,
                      //           searchAutofocus: true,
                      //           showPhoneCode: true,
                      //           onSelect: (Country country) {
                      //             controller.country = country;
                      //             log(controller.country.toString());
                      //             log('Country Example :- ${controller.country!.example.toString()}');
                      //             controller.selectedCountry = country.countryCode;
                      //             controller.phoneCode = country.phoneCode;
                      //             controller.mobileController.clear();
                      //             controller.update();
                      //           },
                      //         );
                      //       },
                      //       child: Container(
                      //         width: 64,
                      //         height: 60.h,
                      //         decoration: BoxDecoration(
                      //           color: AppColors.f9f9f9,
                      //           borderRadius: BorderRadius.circular(10.r),
                      //         ),
                      //         child: Center(
                      //           child: Row(
                      //             mainAxisSize: MainAxisSize.min,
                      //             children: [
                      //               Obx(() => Text(
                      //                     controller.country?.iswWorldWide == true
                      //                         ? '\uD83C\uDF0D'
                      //                         : Utils.countryCodeToEmoji(
                      //                             controller.country?.countryCode ??
                      //                                 'IN'),
                      //                     style: TextStyle(fontSize: 16.sp),
                      //                   )),
                      //                Gap(5),
                      //               Assets.icons.dropdown.svg(),
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //      Gap(5),
                      //     GetBuilder<SupplierPageController>(builder: (ctrl) {
                      //       return Expanded(
                      //         child: CommonTextField(
                      //           keyboardType: TextInputType.phone,
                      //           inputFormatters: [
                      //             FilteringTextInputFormatter.digitsOnly,
                      //             LengthLimitingTextInputFormatter(
                      //               ctrl.country?.example.length ?? 10,
                      //             ),
                      //           ],
                      //           controller: ctrl.mobileController,
                      //           hintText: S.of(context).phoneNumber,
                      //           validator: (val) =>
                      //               controller.validator(val, 'Phone Number'),
                      //           errorBorderSide:
                      //                BorderSide(color: AppColors.red),
                      //           focusedErrorBorderSide:
                      //                BorderSide(color: AppColors.red),
                      //           prefixIcon: SizedBox(
                      //             height: 18.sp,
                      //             width: 18.sp,
                      //             child: Row(
                      //               children: [
                      //                 Gap(5.w),
                      //                 Assets.icons.call.svg(
                      //                   height: 18.sp,
                      //                   width: 18.sp,
                      //                 ),
                      //                 Gap(5.w),
                      //                 Text(
                      //                   ctrl.country?.phoneCode ?? '91',
                      //                   style: TextStyles.semiBold(
                      //                     17.sp,
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         ),
                      //       );
                      //     }),
                      //   ],
                      // ),
                      CommonTextField(
                        hintText: 'Enter mobile number',
                        controller: controller.mobileController,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(
                          signed: true,
                          decimal: true,
                        ),
                      ),
                      Gap(20.sp),
                      Text(
                        'Email',
                        style: TextStyles.medium(16.sp),
                      ),
                      Gap(10.sp),
                      CommonTextField(
                        hintText: 'Enter email address',
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        onChanged: (val) {
                          controller.update();
                        },
                        validator: (val) => controller.validator(val, 'Email'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                      ),
                      Gap(20.sp),
                      (appController.selectedBusiness?.countryCode == 'IN')
                          ? Text(
                              'GST Number (Optional)',
                              style: TextStyles.medium(16.sp),
                            )
                          : Text(
                              'Tax Number (Optional)',
                              style: TextStyles.medium(16.sp),
                            ),
                      Gap(10.sp),
                      (appController.selectedBusiness?.countryCode
                                  ?.toLowerCase() ==
                              'in')
                          ? CommonTextField(
                              hintText: 'Enter GST Number',
                              controller: controller.gstNumberController,
                              keyboardType: TextInputType.name,
                              inputFormatters: [
                                UpperCaseTextFormatter(),
                                LengthLimitingTextInputFormatter(15),
                              ],
                              onChanged: (val) {
                                controller.gstValidator(val);
                                controller.update();
                              },
                              suffixIcon: SizedBox(
                                height: 16,
                                width: 16,
                                child: Center(
                                  child: GetBuilder<SupplierPageController>(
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
                              validator: (val) =>
                                  controller.validator(val, 'GST Number'),
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                            )
                          : CommonTextField(
                              hintText: 'Enter Tax Number',
                              controller: controller.gstNumberController,
                              keyboardType: TextInputType.name,
                              onChanged: (val) {
                                controller.update();
                              },
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                            ),
                      Gap(10.sp),
                      GetBuilder<SupplierPageController>(builder: (controller) {
                        return Visibility(
                          visible: !controller.isAddressShow,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                                onPressed: () {
                                  controller.isAddressShow = true;
                                  controller.update();
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: AppColors().dynamicThemeColor,
                                      size: 22.sp,
                                    ),
                                    Text(
                                      'Add address',
                                      style: TextStyles.medium(16.sp,
                                          fontColor:
                                              AppColors().dynamicThemeColor),
                                    ),
                                  ],
                                )),
                          ),
                        );
                      }),
                      GetBuilder<SupplierPageController>(builder: (controller) {
                        return Visibility(
                          visible: controller.isAddressShow,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Street Address',
                                style: TextStyles.medium(16.sp),
                              ),
                              Gap(10.sp),
                              CommonTextField(
                                hintText: 'Enter Address',
                                controller: controller.addressController,
                                keyboardType: TextInputType.streetAddress,
                                onChanged: (val) async {
                                  controller.update();
                                  isSelectedLocation = false;
                                  await fetchSearchLocation(value: val);
                                },
                              ),
                              (controller.addressController.text.isNotEmpty &&
                                      !isSelectedLocation)
                                  ? Container(
                                      margin:
                                          EdgeInsets.symmetric(vertical: 10.h),
                                      decoration: BoxDecoration(
                                          color: AppColors.f9f9f9,
                                          borderRadius:
                                              BorderRadius.circular(10.r),
                                          boxShadow: const [
                                            BoxShadow(
                                                color: AppColors.f9f9f9,
                                                spreadRadius: 2,
                                                blurRadius: 2)
                                          ]),
                                      child: Column(
                                        children: [
                                          Container(
                                            constraints: BoxConstraints(
                                                maxHeight: 210.h),
                                            child: Scrollbar(
                                              child: ListView.builder(
                                                padding: EdgeInsets.zero,
                                                shrinkWrap: true,
                                                itemCount:
                                                    searchedLocation.length,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  return InkWell(
                                                    onTap: () {
                                                      log(jsonEncode(
                                                          searchedLocation[
                                                              index]));
                                                      controller
                                                          .addressController
                                                          .text = searchedLocation[
                                                                  index]
                                                              .formattedAddress ??
                                                          '';
                                                      controller.cityController
                                                              .text =
                                                          searchedLocation[
                                                                      index]
                                                                  .city ??
                                                              '';
                                                      controller.stateController
                                                              .text =
                                                          searchedLocation[
                                                                      index]
                                                                  .state ??
                                                              searchedLocation[
                                                                      index]
                                                                  .stateCode ??
                                                              '';
                                                      controller
                                                          .postalCodeController
                                                          .text = searchedLocation[
                                                                  index]
                                                              .postalCode ??
                                                          '';
                                                      controller
                                                              .countryController
                                                              .text =
                                                          searchedLocation[
                                                                      index]
                                                                  .country ??
                                                              '';
                                                      controller.update();
                                                      setState(() {
                                                        isSelectedLocation =
                                                            true;
                                                      });
                                                      appController
                                                          .closeKeyboard();
                                                    },
                                                    child: Container(
                                                      margin:
                                                          EdgeInsets.all(2.h),
                                                      width: double.infinity,
                                                      decoration:
                                                          const BoxDecoration(
                                                              color: AppColors
                                                                  .white,
                                                              boxShadow: [
                                                            BoxShadow(
                                                                color: AppColors
                                                                    .f9f9f9,
                                                                spreadRadius: 2,
                                                                blurRadius: 2)
                                                          ]),
                                                      child: Align(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          child: Container(
                                                            height: 45,
                                                            padding:
                                                                EdgeInsets.all(
                                                                    10.sp),
                                                            child: Text(
                                                              searchedLocation[
                                                                          index]
                                                                      .formattedAddress ??
                                                                  '1233',
                                                              style: TextStyles
                                                                  .semiBold(
                                                                      16.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .black),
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
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).city,
                                          style: TextStyles.medium(16.sp),
                                        ),
                                        Gap(10.h),
                                        CommonTextField(
                                          hintText: 'Enter City',
                                          controller: controller.cityController,
                                          keyboardType:
                                              TextInputType.streetAddress,
                                          onChanged: (val) {
                                            controller.update();
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  Gap(12.sp),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          S.of(context).postalCode,
                                          style: TextStyles.medium(16.sp),
                                        ),
                                        Gap(10.sp),
                                        CommonTextField(
                                          controller:
                                              controller.postalCodeController,
                                          keyboardType: TextInputType.number,
                                          hintText: 'Zip / Pin',
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            // LengthLimitingTextInputFormatter(6),
                                          ],
                                          onChanged: (val) {
                                            controller.update();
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          S.of(context).state,
                                          style: TextStyles.medium(16.sp),
                                        ),
                                        Gap(10.sp),
                                        CommonTextField(
                                          controller:
                                              controller.stateController,
                                          keyboardType:
                                              TextInputType.streetAddress,
                                          hintText: S.of(context).state,
                                          onChanged: (val) {
                                            controller.update();
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  Gap(12.sp),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).country,
                                          style: TextStyles.medium(16.sp),
                                        ),
                                        Gap(10.h),
                                        CommonTextField(
                                          hintText: 'Enter Country',
                                          controller:
                                              controller.countryController,
                                          keyboardType:
                                              TextInputType.streetAddress,
                                          onChanged: (val) {
                                            controller.update();
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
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
                                    width: 1,
                                    color: Color(0xffD8DDE3),
                                    style: BorderStyle.solid,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ),
                              Gap(20.sp),
                            ],
                          ),
                        );
                      })
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
