import 'dart:io';
import 'dart:ui' as ui;
import 'package:intl_phone_field/countries.dart' as cs;
import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/request/business_details_request_model.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/location_bottomsheet.dart';
import '../../../utils/firebase_events.dart';
import '../../home_page/controllers/home_page_controller.dart';

part 'business_enums.dart';

class BusinessDetailsPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController businessNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  final TextEditingController gstNumberController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();
  final TextEditingController faxNumberController = TextEditingController();
  final TextEditingController employeeStrengthController =
      TextEditingController();
  final TextEditingController taxIdController = TextEditingController();
  final TextEditingController tinNumberController = TextEditingController();
  final TextEditingController fssaiNumberController = TextEditingController();
  final TextEditingController photoController = TextEditingController();

  FocusNode businessNameFocusNode = FocusNode();
  String? pickedFilePath;

  // for Country Pick
  // final _country = Rx<Country?>(null);
  // Country? get country => _country.value;
  // set country(Country? value) => _country.value = value;

  final _isDropDown = false.obs;

  bool get isDropDown => _isDropDown.value;

  set isDropDown(bool value) => _isDropDown.value = value;

  // final _selectedCountry = 'IN'.obs;
  // String get selectedCountry => _selectedCountry.value;
  // set selectedCountry(String value) => _selectedCountry.value = value;

  final _selectedRevenueValue = 'Select Revenue'.obs;

  String get selectedRevenueValue => _selectedRevenueValue.value;

  set selectedRevenueValue(String value) => _selectedRevenueValue.value = value;

  // for Currency Pick
  final _currency = Rx<Currency?>(null);

  Currency? get currency => _currency.value;

  set currency(Currency? value) => _currency.value = value;

  String? currencyName;
  String? currencySymbol;

  final _gstNumberIsValid = false.obs;

  bool get gstNumberIsValid => _gstNumberIsValid.value;

  set gstNumberIsValid(bool value) => _gstNumberIsValid.value = value;

  final _step = 1.obs;

  int get step => _step.value;

  set step(int value) => _step.value = value;

  final _businessSize = BusinessSize.one.obs;

  BusinessSize get businessSize => _businessSize.value;

  set businessSize(BusinessSize value) => _businessSize.value = value;

  final _businessRevenue = BusinessRevenue.br50.obs;

  BusinessRevenue get businessRevenue => _businessRevenue.value;

  set businessRevenue(BusinessRevenue value) => _businessRevenue.value = value;

  final _selectedInvoiceTemplateID = ''.obs;

  String get selectedInvoiceTemplateID => _selectedInvoiceTemplateID.value;

  set selectedInvoiceTemplateID(String value) =>
      _selectedInvoiceTemplateID.value = value;

  final _logoPath = Rx<String?>(null);

  String? get logoPath => _logoPath.value;

  set logoPath(String? value) => _logoPath.value = value;

  final _invoiceTemplatesImages = <TemplateImage>[].obs;

  List<TemplateImage> get invoiceTemplatesImages => _invoiceTemplatesImages;

  set invoiceTemplatesImages(List<TemplateImage> value) =>
      _invoiceTemplatesImages.value = value;

  ScrollController scrollController = ScrollController();

  String? screen = Get.arguments;

  @override
  Future<void> onInit() async {
    FirebaseEvents.setFirebaseEvent('Business_Details_Screen', {});
    await appTrackPermission();
    if (StorageService.getEmail() != null) {
      emailController.setText(StorageService.getEmail() ?? '');
    }
    appController.clearAddressControllers();
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light));

    // scrollController.addListener(
    //   () {
    //     appController.closeKeyboard();
    //   },
    // );

    /// THIS IS FOR NULL OF PONE NUMBER
    // if (appController.user?.mobileNumber != null) {
    //   phoneNumberController =
    //       TextEditingController(text: '${appController.user!.mobileNumber}');
    // }
    // emailController =
    //     TextEditingController(text: appController.user?.email ?? '');

    super.onInit();
  }

  @override
  void onReady() async {
    /// ##### FETCH DEVICE'S COUNTRY & SET IT DEFAULT #####
    ui.Locale deviceLocale = ui.window.locale;
    String deviceCountryCode = deviceLocale.countryCode ?? 'US';

    cs.Country? tCountry;

    for (cs.Country element in allCountries) {
      if (element.code.toLowerCase() == deviceCountryCode.toLowerCase()) {
        tCountry = element;
      }
    }
    countryCode = deviceCountryCode;
    appController.countryController.text = tCountry?.name ?? '';

    /// ##### SET COUNTRY WISE CURRENCY #####

    /*cs.Country allCountry = allCountries.firstWhere((c) {
      return c.name.toLowerCase() ==
          appController.countryController.text.toLowerCase();
    });*/
    String tempExample = '1234567890';
    int tempLength = tCountry?.maxLength ?? 0;
    StringBuffer countryExample = StringBuffer();
    for (int i = 0; i < tempLength; i++) {
      countryExample.write(tempExample[i % tempExample.length]);
    }
    appController.country = Country(
      phoneCode: tCountry?.dialCode ?? '',
      countryCode: tCountry?.code ?? '',
      e164Sc: -1,
      geographic: true,
      level: -1,
      name: tCountry?.name ?? '',
      example: countryExample.toString(),
      displayName: tCountry?.name ?? '',
      displayNameNoCountryCode: tCountry?.name ?? '',
      e164Key: '',
    );

    /// ##### SET COUNTRY WISE CURRENCY #####
    final countries = await getAllCountries();
    final businessCurrency = countries.where((e) {
      return e.name.toLowerCase() ==
          appController.countryController.text.toLowerCase();
    });
    final currencyData = businessCurrency.toList();
    NumberFormat format = NumberFormat.simpleCurrency(
      name: currencyData[0].currency,
    );
    currencyName = currencyData[0].currency;
    currencySymbol = format.currencySymbol;
    currency = null;
    await Get.bottomSheet(
      const LocationBottomsheet(),
      isScrollControlled: true,
    );
    update();
    super.onReady();
  }

  @override
  void onClose() {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarIconBrightness: Brightness.dark));
    super.onClose();
  }

  openLocationSheet() async {
    await Get.bottomSheet(
      const LocationBottomsheet(),
      isScrollControlled: true,
      // isDismissible: false,
      // enableDrag: false,
    );
    update();
  }

  onPressedExitAppDailoge() async {
    Get.dialog(
      AlertDialog(
        // icon: iconName,
        // contentPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
        iconPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        buttonPadding: EdgeInsets.zero,
        actionsPadding: EdgeInsets.zero,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(20.h),
            Assets.icons.exitApp.svg(),
            Gap(20.h),
            Text(
              'Exit App?',
              style: TextStyles.bold(22.sp),
            ),
            Gap(15.h),
            Text(
              'Do you really want to exit \nthe app?',
              style: TextStyles.medium(20.sp),
              textAlign: TextAlign.center,
            ).paddingSymmetric(horizontal: 30.w),
            Gap(25.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: CommonButton(
                      onPressed: () {
                        Get.back();
                        SystemNavigator.pop();
                      },
                      widget: Text(
                        'Yes',
                        style: TextStyles.regular(20.sp,
                            fontColor: AppColors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Gap(10.w),
                  Expanded(
                    child: CommonButton(
                      onPressed: () {
                        Get.back();
                      },
                      color: AppColors.grey929da9,
                      widget: Text(
                        'No',
                        style: TextStyles.regular(20.sp,
                            fontColor: AppColors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Gap(10.h)
          ],
        ),
      ),
    );
  }

  // bool isValidHttpUri(String uriString) {
  //   try {
  //     final uri = Uri.parse(uriString);
  //     return (uri.scheme == 'http' || uri.scheme == 'https') &&
  //         uri.hasAuthority;
  //   } catch (e) {
  //     return false;
  //   }
  // }

  final _countryCode = 'US'.obs;

  String get countryCode => _countryCode.value;

  set countryCode(String value) => _countryCode.value = value;

  final _phoneCode = '+1'.obs;

  String get phoneCode => _phoneCode.value;

  set phoneCode(String value) => _phoneCode.value = value;

  // final _maxMobileLength = 10.obs;
  //
  // int get maxMobileLength => _maxMobileLength.value;
  //
  // set maxMobileLength(int value) => _maxMobileLength.value = value;

  String? validator(String? val, String type) {
    if (type != 'GST Number') {
      if (val!.isEmpty) {
        /* if (type == 'Phone Number') {
          if (phoneNumberController.text.isEmpty) {
            return 'Phone Number is Required';
          }
        } else {
          return '$type is Required';
        }*/
      } else if (type == 'Email' && val.isEmail == false) {
        return 'Enter valid email';
      } else if (type == 'Phone Number' &&
          phoneNumberController.text.length !=
              appController.country?.example.length) {
        return 'Enter valid mobile number';
      }
    } else {
      if (val!.isNotEmpty &&
          gstNumberController.text.length <= 15 &&
          gstNumberIsValid == false) {
        return 'Enter valid GST number';
      }
    }
    return null;
  }

  void continuePressed(ProgressLoader pl) async {
    if (businessNameController.text.isEmpty) {
      showSnackBar(
          title: 'Business',
          message: 'Business Name is required',
          bgColor: AppColors.red);
    } else if (businessNameController.text.trim().isEmpty) {
      businessNameController.clear();
      showSnackBar(
          title: 'Business',
          message: 'Business Name is required',
          bgColor: AppColors.red);
    }
    /*else if (phoneNumberController.text.isEmpty) {
      showSnackBar(
          title: 'Business',
          message: 'Phone Number is required',
          bgColor: AppColors.red);
    }*/ /*else if (phoneNumberController.text.length !=
        appController.country?.example.length) {
      showSnackBar(
          title: 'Business',
          message: 'Enter valid mobile number',
          bgColor: AppColors.red);
    }*/
    // else if (emailController.text.isEmpty) {
    //   showSnackBar(
    //       title: 'Business',
    //       message: 'Email is required',
    //       bgColor: AppColors.red);
    // }
    /*else if (pickedFilePath == null) {
      Get.snackbar('Business', 'Business Logo is required');
    } */
    else if (appController.countryController.text.isEmpty) {
      Get.bottomSheet(
        const LocationBottomsheet(),
        isScrollControlled: true,
        isDismissible: false,
        enableDrag: false,
      );
    } else {
      /// == == == ORIGINAL == == ==
      /*if (websiteController.text.isNotEmpty) {
        if (websiteController.text.isURL) {
          if ((websiteController.text.startsWith('http://') == false &&
              websiteController.text.startsWith('https://') == false)) {
            showSnackBar(
              title: 'Business',
              message: 'Enter website with http:// or https:// format',
              bgColor: AppColors.red,
            );
          } else {
            addBusinessDetails(pl);
          }
        } else {
          showSnackBar(
            title: 'Business',
            message: 'Enter valid website',
            bgColor: AppColors.red,
          );
        }
      } else {*/
      addBusinessDetails(pl);
      // }
    }
  }

  void continuePressedFromTemplate(ProgressLoader pl) async {
    await addBusinessDetails(pl);
  }

  // HomePageController homeController = Get.find();
  Future<void> addBusinessDetails(ProgressLoader pl) async {
    await pl.show();
    try {
      Response? res = await BusinessDetailsRepository.addBusinessDetails(
        name: businessNameController.text,
        email: emailController.text.isEmpty ? null : emailController.text,
        website:
            (websiteController.text.isEmpty ? null : websiteController.text),
        fax: (faxNumberController.text.isEmpty
            ? null
            : faxNumberController.text),
        taxId: (taxIdController.text.isEmpty ? null : taxIdController.text),
        gst: (gstNumberController.text.isEmpty
            ? null
            : gstNumberController.text),
        tin: (tinNumberController.text.isEmpty
            ? null
            : tinNumberController.text),
        fssai: (fssaiNumberController.text.isEmpty
            ? null
            : fssaiNumberController.text),
        mobileNumber: (phoneNumberController.text.isNotEmpty
            ? phoneNumberController.text
            : null),
        // mobileNumber:
        //     '${appController.country == null ? 91 : appController.country?.phoneCode}${phoneNumberController.text}',
        // template: selectedInvoiceTemplateID.isEmpty == true ? invoiceTemplatesImages.first.id : selectedInvoiceTemplateID,
        address: Address(
          street: appController.streetAddressController.text.isNotEmpty
              ? appController.streetAddressController.text
              : null,
          city: appController.cityController.text.isNotEmpty
              ? appController.cityController.text
              : null,
          state: appController.stateController.text.isNotEmpty
              ? appController.stateController.text
              : null,
          country: appController.countryController.text.isNotEmpty
              ? appController.countryController.text
              : null,
          postalCode: appController.postalCodeController.text.isNotEmpty
              ? appController.postalCodeController.text
              : null,
          geo: Geo(
            lat: '${appController.position?.latitude}',
            long: '${appController.position?.longitude}',
          ),
        ),
        annualRevenue: AnnualRevenues(
          currency: InvoiceCurrency(
            code: currency?.code ?? currencyName ?? 'USD',
            symbol: currency?.symbol ?? currencySymbol ?? '\$',
          ),
          rangeLabel: businessRevenue.name
              .replaceAll('*', currency?.symbol ?? currencySymbol ?? '\$'),
          minValue: businessRevenue.min,
          maxValue: businessRevenue.max,
        ),
        countryCode: countryCode,
        // countryCode: selectedCountry,
        numberOfEmployee: employeeStrengthController.text.isNotEmpty
            ? employeeStrengthController.text
            : null,
        // numberOfEmployee: AnnualRevenues(
        //   rangeLabel: businessSize.name,
        //   minValue: businessSize.min,
        //   maxValue: businessSize.max,
        // ),
        file: pickedFilePath,
      );
      StorageService.saveBusinessId(res?.data['data']['_id'] ?? '');
      StorageService.saveSelectedBusinessName(businessNameController.text);
      showSnackBar(
        title: 'Business Details!',
        message: res?.data['message'] ?? 'Business Details added successfully!',
      );
      await pl.hide();
      appController.selectedBusiness = BusinessInfo.fromJson(res?.data['data']);
      appController.businessesList
          .add(BusinessInfo.fromJson(res?.data['data']));
      appController.update();

      if (Get.isRegistered<HomePageController>()) {
        HomePageController homeController = Get.find();
        homeController.onInit();
        homeController.selectedDashboardTab = DashboardTab.invoice;
        homeController.selectedType = Types.invoice;
        homeController.selectedInvoiceFilter = InvoiceFilter.all;
      }
      FirebaseEvents.setFirebaseEvent('business_detail_home_redirect', {});
      Get.offAllNamed(Routes.HOME_PAGE);
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE BUSINESS == DIO EXCEPTION == ${e.response}');
      // FirebaseEvents.setFirebaseEvent('business_detail_register_redirect', {});
      // Get.offAllNamed(Routes.REGISTER_PAGE);
      showSnackBar(
        title: 'Business Details!',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      showSnackBar(
        title: 'Business Details!',
        message: e.toString(),
      );
      Get.back();
    }
  }

  void addPhotoClicked() async {
    pickedFilePath = await FileService.pickFileBottomsheet() ?? '';
    photoController.text = pickedFilePath!.split('/').last;
    update();
  }

  Future<void> fetchInvoiceTemplates() async {
    try {
      Get.dialog(const Center(
          child: SizedBox(
              height: 40, width: 40, child: CircularProgressIndicator())));
      final res = await BusinessDetailsRepository.fetchTemplateImages();
      invoiceTemplatesImages.assignAll(res?.data ?? []);
      selectedInvoiceTemplateID = invoiceTemplatesImages.first.id ?? '';
      Get.back();
    } catch (e) {
      Get.back();
    }
  }

  void choosePhoto() async {
    logoPath = await FileService.pickFileBottomsheet();
  }

  void onBottomSheetContinueClicked() {
    Get.back();
  }

  String? gstValidator(String? value) {
    if (value!.isEmpty) {
      gstNumberIsValid = false;
      return 'GST Number cannot be empty';
    } else if (value.isNotEmpty && !_validateGSTNumber(value)) {
      gstNumberIsValid = false;
      return 'Invalid GST Number';
    }
    gstNumberIsValid = true;
    return null;
  }

  bool _validateGSTNumber(String gstNumber) {
    RegExp regex =
        RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
    return regex.hasMatch(gstNumber);
  }

  Future appTrackPermission() async {
    try {
      TrackingStatus status =
          await AppTrackingTransparency.requestTrackingAuthorization();
      if (status == TrackingStatus.notDetermined) {
        TrackingStatus newStatus =
            await AppTrackingTransparency.requestTrackingAuthorization();
        if (newStatus == TrackingStatus.authorized) {
          log('App tracking status granted');
        }
      }
    } catch (e) {
      log(e.toString());
    }
  }

  openLogOutPopUp() {
    Get.bottomSheet(Padding(
      padding: EdgeInsets.all(15.sp),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () async {
              await AuthRepository.logout();
            },
            child: Container(
              height: 68.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xffF0F0F0).withOpacity(0.80),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.icons.logout.svg(),
                  Gap(10.w),
                  Text(
                    'Log out',
                    style: TextStyles.semiBold(
                      18.sp,
                      fontColor: AppColors.red,
                    ),
                  )
                ],
              ),
            ),
          ),
          Gap(20.h),
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Container(
              height: 68.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.icons.close.svg(
                    color: AppColors().dynamicThemeColor,
                  ),
                  Gap(10.w),
                  Text(
                    'Cancel',
                    style: TextStyles.semiBold(
                      18.sp,
                      fontColor: AppColors().dynamicThemeColor,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
