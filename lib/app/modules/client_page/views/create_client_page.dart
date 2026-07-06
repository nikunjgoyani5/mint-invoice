import 'dart:convert';
import 'package:flutter_contacts/flutter_contacts.dart';

import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/search_location_model.dart';
import '../../../service/contacts/contact_utils.dart';
import '../../../theme/common_widget/common_app_dialogs.dart';

import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../utils/firebase_events.dart';
import '../../business_details_page/views/business_details_page_view.dart';
import '../../create_invoice_page/views/add_client_page_view.dart';
import '../controllers/client_page_controller.dart';
import '../../../../exports.dart';

class CreateClientPageView extends StatefulWidget {
  final BusinessClient? argData;
  final bool isFromDetail;

  const CreateClientPageView(
      {super.key, this.argData, this.isFromDetail = false});

  @override
  State<CreateClientPageView> createState() => _CreateClientPageViewState();
}

class _CreateClientPageViewState extends State<CreateClientPageView> {
  ClientPageController controller = Get.find();
  ScrollController scrollController = ScrollController();
  FocusNode clientNameFocusNode = FocusNode();
  List<Contact> contactsList = [];
  Contact? selectedClient;

  @override
  void initState() {
    clientNameFocusNode.requestFocus();
    if (widget.argData != null) {
      controller.setAllClientData(widget.argData!);
    }
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.initState();
  }

  @override
  void dispose() {
    clientNameFocusNode.dispose();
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
              }, AdsLabel.clientIntrestitial);
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Client',
            style: TextStyles.semiBold(
              20.spMax,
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
                          await adService.showInterAds(() async {
                            await controller.updateClient(
                                widget.argData!.id!, pl,
                                isFromDetail: widget.isFromDetail);
                          }, AdsLabel.clientIntrestitial);
                        } else {
                          await adService.showInterAds(() async {
                            await controller.createClient(pl);
                          }, AdsLabel.clientIntrestitial);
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
        bottomNavigationBar: GetBuilder<ClientPageController>(builder: (ctrl) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // TutorialVideoWidget(
              //   onTap: () {},
              //   text: 'How to create Client in Mint Invoice App?',
              // ),
              Padding(
                padding: EdgeInsets.all(20.sp),
                child: CommonButton(
                  onPressed: () async {
                    FirebaseEvents.setFirebaseEvent(
                        'create_client_save_event', {});
                    appController.closeKeyboard();
                    if (controller.formKey.currentState!.validate()) {
                      if (widget.argData != null) {
                        await adService.showInterAds(() async {
                          await controller.updateClient(widget.argData!.id!, pl,
                              isFromDetail: widget.isFromDetail);
                        }, AdsLabel.clientIntrestitial);
                      } else {
                        await adService.showInterAds(() async {
                          await controller.createClient(pl);
                        }, AdsLabel.clientIntrestitial);
                      }
                    }
                  },
                  widget: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.argData != null ? 'Update' : 'Save',
                        style: TextStyles.semiBold(
                          18,
                          fontColor: AppColors.white,
                        ),
                      ),
                      // const Gap(10),
                      // Assets.icons.nextArrow.svg(),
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
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(15.sp),
                Container(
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
                              selectedContact: selectedClient,
                              onContactSelected: (value) {
                                controller.selectedContactClient = value;
                                controller.update();
                              },
                              onTapAdd: () {
                                controller.fillClientDetails();
                                Get.back();
                              },
                            ),
                            isScrollControlled: true,
                          );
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
                Gap(12.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Client Name',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(10.sp),
                      CommonTextField(
                        hintText: 'Enter client name',
                        controller: controller.nameController,
                        focusNode: clientNameFocusNode,
                        onChanged: (val) {
                          controller.update();
                        },
                        validator: (val) =>
                            controller.validator(val, 'Client Name'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                        inputFormatters: [appController.onlyStringTextInput],
                      ),
                      Gap(20.sp),
                      Text(
                        'Mobile Number',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(10.sp),
                      CommonTextField(
                        hintText: 'Enter Mobile Number',
                        controller: controller.mobileController,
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
                      /*GetBuilder<ClientPageController>(builder: (ctrl) {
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
                                    controller.country = country;
                                    controller.countryCode =
                                        country.countryCode;
                                    controller.phoneCode = country.phoneCode;
                                    controller.mobileController.clear();
                                  },
                                );
                              },
                              child: Container(
                                width: 64.w,
                                height: 64.h,
                                decoration: BoxDecoration(
                                  color: AppColors.f9f9f9,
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
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(
                                      controller.country?.example.length ?? 10),
                                ],
                                controller: controller.mobileController,
                                hintText: S.of(context).phoneNumber,
                                prefixIcon: SizedBox(
                                  height: 18.sp,
                                  width: 18.sp,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '+${controller.phoneCode ?? 1}',
                                        style: TextStyles.semiBold(
                                          17.sp,
                                        ),
                                      ),
                                    ],
                                  ),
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
                      }),*/
                      /*CommonPhoneField(
                        hintText: 'Mobile Number',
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
                          LengthLimitingTextInputFormatter(
                            controller.maxMobileLength,
                          ),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(
                          signed: true,
                          decimal: true,
                        ),
                      ),*/
                      Gap(20.sp),
                      Text(
                        'Email',
                        style: TextStyles.semiBold(16.sp),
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
                      Text(
                        'GST Number (Optional)',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(10.sp),
                      CommonTextField(
                        hintText: 'Enter GSt number',
                        controller: controller.gstNumberController,
                        keyboardType: TextInputType.name,
                        onChanged: (val) {
                          controller.gstValidator(val);
                          controller.update();
                        },
                        suffixIcon: SizedBox(
                          height: 16,
                          width: 16,
                          child: Center(
                            child: GetBuilder<ClientPageController>(
                                builder: (ctrl) {
                              if (controller.gstNumberIsValid) {
                                return Assets.icons.checked.svg(
                                  height: 16,
                                  width: 16,
                                );
                              } else if (controller
                                          .gstNumberController.text.length ==
                                      15 &&
                                  controller.gstNumberIsValid == false) {
                                return IconButton(
                                  onPressed: () {
                                    controller.gstNumberController.clear();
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
                        inputFormatters: [
                          appController.stringAndDigitTextFormat,
                          UpperCaseTextFormatter(),
                          LengthLimitingTextInputFormatter(15),
                        ],
                        validator: (val) =>
                            controller.validator(val, 'GST Number'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                      ),
                      Gap(20.sp),
                      GetBuilder<ClientPageController>(builder: (controller) {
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
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: AppColors().dynamicThemeColor,
                                      size: 22.sp,
                                    ),
                                    Text(
                                      'Add Address',
                                      style: TextStyles.medium(16.sp,
                                          fontColor:
                                              AppColors().dynamicThemeColor),
                                    ),
                                  ],
                                )),
                          ),
                        );
                      }),
                      GetBuilder<ClientPageController>(builder: (controller) {
                        return Visibility(
                          visible: controller.isAddressShow,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(20.sp),
                              Text(
                                'Street Address',
                                style: TextStyles.semiBold(16.sp),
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
                                          style: TextStyles.semiBold(16.sp),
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
                                          style: TextStyles.semiBold(16.sp),
                                        ),
                                        Gap(10.sp),
                                        CommonTextField(
                                          controller:
                                              controller.postalCodeController,
                                          keyboardType: const TextInputType
                                              .numberWithOptions(
                                            signed: true,
                                            decimal: true,
                                          ),
                                          inputFormatters: [
                                            appController
                                                .stringAndDigitTextFormat,
                                            // LengthLimitingTextInputFormatter(6),
                                          ],
                                          hintText: 'Zip / Pin',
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
                                          style: TextStyles.semiBold(16.sp),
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
                                          style: TextStyles.semiBold(16.sp),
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
                                onPressed: () async {
                                  await controller.fetchLocation(pl);
                                },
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
