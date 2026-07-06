import 'dart:convert';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../utils/firebase_events.dart';

import '../../../../main.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../payment_info_page/controllers/payment_info_page_controller.dart';
import 'package:in_app_review/in_app_review.dart';
import '../../../data/models/request/business_details_request_model.dart';
import '../../../data/models/get_supports_model.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../exports.dart';
import '../../../data/models/all_tax_model.dart';
import '../../../data/models/search_location_model.dart';
import '../../../data/models/team_member_model.dart';
import '../../../data/repositories/payment_details_repository.dart';
import '../../../data/repositories/setting_module_repository/feedback_repository.dart';
import '../../../data/repositories/setting_module_repository/get_support_repository.dart';
import '../../../data/repositories/setting_module_repository/team_member_repository.dart';
import '../../../data/repositories/tax_repository.dart';
import '../../../theme/common_widget/common_app_dialogs.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../views/logout_sheet.dart';
import '../views/payment_options/payment_method_bottomsheet.dart';
import '../views/settings_page_view.dart';
import '../views/tax_settings/action_sheet.dart';
import 'package:intl_phone_field/countries.dart' as cs;

class SettingsPageController extends GetxController {
  TextEditingController businessNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController businessIdController = TextEditingController();
  TextEditingController businessTaxIdController = TextEditingController();
  TextEditingController contactPersonController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController businessFaxController = TextEditingController();
  TextEditingController businessCellController = TextEditingController();
  TextEditingController businessEmailController = TextEditingController();
  TextEditingController businessWebsiteController = TextEditingController();
  TextEditingController businessGstController = TextEditingController();
  TextEditingController businessFssaiNumberController = TextEditingController();
  TextEditingController businessTinNumberController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController acctOwnerNameController = TextEditingController();
  TextEditingController acctNumController = TextEditingController();
  TextEditingController ifscCodeController = TextEditingController();
  TextEditingController branchNameController = TextEditingController();
  TextEditingController paypalNameController = TextEditingController();
  TextEditingController paypalIdController = TextEditingController();
  TextEditingController chequePayableNameController = TextEditingController();
  TextEditingController chequeIdController = TextEditingController();
  TextEditingController taxLblController = TextEditingController();
  TextEditingController taxPercentageController = TextEditingController();

  // TextEditingController taxYearController = TextEditingController();
  TextEditingController teamMemberPhoneController = TextEditingController();
  TextEditingController teamMemberEmailController = TextEditingController();
  TextEditingController teamMemberNameController = TextEditingController();
  TextEditingController customLblInvoiceController = TextEditingController();
  TextEditingController customLblEstimateController = TextEditingController();
  TextEditingController customLblPurchaseReturnController =
      TextEditingController();
  TextEditingController customLblPurchaseListController =
      TextEditingController();
  TextEditingController customLblPaymentOutController = TextEditingController();
  TextEditingController customLblPurchaseOrderController =
      TextEditingController();
  TextEditingController customLblDeliveryNoteController =
      TextEditingController();
  TextEditingController customLblInvoiceNumController = TextEditingController();
  TextEditingController customLblEstimateNumController =
      TextEditingController();
  TextEditingController customLblPurchaseReturnNumController =
      TextEditingController();
  TextEditingController customLblPurchaseOrderNumController =
      TextEditingController();
  TextEditingController customLblDeliveryNumController =
      TextEditingController();
  TextEditingController customLblPaymentOutNumController =
      TextEditingController();
  TextEditingController customLblPurchaseListNumController =
      TextEditingController();
  TextEditingController customLblPaymentMethodController =
      TextEditingController();
  TextEditingController customLblDueDateController = TextEditingController();
  TextEditingController customLblCodeController = TextEditingController();
  TextEditingController customLblDescriptionController =
      TextEditingController();
  TextEditingController customLblQuintityController = TextEditingController();
  TextEditingController customLblUnitPriceController = TextEditingController();
  TextEditingController customLblSignatureController = TextEditingController();
  TextEditingController dueDateController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController newPassController = TextEditingController();
  TextEditingController cNewPassController = TextEditingController();

  final _countryCode = 'IN'.obs;

  String get countryCode => _countryCode.value;

  set countryCode(String value) => _countryCode.value = value;

  final _phoneCode = '91'.obs;

  String get phoneCode => _phoneCode.value;

  set phoneCode(String value) => _phoneCode.value = value;

  final _maxMobileLength = 10.obs;

  int get maxMobileLength => _maxMobileLength.value;

  set maxMobileLength(int value) => _maxMobileLength.value = value;

  List<TextEditingController> otherModeNameController = [
    TextEditingController()
  ];
  List<TextEditingController> otherModeAddressController = [
    TextEditingController()
  ];

  HomePageController homePageController = Get.find();

  FocusNode teamMemberNameFocusNode = FocusNode();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  GlobalKey<FormState> changePasswordFormKey = GlobalKey<FormState>();

  final count = 0.obs;

  final _isOpenBusinessDetails = false.obs;

  bool get isOpenBusinessDetails => _isOpenBusinessDetails.value;

  set isOpenBusinessDetails(bool value) => _isOpenBusinessDetails.value = value;

  final _isOpenTemplateDesignAndSetting = false.obs;

  bool get isOpenTemplateDesignAndSetting =>
      _isOpenTemplateDesignAndSetting.value;

  set isOpenTemplateDesignAndSetting(bool value) =>
      _isOpenTemplateDesignAndSetting.value = value;

  final _isTaxAppiled = true.obs;

  bool get isTaxAppiled => _isTaxAppiled.value;

  set isTaxAppiled(bool value) => _isTaxAppiled.value = value;

  final _isUpdatePaymentOption = false.obs;

  bool get isUpdatePaymentOption => _isUpdatePaymentOption.value;

  set isUpdatePaymentOption(bool value) => _isUpdatePaymentOption.value = value;

  final _isUpdateMyTeam = false.obs;

  bool get isUpdateMyTeam => _isUpdateMyTeam.value;

  set isUpdateMyTeam(bool value) => _isUpdateMyTeam.value = value;

  final _selectedIndex = 0.obs;

  int get selectedIndex => _selectedIndex.value;

  set selectedIndex(int value) => _selectedIndex.value = value;

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  // final _appliedTaxList = <Map<String, dynamic>>[].obs;
  // List<Map<String, dynamic>> get appliedTaxList => _appliedTaxList.value;
  // set appliedTaxList(List<Map<String, dynamic>> value) =>
  //     _appliedTaxList.value = value;

  final _appliedTaxList = <TaxData>[].obs;

  List<TaxData> get appliedTaxList => _appliedTaxList.value;

  set appliedTaxList(List<TaxData> value) => _appliedTaxList.value = value;

  final _dueDate = Rx<DateTime?>(null);

  DateTime? get dueDate => _dueDate.value;

  set dueDate(DateTime? value) => _dueDate.value = value;

  final _businessLogoImagePath = Rx<String?>(null);

  String? get businessLogoImagePath => _businessLogoImagePath.value;

  set businessLogoImagePath(String? value) =>
      _businessLogoImagePath.value = value;

  final _selectedTeamMemberId = ''.obs;

  String get selectedTeamMemberId => _selectedTeamMemberId.value;

  set selectedTeamMemberId(String value) => _selectedTeamMemberId.value = value;

  final _currency = Rx<Currency?>(null);

  Currency? get currency => _currency.value;

  set currency(Currency? value) => _currency.value = value;

  final _teamRoleList = <Map<String, dynamic>>[
    {'role': 'Owner', 'isSelected': false, 'discription': 'Full Access'},
    {
      'role': 'Manager',
      'isSelected': false,
      'discription': 'Full Access to documents and Settings'
    },
    {
      'role': 'Employee',
      'isSelected': false,
      'discription': 'Access to own documents'
    },
  ].obs;

  List<Map<String, dynamic>> get teamRoleList => _teamRoleList.value;

  set teamRoleList(List<Map<String, dynamic>> value) =>
      _teamRoleList.value = value;

  final _isSelectedRole = ''.obs;

  String get isSelectedRole => _isSelectedRole.value;

  set isSelectedRole(String value) => _isSelectedRole.value = value;

  TextEditingController roleController = TextEditingController();

  final _isTouchedRole = false.obs;

  bool get isTouchedRole => _isTouchedRole.value;

  set isTouchedRole(bool value) => _isTouchedRole.value = value;

  // final _taxYearBegins = DateTime.now().obs;
  // get taxYearBegins => _taxYearBegins.value;
  // set taxYearBegins(value) => _taxYearBegins.value = value;

  final _selectedInvoice = 0.obs;

  int get selectedInvoice => _selectedInvoice.value;

  set selectedInvoice(int value) => _selectedInvoice.value = value;

  final CarouselSliderController carasolSliderController =
      CarouselSliderController();

  final _invoiceTemplateList = <String>[
    Assets.images.invoiceBill.path,
    Assets.images.invoiceBill.path,
    Assets.images.invoiceBill.path,
  ].obs;

  List<String> get invoiceTemplateList => _invoiceTemplateList.value;

  set invoiceTemplateList(List<String> value) =>
      _invoiceTemplateList.value = value;

  final _invoiceColorsList = <Color>[
    AppColors.invoiceThemeGreen,
    AppColors.invoiceThemeBlueShade,
    AppColors.invoiceThemeYellow,
    AppColors.invoiceThemeRed,
    AppColors.invoiceThemeGreenLight,
    AppColors.invoiceThemeSky,
    AppColors.invoiceThemeGreenDark,
    AppColors.invoiceThemeBlue,
    AppColors.invoiceThemeOrangeDark,
    AppColors.invoiceThemeOrangeLight,
    AppColors.invoiceThemePurple,
    AppColors.invoiceThemeLightPurple,
    AppColors.invoiceThemePrpleBlue,
    AppColors.invoiceThemePinkLight,
    AppColors.invoiceThemeDarkBlue,
  ].obs;

  List<Color> get invoiceColorsList => _invoiceColorsList.value;

  set invoiceColorsList(List<Color> value) => _invoiceColorsList.value = value;

  final _invoicePaymentMethodList = <String>[
    'Bank Transfer',
    'PayPal',
    'Cheque',
    'Cash',
    'Card',
  ].obs;

  List<String> get invoicePaymentMethodList => _invoicePaymentMethodList.value;

  set invoicePaymentMethodList(List<String> value) =>
      _invoicePaymentMethodList.value = value;

  final _dueDateTimeSeries = <String>[
    '0 Days',
    '7 Days',
    '14 Days',
    '21 Days',
    '31 Days',
    '45 Days',
    '60 Days',
    '90 Days',
  ].obs;

  List<String> get dueDateTimeSeries => _dueDateTimeSeries.value;

  set dueDateTimeSeries(List<String> value) => _dueDateTimeSeries.value = value;

  final _userSelectedPaymentMethod = [].obs;

  List get userSelectedPaymentMethod => _userSelectedPaymentMethod.value;

  set userSelectedPaymentMethod(value) =>
      _userSelectedPaymentMethod.value = value;

  final _selectedColor = 'AppColors.invoiceThemeGreen'.obs;

  get selectedColor => _selectedColor.value;

  set selectedColor(value) => _selectedColor.value = value;

  final _isQuantityAndUnit = false.obs;

  bool get isQuantityAndUnit => _isQuantityAndUnit.value;

  set isQuantityAndUnit(bool value) => _isQuantityAndUnit.value = value;

  final _isTaxColumn = false.obs;

  bool get isTaxColumn => _isTaxColumn.value;

  set isTaxColumn(bool value) => _isTaxColumn.value = value;

  final _isShowSKU = false.obs;

  bool get isShowSKU => _isShowSKU.value;

  set isShowSKU(bool value) => _isShowSKU.value = value;

  final _isDueDate = false.obs;

  bool get isDueDate => _isDueDate.value;

  set isDueDate(bool value) => _isDueDate.value = value;

  final _isShowPaymentMethod = false.obs;

  bool get isShowPaymentMethod => _isShowPaymentMethod.value;

  set isShowPaymentMethod(bool value) => _isShowPaymentMethod.value = value;

  final _isItemDiscount = false.obs;

  bool get isItemDiscount => _isItemDiscount.value;

  set isItemDiscount(bool value) => _isItemDiscount.value = value;

  final _currentTextSize = 5.0.obs;

  get currentTextSize => _currentTextSize.value;

  set currentTextSize(value) => _currentTextSize.value = value;

  final _selectedPaymentMethod = 'Select Payment method'.obs;

  String get selectedPaymentMethod => _selectedPaymentMethod.value;

  set selectedPaymentMethod(String value) =>
      _selectedPaymentMethod.value = value;

  final _selectedDueDateTime = '14 Days'.obs;

  String get selectedDueDateTime => _selectedDueDateTime.value;

  set selectedDueDateTime(String value) => _selectedDueDateTime.value = value;

  final _isPaymentMethodDropdownOpwn = false.obs;

  bool get isPaymentMethodDropdownOpwn => _isPaymentMethodDropdownOpwn.value;

  set isPaymentMethodDropdownOpwn(bool value) =>
      _isPaymentMethodDropdownOpwn.value = value;

  final _selectedCountry = ''.obs;

  String get selectedCountry => _selectedCountry.value;

  set selectedCountry(String value) => _selectedCountry.value = value;

  ScrollController scrollController = ScrollController();

  /// ===== ORIGINAL FUNCTIONS FOR FETCH LOCATION =====

/*  Future<void> fetchLocation(ProgressLoader pl) async {
    if (Platform.isIOS) {
      await checkLocationPermission(pl);
    } else {
      appController.closeKeyboard();
      await pl.show();
      try {
        await Geolocator.requestPermission();
        if (await Geolocator.isLocationServiceEnabled()) {
          position = await LocationService.getCurrentPosition();
          await LocationService.decodeLocation();
          countryController.text = LocationService.placemark?.country ?? '';
          stateController.text =
              LocationService.placemark?.administrativeArea ?? '';
          cityController.text = LocationService.placemark?.locality ?? '';
          postalCodeController.text =
              LocationService.placemark?.postalCode ?? '';
          streetAddressController.text = [
            LocationService.placemark?.name ?? '',
            LocationService.placemark?.street ?? '',
            LocationService.placemark?.thoroughfare ?? ''
          ].join(', ');
          await pl.hide();
        } else {
          await pl.hide();
          await Geolocator.openLocationSettings();
        }
      } catch (e) {
        await pl.hide();
        log('FETCH LOCATION == ERROR == $e');
      }
    }
  }

  Future<void> checkLocationPermission(ProgressLoader pl) async {
    var status = await Permission.location.request();
    if (status.isGranted) {
      appController.closeKeyboard();
      await pl.show();
      try {
        await Geolocator.requestPermission();
        if (await Geolocator.isLocationServiceEnabled()) {
          position = await LocationService.getCurrentPosition();
          await LocationService.decodeLocation();
          countryController.text = LocationService.placemark?.country ?? '';
          stateController.text =
              LocationService.placemark?.administrativeArea ?? '';
          cityController.text = LocationService.placemark?.locality ?? '';
          postalCodeController.text =
              LocationService.placemark?.postalCode ?? '';
          streetAddressController.text = [
            LocationService.placemark?.name ?? '',
            LocationService.placemark?.street ?? '',
            LocationService.placemark?.thoroughfare ?? ''
          ].join(', ');
          await pl.hide();
        } else {
          await pl.hide();
          await Geolocator.openLocationSettings();
        }
      } catch (e) {
        await pl.hide();
        log('FETCH LOCATION == ERROR == $e');
      }
    } else {
      _requestLocationPermission(pl);
    }
    update();
  }

  Future<void> _requestLocationPermission(ProgressLoader pl) async {
    /// NEEL
    var status = await Permission.location.request();
    if (status.isGranted) {
      checkLocationPermission(pl);
      update();
    } else {
      var status = await Permission.location.request();
      if (status.isDenied) {
        log('Location permission denied');
        _requestLocationPermission(pl);
      } else if (status.isPermanentlyDenied) {
        log('Location permission permanently denied');
        showPermissionAlert(
          title: 'Location permission denied',
          message:
              'Your device nearby devices permission permanently denied.\n Please turn it on manually.',
          iconName: Assets.icons.icLocationPermission.svg(),
        );
      }
    }

    update();
  }*/

  /// =======================================================

  /// ===== NEEL * FETCH LOCATION ===========================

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
          title: 'Location Permission',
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

  /// =======================================================

  Future<DateTime?> pickDate(
      {DateTime? initialDate, bool isDueDate = false}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: (isDueDate) ? DateTime.now() : DateTime(2000),
      lastDate: (isDueDate) ? DateTime(2100) : DateTime.now(),
    );
  }

  // Future<void> pickTaxStartDate() async {
  //   taxYearBegins = await pickDate();
  //   if (taxYearBegins != null) {
  //     taxYearController.text = DateFormat('yMMMMd').format(taxYearBegins!);
  //   } else {
  //     taxYearController.text = DateFormat('yMMMMd').format(DateTime.now());
  //   }
  // }

  setBusinessAddress() {
    if (appController.selectedBusiness != null) {
      streetAddressController.text =
          appController.selectedBusiness!.address!.street ?? '';
      cityController.text = appController.selectedBusiness!.address!.city ?? '';
      stateController.text =
          appController.selectedBusiness!.address!.state ?? '';
      postalCodeController.text =
          appController.selectedBusiness!.address!.postalCode ?? '';
      countryController.text =
          appController.selectedBusiness!.address!.country ?? '';
      update();
    }
  }

  String version = '';
  void getAppVersion() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      version = packageInfo.version;
      update();
    } catch (e) {
      log('GET VERSION ## ERROR ## $e');
    }
  }

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('setting_screen', {});
    getAppVersion();
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });

    super.onInit();
  }

  @override
  onReady() {
    if (allCountries.isNotEmpty) {
      final selectedCountryCode =
          appController.selectedBusiness?.countryCode?.toLowerCase() ?? 'US';

      // final allCountry = allCountries.firstWhere(
      //   (c) => c.code.toLowerCase() == selectedCountryCode,
      // );
      cs.Country? country;
      for (var element in allCountries) {
        if (element.code.toLowerCase() == selectedCountryCode.toLowerCase()) {
          country = element;
        }
      }
      String tempExample = '1234567890';
      int tempLength = country?.maxLength ?? 0;
      StringBuffer countryExample = StringBuffer();
      for (int i = 0; i < tempLength; i++) {
        countryExample.write(tempExample[i % tempExample.length]);
      }

      appController.country = Country(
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
    }
    super.onReady();
  }

  refreshPaymentInfoScreen() {
    PaymentInfoPageController paymentInfoPageController = Get.find();

    paymentInfoPageController.update();
  }

  onPressedDoneBusinessAddress(ProgressLoader pl) async {
    await pl.show();
    Map<String, dynamic> addressData = {
      'street': streetAddressController.text,
      'city': cityController.text,
      'postalCode': postalCodeController.text,
      'state': stateController.text,
      'country': countryController.text,
      'geo': {
        'lat': position == null
            ? appController.selectedBusiness!.address!.geo!.lat.toString()
            : position!.latitude.toString(),
        'long': position == null
            ? appController.selectedBusiness!.address!.geo!.long.toString()
            : position!.longitude.toString()
      }
    };
    try {
      final res = await BusinessDetailsRepository.updateBusinessDetails(
        businessId: appController.selectedBusiness!.id,
        address: jsonEncode(addressData),
        businessName: appController.selectedBusiness!.name,
      );
      await appController.getAllBusinessInfo();
      await pl.hide();
      update();
      appController.update();
      Get.back();
      showSnackBar(
        title: 'Business',
        message: 'Business details update successfully!',
      );
    } on DioException catch (e) {
      log('SAVE BUSINESS ADDRESS == DIO EXCEPTION == ${e.response}');
      await pl.hide();
      showSnackBar(
        title: 'Business',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
      await pl.hide();
    } catch (e) {
      await pl.hide();
      log('SAVE BUSINESS ADDRESS == ERROR == $e');
    }
  }

  onChangedRevenueCurrency(ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await BusinessDetailsRepository.updateBusinessDetails(
        businessId: appController.selectedBusiness!.id,
        annualRevenue: AnnualRevenues(
          maxValue: appController.selectedBusiness?.annualRevenue?.maxValue,
          minValue: appController.selectedBusiness?.annualRevenue?.minValue,
          rangeLabel: appController.selectedBusiness?.annualRevenue?.rangeLabel,
          currency: InvoiceCurrency(
            code: currency?.code ?? 'USD',
            symbol: currency?.symbol ?? '\$',
          ),
        ),
        businessName: appController.selectedBusiness!.name,
      );
      await appController.getAllBusinessInfo();
      await pl.hide();
      update();
      appController.update();
      homePageController.selectedDashboardTab = DashboardTab.invoice;
      // homePageController.carouselController.animateToPage(1);
      homePageController.selectedType = Types.invoice;
      homePageController.selectedInvoiceFilter = InvoiceFilter.all;
      homePageController.update();
      Get.back();
      showSnackBar(
        title: 'Business',
        message: 'Currency update successfully!',
      );
    } on DioException catch (e) {
      log('SAVE BUSINESS ADDRESS == DIO EXCEPTION == ${e.response}');
      await pl.hide();
      showSnackBar(
        title: 'Business',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
      await pl.hide();
    } catch (e) {
      await pl.hide();
      log('SAVE BUSINESS ADDRESS == ERROR == $e');
    }
  }

  setBusinessIdentification() {
    if (appController.selectedBusiness != null) {
      businessNameController.text = appController.selectedBusiness!.name ?? '';
      businessIdController.text =
          appController.selectedBusiness!.businessID ?? '';
      businessTaxIdController.text =
          appController.selectedBusiness!.taxID ?? '';
      businessGstController.text =
          appController.selectedBusiness?.gstinNumber ?? '';
      isTaxAppiled = appController.selectedBusiness!.applyTax ?? false;
      update();
    }
  }

  onPressedDoneBusinessIdentification(ProgressLoader pl) async {
    await pl.show();
    try {
      Response? res = await BusinessDetailsRepository.updateBusinessDetails(
        businessId: appController.selectedBusiness!.id,
        businessName: businessNameController.text,
        businessIdentiId: businessIdController.text.isEmpty
            ? null
            : businessIdController.text,
        taxID: businessTaxIdController.text.isEmpty
            ? null
            : businessTaxIdController.text,
        gst: businessGstController.text.isEmpty
            ? null
            : businessGstController.text,
        isApplyTax: isTaxAppiled,
      );
      await appController.getAllBusinessInfo();
      await pl.hide();
      update();
      appController.update();
      Get.back();
      showSnackBar(
        title: 'Business',
        message:
            res?.data['message'] ?? 'Business details update successfully!',
      );
    } on DioException catch (e) {
      log('SAVE BUSINESS IDENTIFICATION == DIO EXCEPTION == ${e.response}');
      await pl.hide();
      showSnackBar(
          title: 'Business',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      log('SAVE BUSINESS IDENTIFICATION == ERROR == $e');
      await pl.hide();
    }
  }

  setBusinessContactDetails() {
    if (appController.selectedBusiness != null) {
      // countryCode = appController.selectedBusiness?.countryCode ?? 'IN';
      selectedCountry = appController.selectedBusiness?.countryCode ?? 'IN';
      contactPersonController.text = appController.selectedBusiness!.name ?? '';
      phoneNumberController.text =
          appController.selectedBusiness?.mobileNumber?.toString() ?? '';
      businessFaxController.text =
          appController.selectedBusiness?.faxNumber?.toString() ?? '';
      businessCellController.text =
          appController.selectedBusiness?.cellNumber?.toString() ?? '';
      businessEmailController.text =
          appController.selectedBusiness!.email ?? '';
      businessWebsiteController.text =
          appController.selectedBusiness!.website ?? '';
      update();
    }
  }

  openPaymentMethod() async {
    await Get.bottomSheet(
      const PaymentMethodBottomsheet(),
      isScrollControlled: true,
    );
  }

  onPressedDoneBusinessContactDetails(ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await BusinessDetailsRepository.updateBusinessDetails(
        businessId: appController.selectedBusiness!.id,
        mobileNumber: phoneNumberController.text,
        email: businessEmailController.text,
        website: (businessWebsiteController.text.isEmpty)
            ? null
            : businessWebsiteController.text,
        /*faxNumber: (businessFaxController.text.isEmpty)
            ? null
            : businessFaxController.text,*/
        /*cellNumber: (businessCellController.text.isEmpty)
            ? null
            : businessCellController.text,*/
        businessName: contactPersonController.text,
        countryCode: selectedCountry,
      );
      await appController.getAllBusinessInfo();
      await pl.hide();
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Business',
          message:
              res?.data['message'] ?? 'Business details update successfully!');
    } on DioException catch (e) {
      log('SAVE CONTACT DETAILS == DIO EXCEPTION == ${e.response}');
      await pl.hide();
      showSnackBar(
          title: 'Business',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      log('SAVE CONTACT DETAILS == ERROR == $e');
      await pl.hide();
    }
  }

  setBusinessGstDetails() {
    if (appController.selectedBusiness != null) {
      businessGstController.text =
          appController.selectedBusiness!.gstinNumber ?? '';
      businessTinNumberController.text =
          appController.selectedBusiness!.tinNumber ?? '';
      businessFssaiNumberController.text =
          appController.selectedBusiness!.fssaiNumber ?? '';
      update();
    }
  }

  onPressedDoneBusinessGstDetails(ProgressLoader pl) async {
    await pl.show();
    try {
      Response? res = await BusinessDetailsRepository.updateBusinessDetails(
          businessId: appController.selectedBusiness!.id,
          gst: businessGstController.text,
          taxID: businessTaxIdController.text.isNotEmpty
              ? businessTaxIdController.text
              : null,
          tin: businessTinNumberController.text,
          fssai: businessFssaiNumberController.text);
      await appController.getAllBusinessInfo();
      await pl.hide();
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Business',
          message:
              res?.data['message'] ?? 'Business details update successfully!');
    } on DioException catch (e) {
      await pl.hide();
      log('SAVE GST DATA == DIO EXCEPTION == ${e.response}');
      showSnackBar(
          title: 'Business',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      log('SAVE GST DATA == ERROR == $e');
      await pl.hide();
    }
  }

  onPressedPaymentOptionView() async {
    await appController.getAllPaymentDetails();
    isOpenTemplateDesignAndSetting = false;
    isOpenBusinessDetails = false;
    update();
    Get.to(() => const PaymentDetailsPage(), transition: Transition.cupertino);
  }

  onPressedSaveBankInfo(ProgressLoader pl, {String? page}) async {
    await pl.show();
    try {
      final res = await PaymentDetailsRepository.createPaymentMethod(
          business: appController.selectedBusiness?.id,
          type: 'bank transfer',
          paymentDetails: {
            'bankName': bankNameController.text,
            'accountHolderName': acctOwnerNameController.text,
            'accountNumber': acctNumController.text,
            'IFSCCode': ifscCodeController.text,
            'branchName': branchNameController.text.isEmpty
                ? ''
                : branchNameController.text,
          });
      await appController.getAllPaymentDetails();
      if (page == 'Payment Info') {
        refreshPaymentInfoScreen();
      }
      await pl.hide();
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Payment',
          message: res?.data['message'] ?? 'Payment detail added successfully');
    } catch (e) {
      log(e.toString());
      await pl.hide();
    }
  }

  onPressedSavePaypal(ProgressLoader pl, {String? page}) async {
    await pl.show();
    try {
      final res = await PaymentDetailsRepository.createPaymentMethod(
          business: appController.selectedBusiness?.id,
          type: 'paypal',
          paymentDetails: {
            'accountHolderName': (paypalNameController.text),
            'id': paypalIdController.text,
          });
      await appController.getAllPaymentDetails();
      await pl.hide();
      update();
      if (page == 'Payment Info') {
        refreshPaymentInfoScreen();
      }
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Payment',
          message: res?.data['message'] ?? 'Payment detail added successfully');
    } catch (e) {
      log(e.toString());
      await pl.hide();
    }
  }

  onPressedSaveCheque(ProgressLoader pl, {String? page}) async {
    await pl.show();
    try {
      final res = await PaymentDetailsRepository.createPaymentMethod(
          business: appController.selectedBusiness?.id,
          type: 'cheque',
          paymentDetails: {
            'accountHolderName': chequePayableNameController.text,
            'chequeId': chequeIdController.text,
          });
      await appController.getAllPaymentDetails();
      await pl.hide();
      if (page == 'Payment Info') {
        refreshPaymentInfoScreen();
      }
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Payment',
          message: res?.data['message'] ?? 'Payment detail added successfully');
    } catch (e) {
      log('Save Cheque Error :- $e');
      await pl.hide();
    }
  }

  onPressedSaveOtherMode(ProgressLoader pl, {String? page}) async {
    await pl.show();
    // for (var i = 0; i < otherModeNameController.length; i++) {
    //   if (otherModeAddressController[i].text.isNotEmpty &&
    //       otherModeNameController[i].text.isNotEmpty) {
    //     appController.otherPaymentInfo.add({
    //       'mode': otherModeNameController[i].text,
    //       'address': otherModeAddressController[i].text,
    //     });
    //   }
    // }
    // update();
    // appController.update();
    // Get.back();

    try {
      final res = await PaymentDetailsRepository.createPaymentMethod(
          business: appController.selectedBusiness?.id,
          type: 'other',
          paymentDetails: {
            'mode': otherModeNameController[0].text,
            'address': otherModeAddressController[0].text,
          });
      await appController.getAllPaymentDetails();
      await pl.hide();
      if (page == 'Payment Info') {
        refreshPaymentInfoScreen();
      }
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Payment',
          message: res?.data['message'] ?? 'Payment detail added successfully');
    } catch (e) {
      log(e.toString());
      await pl.hide();
    }
  }

  onPressedUpdateBank(String paymentMethodId, ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await PaymentDetailsRepository.updatePaymentMethod(
          paymentMethodId: paymentMethodId,
          business: appController.selectedBusiness?.id,
          type: 'bank transfer',
          paymentDetails: {
            'bankName': bankNameController.text,
            'accountHolderName': acctOwnerNameController.text,
            'accountNumber': acctNumController.text,
            'IFSCCode': ifscCodeController.text,
            'branchName': branchNameController.text,
          });
      await appController.getAllPaymentDetails();
      await pl.hide();
      isUpdatePaymentOption = false;
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Payment',
          message:
              res?.data['message'] ?? 'Payment detail update successfully');
    } catch (e) {
      log(e.toString());
      await pl.hide();
    }
  }

  onPressedPaypalUpdate(String paymentMethodId, ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await PaymentDetailsRepository.updatePaymentMethod(
          paymentMethodId: paymentMethodId,
          business: appController.selectedBusiness?.id,
          type: 'paypal',
          paymentDetails: {
            'accountHolderName': paypalNameController.text,
            'id': paypalIdController.text,
          });
      await appController.getAllPaymentDetails();
      await pl.hide();
      isUpdatePaymentOption = false;
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Payment',
          message:
              res?.data['message'] ?? 'Payment detail update successfully');
    } catch (e) {
      log(e.toString());
      await pl.hide();
    }
  }

  onPressedChequeUpdate(String paymentMethodId, ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await PaymentDetailsRepository.updatePaymentMethod(
          paymentMethodId: paymentMethodId,
          business: appController.selectedBusiness?.id,
          type: 'cheque',
          paymentDetails: {
            'accountHolderName': chequePayableNameController.text,
          });
      await appController.getAllPaymentDetails();
      await pl.hide();
      isUpdatePaymentOption = false;
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Payment',
          message:
              res?.data['message'] ?? 'Payment detail update successfully');
    } catch (e) {
      log(e.toString());
      await pl.hide();
    }
  }

  onPressedAnyOtherModeUpdate(String paymentMethodId, ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await PaymentDetailsRepository.updatePaymentMethod(
          paymentMethodId: paymentMethodId,
          business: appController.selectedBusiness?.id,
          type: 'other',
          paymentDetails: {
            'mode': otherModeNameController[0].text,
            'address': otherModeAddressController[0].text,
          });
      await appController.getAllPaymentDetails();
      await pl.hide();
      isUpdatePaymentOption = false;
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Payment',
          message:
              res?.data['message'] ?? 'Payment detail update successfully');
    } catch (e) {
      log(e.toString());
      await pl.hide();
    }
  }

  final _isUpdate = false.obs;

  bool get isUpdate => _isUpdate.value;

  set isUpdate(bool value) => _isUpdate.value = value;

  final _taxId = ''.obs;

  String get taxId => _taxId.value;

  set taxId(String value) => _taxId.value = value;

  onClickAddMoreTax() {
    if (taxLblController.text.isEmpty) {
      showSnackBar(
          title: 'Tax',
          message: 'Please enter tax label',
          bgColor: AppColors.red);
    } else if (taxPercentageController.text.isEmpty) {
      showSnackBar(
          title: 'Tax',
          message: 'Please enter tax percentage',
          bgColor: AppColors.red);
    }
    /*else if (taxYearController.text.isEmpty) {
      Get.snackbar('Tax', 'Please Select Year');
    }*/
    else {
      if (taxIndex == null) {
        appController.closeKeyboard();
        appliedTaxList.add(
          TaxData(
            applyTax: isTaxAppiled, name: taxLblController.text,
            percentage: double.parse(taxPercentageController.text),
            // beginsYear: taxYearBegins,
          ),
        );
        taxLblController.clear();
        taxPercentageController.clear();
        isTaxAppiled = false;
        // taxYearBegins = DateTime.now();
        // taxYearController.clear();
        update();
        appController.update();
      } else {
        appliedTaxList[taxIndex!] = TaxData(
          applyTax: isTaxAppiled,
          name: taxLblController.text,
          percentage: double.parse(taxPercentageController.text),
        );
        taxIndex = null;
        isTaxAppiled = false;
        taxLblController.clear();
        taxPercentageController.clear();
        appController.update();
        update();
      }
    }
  }

  onClickSaveTaxData(ProgressLoader pl) async {
    appController.closeKeyboard();
    await pl.show();
    try {
      List<Map<String, dynamic>> taxxData = [];
      for (var element in appliedTaxList) {
        taxxData.add({
          'apply_tax': element.applyTax,
          'name': element.name,
          'percentage': element.percentage,
        });
      }
      await TaxRepository.createTax(
        data: {
          'business': appController.selectedBusiness!.id,
          'tax': taxxData,
        },
      );
      await appController.getAllTax();
      appliedTaxList.clear();
      appController.update();
      update();
      await pl.hide();
      taxLblController.clear();
      taxPercentageController.clear();
      isTaxAppiled = false;
      showSnackBar(title: 'Tax', message: 'Tax saved successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE TAX == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Tax',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE TAX == ERROR == $e');
    }
  }

  int? taxIndex;

  onLongPressTax(
    ProgressLoader pl, {
    required TaxData data,
    int? index,
  }) {
    Get.bottomSheet(
      TaxActionBottomSheet(
        onEdit: () {
          if (index == null) {
            taxId = data.id!;
            isTaxAppiled = data.applyTax!;
            taxLblController.text = data.name!;
            taxPercentageController.text = data.percentage.toString();
            isUpdate = true;
            update();
            Get.back();
          } else {
            isTaxAppiled = data.applyTax!;
            taxLblController.text = data.name!;
            taxPercentageController.text = data.percentage.toString();
            taxIndex = index;
            // appliedTaxList.removeAt(index!);
            update();
            Get.back();
          }
        },
        onDelete: () {
          Get.back();

          Get.bottomSheet(
            CommonDeleteWarningBottomSheet(
              onClose: () {
                Get.back();
              },
              onCancel: () {
                Get.back();
              },
              onDelete: () async {
                if (index == null) {
                  Get.back();
                  await deleteTax(pl, taxId: data.id!);
                } else {
                  Get.back();
                  appliedTaxList.removeAt(index);
                  appController.update();
                  update();
                }
              },
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  deleteTax(ProgressLoader pl, {String? taxId}) async {
    await pl.show();
    try {
      await TaxRepository.deleteTax(taxID: taxId!);
      await appController.getAllTax();
      appController.update();
      update();
      await pl.hide();
      appController.showToast('Tax Deleted Successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE TAX == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE TAX == ERROR == $e');
    }
  }

  onClickUpdateTaxData(ProgressLoader pl) async {
    appController.closeKeyboard();
    await pl.show();
    try {
      await TaxRepository.updateTax(
        taxId: taxId,
        data: {
          'apply_tax': isTaxAppiled,
          'name': taxLblController.text,
          'percentage': taxPercentageController.text,
        },
      );
      await appController.getAllTax();
      taxId = '';
      taxLblController.clear();
      taxPercentageController.clear();
      isTaxAppiled = false;
      isUpdate = false;
      appController.update();
      update();
      await pl.hide();
    } on DioException catch (e) {
      await pl.hide();
      log('UPDATE TAX == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Tax',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('UPDATE TAX == ERROR == $e');
    }
  }

  Future<void> pickDueDate() async {
    dueDate = await pickDate(
        initialDate: DateTime.now().add(7.days), isDueDate: true);
    if (dueDate != null) {
      dueDateController.text = DateFormat('yMMMMd').format(dueDate!);
    } else {
      dueDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }
  }

  setTaxData() {
    isOpenTemplateDesignAndSetting = false;
    isOpenBusinessDetails = false;
    // appliedTaxList = appController.appliedTaxList1;
    isTaxAppiled = appController.isAppliedTaxInInvoice;
    // taxYearBegins = appController.taxYearBegins;
    update();
    appController.update();
    Get.to(() => const TaxDetailsPage(), transition: Transition.cupertino);
  }

  onChangeTeamRole(Map<String, dynamic> obj, bool val) {
    for (var element in teamRoleList) {
      if (element == obj) {
        element['isSelected'] = val;
      } else {
        element['isSelected'] = false;
      }
    }
    update();
  }

  onChnagedTaxAmountPr(String value) {
    if (value.isNotEmpty) {
      if (double.parse(value) >= 100) {
        taxPercentageController.text = '100';
      }
    }
  }

  onPressedInviteNewMember(BuildContext context, ProgressLoader pl) async {
    if (teamMemberNameController.text.isEmpty) {
      showSnackBar(
          title: 'Craete Team',
          message: 'Please Enter Name',
          bgColor: AppColors.red);
    } else if (teamMemberEmailController.text.isEmpty) {
      showSnackBar(
          title: 'Create Team',
          message: 'Please Enter email',
          bgColor: AppColors.red);
    } else if (teamMemberPhoneController.text.isEmpty) {
      showSnackBar(
          title: 'Create Team',
          message: 'Please Enter Phone Number',
          bgColor: AppColors.red);
    } else if (isSelectedRole == '') {
      showSnackBar(
          title: 'Create Team',
          message: 'Team Member Role.',
          bgColor: AppColors.red);
    } else {
      await pl.show();
      try {
        final res = await TeamMemberRepository.createTeamMember(
          businessDetail: appController.selectedBusiness?.id,
          role: isSelectedRole.toString().toLowerCase(),
          email: teamMemberEmailController.text,
          phoneNumber: teamMemberPhoneController.text,
          name: teamMemberNameController.text,
        );
        await pl.hide();
        update();
        appController.update();
        Get.back();
        Get.back();
        showSnackBar(
            title: 'Create Team',
            message:
                res?.data['message'] ?? 'Team member created successfully!');
      } catch (e) {
        await pl.hide();
        log(e.toString());
      }
    }
  }

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  onPressedCreateNewTeamMember() async {
    isUpdateMyTeam = false;
    teamMemberEmailController.clear();
    teamMemberPhoneController.clear();
    teamMemberNameController.clear();
    isSelectedRole = '';
    isTouchedRole = false;
    update();
    await Get.to(() => const CraeteNewTeamPage());
  }

  setTeamFormData(TeamMemberData team) async {
    for (var element in teamRoleList) {
      if (element['role'].toString().toLowerCase() ==
          team.role!.toLowerCase()) {
        element['isSelected'] = true;
        isSelectedRole = element['role'];
      }
    }
    isUpdateMyTeam = true;
    teamMemberEmailController.text = team.email ?? '';
    teamMemberPhoneController.text = team.mobileNumber ?? '';
    teamMemberNameController.text = team.name ?? '';
    selectedTeamMemberId = team.id!;
    roleController.text = isSelectedRole;

    isTouchedRole = false;
    update();
    await Get.to(() => const CraeteNewTeamPage());
  }

  onPressedupdateTeamData(BuildContext context, ProgressLoader pl) async {
    if (isSelectedRole == '') {
      showSnackBar(
          title: 'Update Team',
          message: 'Please Select Team Member Role.',
          bgColor: AppColors.red);
    } else {
      await pl.show();
      try {
        final res = await TeamMemberRepository.updateTeamMember(
          teamMemberId: selectedTeamMemberId,
          businessDetail: appController.selectedBusiness?.id,
          role: isSelectedRole.toString().toLowerCase(),
          email: teamMemberEmailController.text,
          phoneNumber: teamMemberPhoneController.text,
          name: teamMemberNameController.text,
        );
        await pl.hide();
        update();
        appController.update();
        Get.back();
        Get.back();
        // Navigator.pushReplacement(context,
        //     MaterialPageRoute(builder: (context) => const MyTeamPage()));
        showSnackBar(
            title: 'Team Team', message: 'Team member updated successfully!');
      } catch (e) {
        await pl.hide();
        log(e.toString());
      }
    }
  }

  openSwitchAccountSheet() {
    Get.bottomSheet(
      const SwitchAccountBottomsheet(),
      isScrollControlled: true,
    );
  }

  openEditProfileSheet() {
    businessNameController.text = appController.selectedBusiness?.name ?? '';
    Get.bottomSheet(
      const EditProfileBottomsheet(),
      isScrollControlled: true,
    );
  }

  openBusinessAddressSheet() {
    setBusinessAddress();
    Get.bottomSheet(
      const BusinessAddressBottomsheet(),
      isScrollControlled: true,
    );
  }

  openBusinessIdentificationSheet() {
    setBusinessIdentification();
    Get.bottomSheet(
      const BusinessIdentificationBottomsheet(),
      isScrollControlled: true,
    );
  }

  openBusinessContactDetailSheet() {
    setBusinessContactDetails();
    Get.bottomSheet(
      const BusinessContactDetailsheet(),
      isScrollControlled: true,
    );
  }

  openBusinessGstDetailSheet() {
    setBusinessGstDetails();
    Get.bottomSheet(
      const BusinessGstBottomsheet(),
      isScrollControlled: true,
    );
  }

  openPaymentMethodSheet() {
    Get.bottomSheet(
      const PaymentMethodSheet(),
      isScrollControlled: true,
    );
  }

  openBankInfoBottomsheet({String? page}) {
    isUpdatePaymentOption = false;
    bankNameController.clear();
    acctOwnerNameController.clear();
    acctNumController.clear();
    ifscCodeController.clear();
    branchNameController.clear();
    Get.bottomSheet(
      BankInfoBottomsheet(page: page),
      isScrollControlled: true,
    );
  }

  openPaypalBottomsheet({String? page}) {
    isUpdatePaymentOption = false;
    paypalNameController.clear();
    paypalIdController.clear();
    Get.bottomSheet(
      PaypalBottomsheet(page: page),
      isScrollControlled: true,
    );
  }

  openChequeBottomsheet({String? page}) {
    isUpdatePaymentOption = false;
    chequePayableNameController.clear();
    Get.bottomSheet(
      ChequeBottomsheet(page: page),
      isScrollControlled: true,
    );
  }

  openOtherPaymentBottomsheet({String? page}) {
    isUpdatePaymentOption = false;
    otherModeAddressController.clear();
    otherModeNameController.clear();
    otherModeAddressController.add(TextEditingController());
    otherModeNameController.add(TextEditingController());
    Get.bottomSheet(
      AnyOtherPaymentModeBottomSheet(page: page),
      isScrollControlled: true,
    );
  }

  openEditDeleteBottomSheet(String page, Map<String, dynamic> object) {
    Get.bottomSheet(
      EditDeleteActionBottomshet(page: page, object: object),
      isScrollControlled: true,
    );
  }

  openUpdateBankInfoBottomSheet(object) async {
    Get.back();
    bankNameController.text = object['bankName'];
    acctNumController.text = object['accountNumber'];
    acctOwnerNameController.text = object['accountHolderName'];
    ifscCodeController.text = object['IFSCCode'];
    branchNameController.text = object['branchName'];
    isUpdatePaymentOption = true;
    Get.bottomSheet(
        BankInfoBottomsheet(
          paymentMethodId: object['id'],
        ),
        isScrollControlled: true);
  }

  openUpdatePaypalBottomSheet(object) {
    Get.back();
    paypalNameController.text = object['accountHolderName'] ?? '';
    paypalIdController.text = object['id'] ?? '';
    isUpdatePaymentOption = true;
    Get.bottomSheet(
        PaypalBottomsheet(
          paymentMethodId: object['_id'],
        ),
        isScrollControlled: true);
  }

  openUpdateChequeBottomSheet(object) {
    Get.back();
    chequePayableNameController.text = object['accountHolderName'];
    chequeIdController.text = object['chequeId'];
    isUpdatePaymentOption = true;
    Get.bottomSheet(
        ChequeBottomsheet(
          paymentMethodId: object['id'],
        ),
        isScrollControlled: true);
  }

  openUpdateOtherPaymentBottomSheet(object) {
    Get.back();
    otherModeAddressController.clear();
    otherModeNameController.clear();
    otherModeAddressController.add(TextEditingController());
    otherModeNameController.add(TextEditingController());
    otherModeNameController[0].text = object['mode'];
    otherModeAddressController[0].text = object['address'];
    isUpdatePaymentOption = true;
    Get.bottomSheet(
      AnyOtherPaymentModeBottomSheet(
        paymentMethodId: object['id'],
      ),
      isScrollControlled: true,
    );
  }

  onPressedDeleteTeam() {
    // appController.myTeamList.removeAt(selectedIndex);
    // update();
    // appController.update();
  }

  onPressedCurencyAndLanguage() async {
    await Get.bottomSheet(
      const CurencyAndLanguageView(),
      isScrollControlled: true,
    );
    isOpenTemplateDesignAndSetting = !isOpenTemplateDesignAndSetting;
    update();
  }

  onPressedPredefinedInvoice() async {
    await Get.bottomSheet(
      const PredefinedInvoiceSettingView(),
      isScrollControlled: true,
    );
    isOpenTemplateDesignAndSetting = !isOpenTemplateDesignAndSetting;
    update();
  }

  onPressedEstimateSetting() async {
    isOpenTemplateDesignAndSetting = !isOpenTemplateDesignAndSetting;
    update();
  }

  final _languageList = <Map<String, String>>[
    {
      'image': 'assets/icons/hindi.svg',
      'language': 'Hindi',
    },
    {
      'image': 'assets/icons/english.svg',
      'language': 'English',
    },
    {
      'image': 'assets/icons/german.svg',
      'language': 'German',
    },
    {
      'image': 'assets/icons/spanish.svg',
      'language': 'Spanish',
    },
    {
      'image': 'assets/icons/french.svg',
      'language': 'French',
    },
    {
      'image': 'assets/icons/italian.svg',
      'language': 'Italian',
    },
  ].obs;

  List<Map<String, String>> get languageList => _languageList.value;

  set languageList(List<Map<String, String>> value) =>
      _languageList.value = value;
  Map<String, String> selectedLanguage = {
    'image': 'assets/icons/hindi.svg',
    'language': 'Hindi',
  };
  Map<String, String>? currentLanguage = {
    'image': 'assets/icons/hindi.svg',
    'language': 'Hindi',
  };

  final _isOpenSecurity = false.obs;

  bool get isOpenSecurity => _isOpenSecurity.value;

  set isOpenSecurity(bool value) => _isOpenSecurity.value = value;

  final _isOpenWitTouchId = true.obs;

  bool get isOpenWitTouchId => _isOpenWitTouchId.value;

  set isOpenWitTouchId(bool value) => _isOpenWitTouchId.value = value;
  bool selectedIsOpenWithTouchId = true;
  bool? isSwitched;

  final _touchIdTimeList = <String>[
    'Always',
    'After 1 min.',
    'After 2 min.',
    'After 3 min.',
    'After 4 min.',
    'After 5 min.',
  ].obs;

  List<String> get touchIdTimeList => _touchIdTimeList.value;

  set touchIdTimeList(List<String> value) => _touchIdTimeList.value = value;
  String touchIdTime = 'Always';

  backFromAutoLock() {
    if (isSwitched == true) {
      isOpenWitTouchId = !isOpenWitTouchId;
      isSwitched = null;
      Get.back();
    } else {
      Get.back();
    }
  }

  saveAutoLockData() {
    selectedIsOpenWithTouchId = isOpenWitTouchId;
    isSwitched = null;
    Get.back();
  }

  final _isPassVisible = true.obs;

  bool get isPassVisible => _isPassVisible.value;

  set isPassVisible(bool value) => _isPassVisible.value = value;

  final _isNPassVisible = true.obs;

  bool get isNPassVisible => _isNPassVisible.value;

  set isNPassVisible(bool value) => _isNPassVisible.value = value;

  final _isCNPassVisible = true.obs;

  bool get isCNPassVisible => _isCNPassVisible.value;

  set isCNPassVisible(bool value) => _isCNPassVisible.value = value;

  changePassword(ProgressLoader pl) async {
    if (changePasswordFormKey.currentState!.validate()) {
      await pl.show();
      try {
        Response? res = await AuthRepository.changePassword(
          oldPassword: passController.text,
          newPassword: newPassController.text,
          confirmPassword: cNewPassController.text,
        );
        await pl.hide();
        if (res?.data['status'] == true) {
          passController.clear();
          newPassController.clear();
          cNewPassController.clear();
          Get.back();
          update();
          showSnackBar(
            title: 'Change Password',
            message: res?.data?['message'] ?? 'Password change successfully!',
          );
        } else {
          showSnackBar(
            title: 'Change Password',
            message: res?.data?['message'] ?? 'Password change successfully!',
          );
        }
      } on DioException catch (e) {
        await pl.hide();
        log('Change Password == DIO EXCEPTION == ${e.response}');
        showSnackBar(
          title: 'Change Password',
          message:
              e.response?.data['message']?.toString() ?? 'Something went wrong',
          bgColor: AppColors.red,
        );
      } catch (e) {
        log('Change Password == ERROR == $e');
      }
    }
  }

  final _isTwoStepVerificationOn = true.obs;

  bool get isTwoStepVerificationOn => _isTwoStepVerificationOn.value;

  set isTwoStepVerificationOn(bool value) =>
      _isTwoStepVerificationOn.value = value;
  bool selectedTwoStepVerification = true;
  bool? isTSVSwitched;

  backFromTwoStepVerificaion() {
    if (isTSVSwitched == true) {
      isTwoStepVerificationOn = !isTwoStepVerificationOn;
      isTSVSwitched = null;
      Get.back();
    } else {
      Get.back();
    }
  }

  saveTSVData() {
    selectedTwoStepVerification = isTwoStepVerificationOn;
    isTSVSwitched = null;
    Get.back();
  }

  void editbusinessImageInfo(ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await BusinessDetailsRepository.updateBusinessDetails(
        businessId: appController.selectedBusiness!.id,
        businessName: businessNameController.text,
        logo: businessLogoImagePath,
      );
      await appController.getAllBusinessInfo();
      await pl.hide();
      businessLogoImagePath = null;
      update();
      appController.update();
      homePageController.update();
      Get.back();
      showSnackBar(
          title: 'Business',
          message:
              res?.data['message'] ?? 'Business details update successfully!');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
          title: 'Business',
          message:
              e.response?.data['message']?.toString() ?? 'Something went wrong',
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  removeBusinessImage() async {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: false);
    await pl.show();
    try {
      final res = await BusinessDetailsRepository.removeBusinessImage(
        businessID: appController.selectedBusiness?.id ?? '',
      );
      await appController.getAllBusinessInfo();
      await pl.hide();
      businessLogoImagePath = null;
      update();
      appController.update();
      Get.back();
      showSnackBar(
          title: 'Business',
          message:
              res?.data['message'] ?? 'Business details update successfully!');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
          title: 'Business',
          message:
              e.response?.data['message']?.toString() ?? 'Something went wrong',
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  final _documentTypeList = <String>[
    'Invoice',
    'Estimate',
    'Delivery Note',
    'Purchase',
    'Expense',
  ].obs;

  List<String> get documentTypeList => _documentTypeList.value;

  set documentTypeList(List<String> value) => _documentTypeList.value = value;

  onDropSelect(String value, int index) {
    if (docTypeList[index] != '') {
      if (docTypeList.length - 1 == index) {
        docTypeList[index] = value;
        headLineControllerList[index].clear();
        noteControllerList[index].clear();
        update();
      } else {
        docTypeList.removeAt(index);
        headLineControllerList.removeAt(index);
        noteControllerList.removeAt(index);
        update();
      }
    } else {
      docTypeList[index] = value;
      headLineControllerList[index].clear();
      noteControllerList[index].clear();
      update();
    }
  }

  final _textsWidgetList = <Widget>[].obs;

  List<Widget> get textsWidgetList => _textsWidgetList.value;

  set textsWidgetList(List<Widget> value) => _textsWidgetList.value = value;

  List<String> docTypeList = [''];

  List<SupportData>? supportDataList = [];

  List<TextEditingController> headLineControllerList = [
    TextEditingController()
  ];

  List<TextEditingController> noteControllerList = [TextEditingController()];

  saveTextData() {
    try {
      if (docTypeList.last != '') {
        if (docTypeList.last == '') {
          showSnackBar(
              title: 'Texts',
              message: 'Please Select Document Type',
              bgColor: AppColors.red);
        } else if (headLineControllerList.last.text.isEmpty) {
          showSnackBar(
              title: 'Texts',
              message: 'Please Enter Headline',
              bgColor: AppColors.red);
        } else if (noteControllerList.last.text.isEmpty) {
          showSnackBar(
              title: 'Texts',
              message: 'Please Enter Note',
              bgColor: AppColors.red);
        } else {
          docTypeList.add('');
          headLineControllerList.add(TextEditingController());
          noteControllerList.add(TextEditingController());
        }
      } else {
        if (docTypeList.last == '') {
          showSnackBar(
              title: 'Texts',
              message: 'Please Select Document Type',
              bgColor: AppColors.red);
        } else if (headLineControllerList.last.text.isEmpty) {
          showSnackBar(
              title: 'Texts',
              message: 'Please Enter Headline',
              bgColor: AppColors.red);
        } else if (noteControllerList.last.text.isEmpty) {
          showSnackBar(
              title: 'Texts',
              message: 'Please Enter Note',
              bgColor: AppColors.red);
        } else {
          docTypeList.add('');
          headLineControllerList.add(TextEditingController());
          noteControllerList.add(TextEditingController());
        }
      }
      update();
    } catch (e) {
      log('SAVE TEXT DATA ERROR :: $e');
    }
  }

  deleteBusinessWarningDialog(ProgressLoader pl) {
    Get.defaultDialog(
      radius: 7.r,
      backgroundColor: AppColors.white,
      titlePadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.symmetric(horizontal: 30.w),
      title: '',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Assets.icons.icDeleteWhite.svg(
            color: AppColors.red,
            height: 30.h,
            width: 30.w,
          ),
          Gap(20.h),
          Text(
            'Delete Business Profile',
            style: TextStyles.bold(
              20.sp,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
          Gap(14.h),
          Text(
            'Are you sure you want to delete your business profile?',
            textAlign: TextAlign.center,
            style: TextStyles.medium(
              18.sp,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
          Gap(40.h),
          CommonButton(
            onPressed: () async {
              Get.back();
              await deleteBusiness(pl);
            },
            color: AppColors.red,
            radius: 30.r,
            widget: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Assets.icons.icDeleteWhite.svg(),
                Gap(5.w),
                Text(
                  'Delete',
                  style: TextStyles.medium(
                    18.sp,
                    fontColor: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text(
              'Cancel',
              style: TextStyles.medium(
                16.sp,
                fontColor: AppColors.grey929da9,
              ),
            ),
          ),
        ],
      ),
    );
    // Get.bottomSheet(
    //   CommonDeleteWarningBottomSheet(
    //     title: 'Are You Sure To Delete Business ? ',
    //     onCancel: () {
    //       Get.back();
    //     },
    //     onClose: () {
    //       Get.back();
    //     },
    //     onDelete: () async {
    //       Get.back();
    //       await deleteBusiness(pl);
    //     },
    //   ),
    //   isScrollControlled: true,
    // );
  }

  deleteBusiness(ProgressLoader pl) async {
    await pl.show();
    try {
      await BusinessDetailsRepository.deleteBusiness(
          businessID: StorageService.getBusinessId());
      await appController.getAllBusinessInfo();
      if (appController.businessesList.isNotEmpty) {
        appController.selectedBusiness = appController.businessesList[0];
        StorageService.saveBusinessId(appController.businessesList[0].id!);
        homePageController.selectedDashboardTab = DashboardTab.invoice;
        update();
        homePageController.onInit();
        await pl.hide();
        Get.offAllNamed(Routes.HOME_PAGE);
        appController.update();
        showSnackBar(
            title: 'Business', message: 'Business deleted successfully');
      } else {
        await pl.hide();
        Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
        appController.showToast('Business deleted successfully');
        // showSnackBar(
        //     title: 'Business', message: 'Business deleted successfully');
      }
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE BUSINESS == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE BUSINESS == ERROR == $e');
    }
  }

  logOutWarningSheet() {
    Get.bottomSheet(
      LogOutWarningSheet(
        onCancel: () {
          Get.back();
        },
        onClose: () {
          Get.back();
        },
        onLogout: () async {
          await AuthRepository.logout();
        },
      ),
      isScrollControlled: true,
    );
  }

  List<SearchAddress> searchedLocation = [];
  bool isLoadSearchAPI = false;
  bool isSelectedLocation = false;

  fetchSearchLocation({String value = ''}) async {
    isLoadSearchAPI = true;
    try {
      if (StorageService.getBusinessId() == '') return;
      SearchLocationModel? res =
          await appController.searchLocationFromAPI(value);
      searchedLocation = res?.addresses ?? [];
      isLoadSearchAPI = false;
      update();
    } on DioException catch (e) {
      log('GET ALL CLIENTS :: DIO EXCEPTION => $e');
      isLoadSearchAPI = false;
      update();
    } catch (e) {
      log('GET ALL CLIENTS :: ERROR => $e');
      isLoadSearchAPI = false;
      update();
    }
    return null;
  }

  final _gstNumberIsValid = false.obs;

  bool get gstNumberIsValid => _gstNumberIsValid.value;

  set gstNumberIsValid(bool value) => _gstNumberIsValid.value = value;

  bool _validateGSTNumber(String gstNumber) {
    RegExp regex =
        RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
    return regex.hasMatch(gstNumber);
  }

  String? gstValidator(String? value) {
    if (value?.isEmpty == true) {
      gstNumberIsValid = false;
      return 'GST Number cannot be empty';
    } else if (!_validateGSTNumber(value!)) {
      gstNumberIsValid = false;
      return 'Invalid GST Number';
    }
    gstNumberIsValid = true;
    return null;
  }

  GlobalKey<FormState> taxFormKey = GlobalKey<FormState>();

  String? validator(String? val, String type) {
    if (val == null || val.isEmpty) {
      return '$type is Required';
    }
    return null;
  }

  /// ################ GET SUPPORT (GET LIST & CREATE NEW) ** START ################
  GlobalKey<FormState> supportFormKey = GlobalKey<FormState>();
  int selectedSupportIndex = 0;
  RxBool isSupportLoading = false.obs;
  List supportList = [];
  TextEditingController sEmailController = TextEditingController();
  TextEditingController sSubjectController = TextEditingController();
  TextEditingController sDescriptionController = TextEditingController();
  String sAttachImage = '';

  createSupport(ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await GetSupportRepository.createSupport(
        email: sEmailController.text,
        subject: sSubjectController.text,
        description: sDescriptionController.text,
        attachmentImage: sAttachImage,
      );
      sEmailController.clear();
      sSubjectController.clear();
      sDescriptionController.clear();
      sAttachImage = '';
      Get.back();
      showSnackBar(
          title: 'Create support',
          message:
              res?.data['message'] ?? 'Support request sent successfully!');
      await pl.hide();
      update();
      await getSupportList();
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE SUPPORT == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('CREATE SUPPORT == ERROR == $e');
    }
  }

  getSupportList() async {
    isSupportLoading.value = true;
    // update();
    try {
      final res = await GetSupportRepository.getSupports(
        status: selectedSupportIndex == 0 ? 'open' : 'close',
        businessId: StorageService.getBusinessId(),
      );
      supportDataList = res?.data ?? [];
      isSupportLoading.value = false;
      update();
    } on DioException catch (e) {
      supportDataList?.clear();
      isSupportLoading.value = false;
      update();
      log('GET SUPPORT LIST == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      supportDataList?.clear();
      isSupportLoading.value = false;
      update();
      log('GET SUPPORT LIST == ERROR == $e');
    }
  }

  /// ################ GET SUPPORT (GET LIST & CREATE NEW) ** END ################

  /// ################ FEEDBACK ** START ################
  String selectedFeedbackIconId = 'fbIc5';
  List<Map<String, dynamic>> feedbackIconList = [
    {
      'id': 'fbIc1',
      'icon': 'assets/icons/ic_fb1.svg',
    },
    {
      'id': 'fbIc2',
      'icon': 'assets/icons/ic_fb2.svg',
    },
    {
      'id': 'fbIc3',
      'icon': 'assets/icons/ic_fb3.svg',
    },
    {
      'id': 'fbIc4',
      'icon': 'assets/icons/ic_fb4.svg',
    },
    {
      'id': 'fbIc5',
      'icon': 'assets/icons/ic_fb5.svg',
    }
  ];
  Map<int, Color> colorMap = {
    0: AppColors.red,
    1: AppColors.orange.withOpacity(0.5),
    2: AppColors.orange,
    3: AppColors().dynamicThemeColor.withOpacity(0.5),
    4: AppColors().dynamicThemeColor,
  };
  TextEditingController feedbackController = TextEditingController();
  List<String> selectedFeedbackTypeList = [];
  final List<String> feedBackTypeList = [
    'Good',
    'Easy Invoicing',
    'Invoice Errors',
    'Custom Templates',
    'User Friendly',
    'Token Management',
    'Great Support',
    'Real-Time Sync',
    'Tax Calculations',
    'Template Issues',
    'Other',
  ];
  final InAppReview inAppReview = InAppReview.instance;

  String androidId = 'com.invoice.maker';
  String iosId = 'com.app.mintinvoices';

  checkAvailability() async {
    try {
      StorageService.saveRateStatus(true);
      bool isAvailable = await inAppReview.isAvailable();
      if (isAvailable) {
        // await inAppReview.requestReview();
        await inAppReview.openStoreListing(
          appStoreId: Platform.isIOS ? iosId : androidId,
        );
      } else {
        log('InAppReview is not available');
      }
    } catch (e) {
      log('CHECK AVAILABILITY ERROR == $e');
    }
  }

  onSubmitFeedback(ProgressLoader pl) async {
    await pl.show();
    try {
      if (selectedFeedbackIconId == 'fbIc4' ||
          selectedFeedbackIconId == 'fbIc5') {
        await checkAvailability();
      } else {
        if (selectedFeedbackTypeList.isEmpty) {
          showSnackBar(
              title: 'Feedback',
              message: 'Please select feedback category',
              bgColor: AppColors.red);
        } else {
          await feedbackAPi(pl);
        }
      }
      StorageService.saveRateStatus(true);
      await pl.hide();
    } on DioException catch (e) {
      await pl.hide();
      log('ON SUBMIT FEEDBACK == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('ON SUBMIT FEEDBACK == ERROR == $e');
    }
  }

  Future<void> feedbackAPi(ProgressLoader pl) async {
    try {
      await pl.show();
      final res = await FeedbackRepository.sendFeedbackApi(
        title: selectedFeedbackTypeList
            .toString()
            .replaceAll('[', '')
            .replaceAll(']', ''),
        description: feedbackController.text,
      );
      await pl.hide();
      update();
      appController.update();
      feedbackController.clear();
      selectedFeedbackTypeList.clear();
      selectedFeedbackIconId = 'fbIc5';
      Get.back();
      showSnackBar(
          title: 'Feed back', message: 'Feedback submitted successfully!');
    } catch (e) {
      await pl.hide();
      log(e.toString());
    }
  }

  alreadyPurchasedDialog() {
    Get.defaultDialog(
      radius: 20.r,
      contentPadding: EdgeInsets.zero,
      title: '',
      titlePadding: EdgeInsets.zero,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Assets.icons.alreadyPurchased.svg(
            height: 100.h,
            width: 100.w,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 35.w),
            child: Text(
              'You’ve Already Purchased This Subscription.',
              textAlign: TextAlign.center,
              style: TextStyles.bold(
                20.sp,
                fontColor: AppColors.black,
              ),
            ),
          ),
          Gap(14.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 35.w),
            child: Text(
              'Enjoy all the premium features you need with complete ease!',
              textAlign: TextAlign.center,
              style: TextStyles.medium(
                16.sp,
                fontColor: AppColors.grey929da9,
              ),
            ),
          ),
          Gap(20.h),
          Container(
            height: 60.h,
            width: Get.width,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: AppColors.transparent,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xffDAE5F0)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20.w),
                    child: Text(
                      'Plan',
                      style: TextStyles.medium(
                        16.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                  ),
                ),
                const VerticalDivider(),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: Text(
                      (RevenueCatService.identifire ?? '')
                              .toLowerCase()
                              .contains('month')
                          ? '${RevenueCatService.planName ?? ''} (Monthly)'
                          : (RevenueCatService.identifire ?? '')
                                  .toLowerCase()
                                  .contains('year')
                              ? '${RevenueCatService.planName ?? ''} (Yearly)'
                              : RevenueCatService.planName ?? '',
                      style: TextStyles.medium(
                        14.sp,
                        fontColor: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(10.h),
          Container(
            height: 60.h,
            width: Get.width,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: AppColors.transparent,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xffDAE5F0)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20.w),
                    child: Text(
                      'Next Billing Date ',
                      style: TextStyles.medium(
                        16.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                  ),
                ),
                const VerticalDivider(),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: Text(
                      DateFormat('dd/MM/yyyy')
                          .format(RevenueCatService.lastDate ?? DateTime.now()),
                      style: TextStyles.medium(
                        14.sp,
                        fontColor: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CommonButton(
              onPressed: () {
                Get.back();
              },
              widget: Text(
                'Cancel',
                style: TextStyles.semiBold(
                  18.sp,
                  fontColor: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
