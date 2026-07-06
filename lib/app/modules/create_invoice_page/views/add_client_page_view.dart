import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:intl_phone_field/countries.dart' as cs;
import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/repositories/clients_repository.dart';
import '../../../service/contacts/contact_utils.dart';
import '../../../theme/common_widget/common_app_dialogs.dart';
import '../../create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../controllers/create_invoice_page_controller.dart';

class AddClientPageView extends StatefulWidget {
  final String page;

  const AddClientPageView({super.key, required this.page});

  @override
  State<AddClientPageView> createState() => _AddClientPageViewState();
}

class _AddClientPageViewState extends State<AddClientPageView> {
  FocusNode clientNameFocusNode = FocusNode();
  bool isAddressShow = false;
  List<Contact> contactsList = [];
  Contact? selectedClient;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController gstNumberController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  Country? selectedCountry;
  String selectedCountryCode =
      appController.selectedBusiness?.countryCode ?? 'US';
  String phoneCode = appController.country?.phoneCode ?? '1';
  ScrollController scrollController = ScrollController();
  cs.Country? country;

  initCountry() {
    for (var element in allCountries) {
      if (element.code.toLowerCase() == selectedCountryCode.toLowerCase()) {
        country = element;
      }
    }
    phoneCode = country?.dialCode ?? '';
  }

  @override
  void initState() {
    clientNameFocusNode.requestFocus();
    initCountry();
    initController();
    super.initState();
  }

  late CreateInvoicePageController invoicePageController;
  late CreateEstimatePageController estimatePageController;
  late CreateDeliveryNotePageController deliveryNoteController;

  initController() {
    log('ADD CLIENT == PAGE ##### ${widget.page}');
    if (widget.page == 'Invoice') {
      invoicePageController = Get.find<CreateInvoicePageController>();
    } else if (widget.page == 'Estimate') {
      estimatePageController = Get.find<CreateEstimatePageController>();
    } else if (widget.page == 'Delivery') {
      deliveryNoteController = Get.find<CreateDeliveryNotePageController>();
    }
  }

  onContactSelect() {
    try {
      nameController.text = selectedClient?.displayName ?? '';
      if (selectedClient?.phones.isNotEmpty ?? false) {
        phoneNumberController.text =
            selectedClient?.phones[0].number.trim() ?? '';
      } else {
        phoneNumberController.text = ''; // Default value or handle accordingly
      }
      if (selectedClient?.emails.isNotEmpty ?? false) {
        emailController.text = selectedClient?.emails[0].address ?? '';
      } else {
        emailController.text = ''; // Default value or handle accordingly
      }
      setState(() {});
    } catch (e) {
      log('ON CONTACT SELECT == ERROR == $e');
    }
  }

  createClient(ProgressLoader pl) async {
    await pl.show();
    try {
      await ClientsRepository.createClient(
        clientList: [
          ClientRequestModel(
            address: ClienttAddress(
              street: (streetAddressController.text.isEmpty)
                  ? null
                  : streetAddressController.text,
              city: cityController.text.isEmpty ? null : cityController.text,
              state: stateController.text.isEmpty ? null : stateController.text,
              postalCode: postalCodeController.text.isEmpty
                  ? null
                  : postalCodeController.text,
              country: countryController.text.isEmpty
                  ? null
                  : countryController.text,
              // geo: Geo(
              //   lat: '0',
              //   long: '0',
              // ),
            ),
            gstNumber: gstNumberController.text.isNotEmpty
                ? gstNumberController.text
                : null,
            business: appController.selectedBusiness?.id,
            email: emailController.text.isEmpty ? null : emailController.text,
            name: nameController.text,
            countryCode: selectedCountryCode,
            phoneCode: '${selectedCountry?.phoneCode ?? 91}',
            mobileNumber: phoneNumberController.text.isEmpty
                ? null
                : phoneNumberController.text,
          )
        ],
        businessId: appController.selectedBusiness?.id ?? '',
      );
      await appController.getAllClientsOfCurrentBusiness();
      selectClient();
      await pl.hide();
      setState(() {});
      Get.back();
      Get.back();
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE CLIENT == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('CREATE CLIENT == ERROR == $e');
    }
  }

  selectClient() {
    try {
      if (widget.page == 'Invoice') {
        invoicePageController.selectedClientId =
            appController.businessClients.first.id;
        invoicePageController.clientNameController.text =
            appController.businessClients.first.name ?? '';
        invoicePageController.update();
      } else if (widget.page == 'Estimate') {
        estimatePageController.selectedClientId =
            appController.businessClients.first.id;
        estimatePageController.clientNameController.text =
            appController.businessClients.first.name ?? '';
        estimatePageController.update();
      } else if (widget.page == 'Delivery') {
        deliveryNoteController.selectedClientId =
            appController.businessClients.first.id;
        deliveryNoteController.clientNameController.text =
            appController.businessClients.first.name ?? '';
        deliveryNoteController.update();
      }
    } catch (e) {
      log('SELECT CLIENT ');
    }
  }

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  fetchLocation(ProgressLoader pl) async {
    appController.closeKeyboard();
    await pl.show();
    try {
      PermissionStatus status = await checkLocationPermission();
      log('LOCATION PERMISSION ##### $status');
      if (status.isGranted) {
        await getCurrentLocation();
        await pl.hide();
      } else if (status.isPermanentlyDenied) {
        await pl.hide();
        showPermissionAlert(
          title: 'Location  permission',
          message:
              'To use this functionality, Can you allow us the location permission on this device?',
          iconName: Assets.icons.icLocationPermission.svg(),
        );
      } else {
        PermissionStatus pStatus = await checkLocationPermission();
        if (pStatus.isGranted) {
          await getCurrentLocation();
          await pl.hide();
        } else {
          await pl.hide();
        }
      }
    } catch (e) {
      await pl.hide();
      log('FETCH LOCATION == ERROR == $e');
    }
  }

  Future<PermissionStatus> checkLocationPermission() async {
    PermissionStatus status = await Permission.location.request();
    return status;
  }

  getCurrentLocation() async {
    if (await Geolocator.isLocationServiceEnabled()) {
      position = await LocationService.getCurrentPosition();
      await LocationService.decodeLocation();
      countryController.text = LocationService.placemark?.country ?? '';
      stateController.text =
          LocationService.placemark?.administrativeArea ?? '';
      cityController.text = LocationService.placemark?.locality ?? '';
      postalCodeController.text = LocationService.placemark?.postalCode ?? '';
      streetAddressController.text = [
        LocationService.placemark?.name ?? '',
        LocationService.placemark?.street ?? '',
        LocationService.placemark?.thoroughfare ?? ''
      ].join(', ');
    } else {
      await Geolocator.openLocationSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GestureDetector(
      onTap: () {
        appController.closeKeyboard();
      },
      child: Scaffold(
        bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(20.sp, 0, 20.sp, 20.sp),
          child: CommonButton(
            widget: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Save',
                  style: TextStyles.semiBold(
                    20.sp,
                    fontColor: AppColors.white,
                  ),
                ),
                Gap(10.w),
                Assets.icons.nextArrow.svg(),
              ],
            ),
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                await createClient(pl);
              }
            },
          ),
        ),
        appBar: AppBar(
          shape: const Border(
              bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
          scrolledUnderElevation: 0,
          title: Text(
            'Add Client',
            style: TextStyles.bold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          actions: [
            (MediaQuery.of(context).viewInsets.bottom != 0)
                ? TextButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await createClient(pl);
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
                : const SizedBox.shrink(),
          ],
        ),
        body: Form(
          key: formKey,
          child: ListView(
            controller: scrollController,
            children: [
              Gap(20.h),
              Container(
                height: 60.h,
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
                              selectedClient = value;
                              onContactSelect();
                            },
                            onTapAdd: () {
                              onContactSelect();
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
                      Assets.icons.addFill.svg(
                        height: 20.h,
                        width: 20.w,
                      ),
                      Text(
                        'Add Contact ',
                        style: TextStyles.bold(16.sp),
                      ).paddingOnly(left: 8),
                    ],
                  ),
                ),
              ),
              Gap(12.sp),
              Text(
                'Client Name',
                style: TextStyles.bold(16.sp),
              ).paddingSymmetric(horizontal: 20.w),
              Gap(12.sp),
              CommonTextField(
                controller: nameController,
                focusNode: clientNameFocusNode,
                hintText: 'Enter client name',
                inputFormatters: [appController.onlyStringTextInput],
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Client Name is Required';
                  }
                  return null;
                },
                errorBorderSide: const BorderSide(color: AppColors.red),
                focusedErrorBorderSide: const BorderSide(color: AppColors.red),
              ).paddingSymmetric(horizontal: 20.w),
              Gap(20.sp),
              Text(
                S.of(context).emailAddress,
                style: TextStyles.bold(16.sp),
              ).paddingSymmetric(horizontal: 20.w),
              Gap(10.sp),
              CommonTextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                hintText: S.of(context).emailAddress,
                validator: (p0) {
                  if (p0!.isNotEmpty && p0.isEmail == false) {
                    return S.of(context).pleaseEnterAValidEmail;
                  }
                  return null;
                },
              ).paddingSymmetric(horizontal: 20.w),
              Gap(20.sp),
              Text(
                S.of(context).phoneNumber,
                style: TextStyles.bold(16.sp),
              ).paddingSymmetric(horizontal: 20.w),
              Gap(10.sp),
              Row(
                children: [
                  /* InkWell(
                    onTap: () {
                      showCountryPicker(
                        context: context,
                        searchAutofocus: true,
                        showPhoneCode: true,
                        onSelect: (Country country) {
                          selectedCountry = country;
                          selectedCountryCode = country.countryCode;
                          phoneCode = country.phoneCode;
                          phoneNumberController.clear();
                          setState(() {});
                        },
                      );
                    },
                    child: Container(
                      width: 64,
                      height: 60.h,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(
                          color: const Color(0xffD8DDE3),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              selectedCountry?.iswWorldWide == true
                                  ? '\uD83C\uDF0D'
                                  : Utils.countryCodeToEmoji(
                                      selectedCountry?.countryCode ??
                                          selectedCountryCode,
                                    ),
                              style: TextStyle(fontSize: 16.sp),
                            ),
                            const Gap(5),
                            Assets.icons.dropdown.svg(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Gap(5),*/
                  Expanded(
                    child: CommonTextField(
                      keyboardType: const TextInputType.numberWithOptions(
                        signed: true,
                        decimal: true,
                      ),
                      inputFormatters: [
                        appController.digitWithoutPoint,
                        LengthLimitingTextInputFormatter(
                          (selectedCountry?.example.length ??
                                      appController.country?.example.length ??
                                      10) >
                                  0
                              ? (selectedCountry?.example.length ??
                                  appController.country?.example.length ??
                                  10)
                              : 10,
                        ),
                      ],
                      controller: phoneNumberController,
                      hintText: S.of(context).phoneNumber,
                      /*prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Gap(5.w),
                          Assets.icons.call.svg(
                            height: 18.sp,
                            width: 18.sp,
                          ),
                          Gap(5.w),
                          Text(
                            selectedCountry?.phoneCode ?? phoneCode,
                            style: TextStyles.semiBold(
                              17.sp,
                            ),
                          ),
                          Gap(5.w),
                        ],
                      ),*/
                    ),
                  )
                ],
              ).paddingSymmetric(horizontal: 20.w),
              Gap(10.sp),
              Visibility(
                visible: !isAddressShow,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                      onPressed: () {
                        isAddressShow = true;
                        setState(() {});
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
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                        ],
                      )),
                ),
              ).paddingSymmetric(horizontal: 20.w),
              Visibility(
                visible: isAddressShow,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).streetAddress,
                        style: TextStyles.bold(16.sp),
                      ),
                      Gap(10.sp),
                      CommonTextField(
                        controller: streetAddressController,
                        keyboardType: TextInputType.streetAddress,
                        hintText: S.of(context).streetAddress,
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
                                  controller: cityController,
                                  keyboardType: TextInputType.streetAddress,
                                  hintText: S.of(context).city,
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
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    signed: true,
                                    decimal: true,
                                  ),
                                  inputFormatters: [
                                    appController.stringAndDigitTextFormat,
                                    // LengthLimitingTextInputFormatter(6),
                                  ],
                                  maxLength: 6,
                                  controller: postalCodeController,
                                  hintText: 'Zip / Pin',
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
                                  controller: stateController,
                                  keyboardType: TextInputType.streetAddress,
                                  hintText: S.of(context).state,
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
                                  controller: countryController,
                                  keyboardType: TextInputType.streetAddress,
                                  hintText: S.of(context).country,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Gap(15.sp),
                      OutlinedButton.icon(
                        onPressed: () async {
                          await fetchLocation(pl);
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
                            color: AppColors.f5f5f5,
                            width: 1,
                            style: BorderStyle.solid,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                      ),
                      Gap(15.h),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ContactListBottomSheet extends StatefulWidget {
  final List<Contact> contactsList;
  final Contact? selectedContact;
  final Function(Contact) onContactSelected;
  final Function onTapAdd;

  const ContactListBottomSheet({
    super.key,
    required this.contactsList,
    this.selectedContact,
    required this.onContactSelected,
    required this.onTapAdd,
  });

  @override
  State<ContactListBottomSheet> createState() => _ContactListBottomSheetState();
}

class _ContactListBottomSheetState extends State<ContactListBottomSheet> {
  Contact? selectedClient;
  List<Contact> searchContactList = [];
  TextEditingController searchController = TextEditingController();
  bool noResultFound = false;

  getAllContacts() async {
    setState(() {
      searchContactList = widget.contactsList;
    });
  }

  @override
  void initState() {
    getAllContacts();
    super.initState();
  }

  void searchUnit(String searchText) {
    try {
      List<Contact> results = [];
      if (searchText.isEmpty) {
        results = widget.contactsList;
        noResultFound = false;
      } else {
        results = widget.contactsList.where((ele) {
          return ('${ele.name.first} ${ele.name.last}')
              .toLowerCase()
              .contains(searchText.toLowerCase());
        }).toList();
        // ✅ Check if no results were found
        if (results.isEmpty) {
          noResultFound = true;
        } else {
          noResultFound = false;
        }
      }

      searchContactList = results;
      setState(() {});
    } catch (e) {
      log('SEARCH Unit :: ERROR => $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: Padding(
        padding: EdgeInsets.only(
            top: (MediaQuery.of(context).viewInsets.bottom != 0) ? 50 : 0),
        child: CommonBottomSheet(
          height: MediaQuery.of(context).size.height - 50,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonTextField(
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: AppColors.grey929da9,
                        size: 25.sp,
                      ),
                      onChanged: (newVal) async {
                        searchUnit(newVal);
                        setState(() {});
                      },
                      fillColor: AppColors.white,
                      hintText: 'Search Contact',
                      controller: searchController)
                  .paddingSymmetric(horizontal: 10),
              (!noResultFound)
                  ? Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.only(
                            top: 10, bottom: 10, right: 10),
                        itemCount: searchContactList.length,
                        itemBuilder: (context, index) {
                          return RadioListTile<Contact>(
                            value: searchContactList[index],
                            groupValue: selectedClient,
                            activeColor: AppColors.green,
                            visualDensity: VisualDensity.compact,
                            contentPadding: EdgeInsets.only(left: 10.w),
                            onChanged: (value) {
                              if (value != null) {
                                selectedClient = value;
                                setState(() {});
                                widget.onContactSelected(value);
                                appController.closeKeyboard();
                                widget.onTapAdd.call();
                              }
                            },
                            title: Column(
                              children: [
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.only(
                                      top: 10, bottom: 10, right: 10),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: ListTile(
                                      visualDensity: VisualDensity.compact,
                                      minTileHeight: 40,
                                      minVerticalPadding: 0.0,
                                      minLeadingWidth: 0,
                                      contentPadding: EdgeInsets.zero,
                                      leading: CircleAvatar(
                                        radius: 25.r,
                                        backgroundColor: getRandomColor(),
                                        child: Text(
                                          appController.getFirstLetter(
                                            '${searchContactList[index].name.first} ${searchContactList[index].name.last}',
                                          ),
                                          style: TextStyles.bold(
                                            16.sp,
                                            fontColor: AppColors.white,
                                          ),
                                        ),
                                        // child: Assets.icons.person
                                        //     .svg(height: 20, width: 20),
                                      ),
                                      title: Text(
                                        '${searchContactList[index].name.first} ${searchContactList[index].name.last}',
                                        style: TextStyles.medium(
                                          18.sp,
                                          fontColor: AppColors.black,
                                        ),
                                      ),
                                      subtitle: Text(
                                        searchContactList[index]
                                            .phones[0]
                                            .number,
                                        style: TextStyles.medium(
                                          14.sp,
                                          fontColor: AppColors.grey929da9,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    )
                  : const Expanded(
                      child: Center(
                        child: Text(
                          'No search result found',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
              // : Expanded(
              //     child: ListView.separated(
              //       padding: const EdgeInsets.only(top: 10, bottom: 10),
              //       separatorBuilder: (BuildContext context, int index) {
              //         return Divider(
              //           height: 1.sp,
              //           endIndent: 0,
              //           indent: 0,
              //           color: AppColors.f1f1f1,
              //         );
              //       },
              //       itemCount: widget.contactsList.length,
              //       itemBuilder: (context, index) {
              //         return RadioListTile<Contact>(
              //           value: widget.contactsList[index],
              //           groupValue: selectedClient,
              //           activeColor: AppColors.green,
              //           visualDensity: VisualDensity.compact,
              //           contentPadding: EdgeInsets.only(left: 10.w),
              //           onChanged: (value) {
              //             if (value != null) {
              //               selectedClient = value;
              //               setState(() {});
              //               widget.onContactSelected(value);
              //               appController.closeKeyboard();
              //               widget.onTapAdd.call();
              //               // Get.back();
              //             }
              //           },
              //           shape: const Border(
              //               bottom: BorderSide(
              //             color: AppColors.grey929da9,
              //             width: 3,
              //           )),
              //           title: Column(
              //             children: [
              //               Container(
              //                 width: double.infinity,
              //                 padding: const EdgeInsets.only(
              //                     top: 10, bottom: 10, right: 10),
              //                 child: Align(
              //                   alignment: Alignment.centerLeft,
              //                   child: ListTile(
              //                     visualDensity: VisualDensity.compact,
              //                     minTileHeight: 40,
              //                     minVerticalPadding: 0.0,
              //                     minLeadingWidth: 0,
              //                     contentPadding: EdgeInsets.zero,
              //                     leading: CircleAvatar(
              //                       radius: 25.r,
              //                       backgroundColor: getRandomColor(),
              //                       child: Text(
              //                         appController.getFirstLetter(
              //                           '${widget.contactsList[index].name.first} ${widget.contactsList[index].name.last}',
              //                         ),
              //                         style: TextStyles.bold(
              //                           16.sp,
              //                           fontColor: AppColors.white,
              //                         ),
              //                       ),
              //                       // child: Assets.icons.person
              //                       //     .svg(height: 20, width: 20),
              //                     ),
              //                     title: Text(
              //                       '${widget.contactsList[index].name.first} ${widget.contactsList[index].name.last}',
              //                       style: TextStyles.medium(
              //                         18.sp,
              //                         fontColor: AppColors.black,
              //                       ),
              //                     ),
              //                     subtitle: Text(
              //                       widget.contactsList[index].phones
              //                               .isNotEmpty
              //                           ? widget.contactsList[index]
              //                               .phones[0].number
              //                           : '',
              //                       style: TextStyles.medium(
              //                         14.sp,
              //                         fontColor: AppColors.grey929da9,
              //                       ),
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             ],
              //           ),
              //         );
              //       },
              //     ),
              //   ),
            ],
          ),
        ),
      ),
    );
  }
}
