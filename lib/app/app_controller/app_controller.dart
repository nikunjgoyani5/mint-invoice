// ignore_for_file: invalid_use_of_protected_member

import 'dart:convert';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_device_identifier/mobile_device_identifier.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../exports.dart';
import '../../main.dart';
import '../data/firebase_config.dart';
import '../data/models/all_clients_of_business_response_model.dart';
import '../data/models/all_product_reaponse.dart';
import '../data/models/all_service_response_model.dart';
import '../data/models/all_tax_model.dart';
import '../data/models/delivery_note_model.dart';
import '../data/models/estimate_list_response_model.dart';
import '../data/models/expense_model.dart';
import '../data/models/invoice_list_response_model.dart';
import '../data/models/payment_method_details_response_model.dart';
import '../data/models/pdf_model.dart';
import '../data/models/search_location_model.dart';
import '../data/models/supplier_model.dart';
import '../data/models/user_model.dart';
import '../data/repositories/clients_repository.dart';
import '../data/repositories/invoice_repository.dart';
import '../data/repositories/payment_details_repository.dart';
import '../data/repositories/product_repository.dart';
import '../data/repositories/service_repository.dart';
import '../data/repositories/subscription_repository.dart';
import '../data/repositories/supplier_repository.dart';
import '../data/repositories/tax_repository.dart';
import '../data/repositories/user_repository.dart';
import '../modules/home_page/controllers/home_page_controller.dart';
import '../modules/home_page/views/home_page_view.dart';
import '../modules/settings_page/controllers/settings_page_controller.dart';
import '../service/in_app_purchase_rc.dart';
import '../service/notification_services/one_signal_notification_service.dart';
import '../service/pdfService/pdf_service.dart';
import '../theme/common_widget/common_snack_bar.dart';

class ProductCollectionViewModel {
  final int? productListCount;
  final String? name;
  String? thumbnail;
  bool? isSelected;
  List<Product>? product;
  List<ServiceData>? services;

  ProductCollectionViewModel(
      {this.productListCount,
      this.name,
      this.isSelected = false,
      this.thumbnail,
      this.product,
      this.services});
}

class TeamModel {
  String name;
  String email;
  String phone;
  String role;

  TeamModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });
}

final appController = Get.find<AppController>();

class AppController extends GetxController {
  int moduleCreateCount = 0;

  final TextEditingController streetAddressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController postalCodeController = TextEditingController();
  final TextEditingController countryController = TextEditingController();

  void clearAddressControllers() {
    streetAddressController.clear();
    cityController.clear();
    stateController.clear();
    postalCodeController.clear();
    countryController.clear();
    update();
  }

  onPressContinueLocationSheet() {
    /*if (streetAddressController.text.isEmpty) {
      Get.snackbar('Business', 'Please Enter Street Address');
    } else if (cityController.text.isEmpty) {
      Get.snackbar('Business', 'Please Enter City');
    } else if (postalCodeController.text.isEmpty) {
      Get.snackbar('Business', 'Please Enter Postal Code');
    } else if (stateController.text.isEmpty) {
      Get.snackbar('Business', 'Please Enter State');
    } else*/
    if (countryController.text.isEmpty) {
      showSnackBar(
          title: 'Business Details!',
          message: 'Please Enter Country',
          bgColor: AppColors.red);
    } else {
      Get.back();
      update();
    }
    // (streetAddressController.text.isEmpty ||
    //         cityController.text.isEmpty ||
    //         postalCodeController.text.isEmpty ||
    //         stateController.text.isEmpty ||
    //         countryController.text.isEmpty)
    //     ? null
    //     : Get.back();
  }

  final _user = Rx<Users?>(null);

  Users? get user => _user.value;

  set user(Users? value) => _user.value = value;

  // for Country Pick
  final _country = Rx<Country?>(Country(
    phoneCode: '91',
    countryCode: 'IN',
    e164Sc: -1,
    geographic: true,
    level: -1,
    name: 'India',
    example: '9123456789',
    displayName: 'India',
    displayNameNoCountryCode: 'India',
    e164Key: '',
  ));

  Country? get country => _country.value;

  set country(Country? value) => _country.value = value;

  final _userBusinessList = <BusinessInfo>[].obs;

  List<BusinessInfo> get userBusinessList => _userBusinessList.value;

  set userBusinessList(List<BusinessInfo> value) =>
      _userBusinessList.value = value;

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  final _collectionList = <ProductCollectionViewModel>[].obs;

  List<ProductCollectionViewModel> get collectionList => _collectionList;

  set collectionList(List<ProductCollectionViewModel> value) =>
      _collectionList.value = value;

  final _businessesList = <BusinessInfo>[].obs;

  List<BusinessInfo> get businessesList => _businessesList;

  set businessesList(List<BusinessInfo> value) => _businessesList.value = value;

  final _selectedBusiness = Rx<BusinessInfo?>(null);

  BusinessInfo? get selectedBusiness => _selectedBusiness.value;

  set selectedBusiness(BusinessInfo? value) => _selectedBusiness.value = value;

  final _businessClients = <BusinessClient>[].obs;

  List<BusinessClient> get businessClients => _businessClients;

  set businessClients(List<BusinessClient> value) =>
      _businessClients.value = value;

  final _businessSupplier = <SupplierData>[].obs;
  List<SupplierData> get businessSupplier => _businessSupplier.value;
  set businessSupplier(List<SupplierData> value) =>
      _businessSupplier.value = value;

  final _businessProducts = <Product>[].obs;
  List<Product> get businessProducts => _businessProducts;
  set businessProducts(List<Product> value) => _businessProducts.value = value;

  final _businessServices = <ServiceData>[].obs;
  List<ServiceData> get businessServices => _businessServices;
  set businessServices(List<ServiceData> value) =>
      _businessServices.value = value;

  final _businessInvoiceList = <InvoiceData>[].obs;
  List<InvoiceData> get businessInvoiceList => _businessInvoiceList.value;
  set businessInvoiceList(List<InvoiceData> value) =>
      _businessInvoiceList.value = value;

  final _businessEstimateList = <EstimateData>[].obs;
  List<EstimateData> get businessEstimateList => _businessEstimateList.value;
  set businessEstimateList(List<EstimateData> value) =>
      _businessEstimateList.value = value;

  final _businessDeliveryList = <DeliveryNoteData>[].obs;
  List<DeliveryNoteData> get businessDeliveryList =>
      _businessDeliveryList.value;
  set businessDeliveryList(List<DeliveryNoteData> value) =>
      _businessDeliveryList.value = value;

  final _expenseList = <ExpenseData>[].obs;
  List<ExpenseData> get expenseList => _expenseList.value;
  set expenseList(List<ExpenseData> value) => _expenseList.value = value;

  final _attributesList = <String>[].obs;
  List<String> get attributesList => _attributesList;
  set attributesList(List<String> value) => _attributesList.value = value;

  final _allPaymentMethod = PaymentMethodDetailsModel().obs;
  PaymentMethodDetailsModel get allPaymentMethod => _allPaymentMethod.value;
  set allPaymentMethod(PaymentMethodDetailsModel value) =>
      _allPaymentMethod.value = value;

  final _bankInfo = <Map<String, dynamic>>[].obs;
  List<Map<String, dynamic>> get bankInfo => _bankInfo.value;
  set bankInfo(List<Map<String, dynamic>> value) => _bankInfo.value = value;

  final _paypalInfo = <Map<String, dynamic>>[].obs;
  List<Map<String, dynamic>> get paypalInfo => _paypalInfo.value;
  set paypalInfo(List<Map<String, dynamic>> value) => _paypalInfo.value = value;

  final _chequeInfo = <Map<String, dynamic>>[].obs;
  List<Map<String, dynamic>> get chequeInfo => _chequeInfo.value;
  set chequeInfo(List<Map<String, dynamic>> value) => _chequeInfo.value = value;

  final _otherPaymentInfo = <Map<String, dynamic>>[].obs;
  List<Map<String, dynamic>> get otherPaymentInfo => _otherPaymentInfo.value;
  set otherPaymentInfo(List<Map<String, dynamic>> value) =>
      _otherPaymentInfo.value = value;

  final _isAppliedTaxInInvoice = false.obs;
  bool get isAppliedTaxInInvoice => _isAppliedTaxInInvoice.value;
  set isAppliedTaxInInvoice(bool value) => _isAppliedTaxInInvoice.value = value;

  final _deviceId = Rx<String?>(null);
  String? get deviceId => _deviceId.value;
  set deviceId(String? value) => _deviceId.value = value;

  //
  // final _appliedTaxList = <Map<String, dynamic>>[].obs;
  // List<Map<String, dynamic>> get appliedTaxList => _appliedTaxList.value;
  // set appliedTaxList(List<Map<String, dynamic>> value) =>
  //     _appliedTaxList.value = value;

  final _appliedTaxList1 = <TaxData>[].obs;

  List<TaxData> get appliedTaxList1 => _appliedTaxList1.value;

  set appliedTaxList1(List<TaxData> value) => _appliedTaxList1.value = value;

  final _taxYearBegins = DateTime.now().obs;

  get taxYearBegins => _taxYearBegins.value;

  set taxYearBegins(value) => _taxYearBegins.value = value;

  final _isAPiLoading = false.obs;

  bool get isAPiLoading => _isAPiLoading.value;

  set isAPiLoading(bool value) => _isAPiLoading.value = value;

  AllProductResponseModel? allProductResponseModel;

  String get currencySymbol => StorageService.getCurrencyIconAndCode() ?? '';

  // '${selectedBusiness?.annualRevenue?.currency?.symbol ?? '\$'} ${selectedBusiness?.annualRevenue?.currency?.code ?? ''}';

  String get currencySymbolOnly => StorageService.getCurrency()?.symbol ?? '';

  // '${selectedBusiness?.annualRevenue?.currency?.symbol}';
  final _pdfPath = ''.obs;

  get pdfPath => _pdfPath.value;

  set pdfPath(value) => _pdfPath.value = value;

  final _isPsfShow = false.obs;

  bool get isPsfShow => _isPsfShow.value;

  set isPsfShow(bool value) => _isPsfShow.value = value;

  final _isShowCristTheme = false.obs;

  bool get isShowCristTheme => _isShowCristTheme.value;

  set isShowCristTheme(bool value) => _isShowCristTheme.value = value;

  final _isShowNewIAP = false.obs;
  bool get isShowNewIAP => _isShowNewIAP.value;
  set isShowNewIAP(bool value) => _isShowNewIAP.value = value;

  final _onbordingAfterSplash = false.obs;
  bool get onbordingAfterSplash => _onbordingAfterSplash.value;
  set onbordingAfterSplash(bool value) => _onbordingAfterSplash.value = value;

  final _isShowGuestMode = false.obs;
  bool get isShowGuestMode => _isShowGuestMode.value;
  set isShowGuestMode(bool value) => _isShowGuestMode.value = value;

  final _isUserGuest = false.obs;
  bool get isUserGuest => _isUserGuest.value;
  set isUserGuest(bool value) => _isUserGuest.value = value;

  final _isLoginAnonymous = true.obs;
  bool get isLoginAnonymous => _isLoginAnonymous.value;
  set isLoginAnonymous(bool value) => _isLoginAnonymous.value = value;

  final _isShowSplashAdAfterIAP = true.obs;
  bool get isShowSplashAdAfterIAP => _isShowSplashAdAfterIAP.value;
  set isShowSplashAdAfterIAP(bool value) =>
      _isShowSplashAdAfterIAP.value = value;

  final _isShowIntroAndIAP = false.obs;
  bool get isShowIntroAndIAP => _isShowIntroAndIAP.value;
  set isShowIntroAndIAP(bool value) => _isShowIntroAndIAP.value = value;

  final _isShowIAPOnSplash = true.obs;
  bool get isShowIAPOnSplash => _isShowIAPOnSplash.value;
  set isShowIAPOnSplash(bool value) => _isShowIAPOnSplash.value = value;

  final _withoutIAPUsingFeatureCount = 0.obs;
  int get withoutIAPUsingFeatureCount => _withoutIAPUsingFeatureCount.value;
  set withoutIAPUsingFeatureCount(int value) =>
      _withoutIAPUsingFeatureCount.value = value;

  final _selectedTempleteIndex = 3.obs;
  int get selectedTempleteIndex => _selectedTempleteIndex.value;
  set selectedTempleteIndex(int value) => _selectedTempleteIndex.value = value;

  final _iapScreenIndex = 2.obs;
  int get iapScreenIndex => _iapScreenIndex.value;
  set iapScreenIndex(int value) => _iapScreenIndex.value = value;

  final _offerScreenBtnName = 'No Payment Now'.obs;
  String get offerScreenBtnName => _offerScreenBtnName.value;
  set offerScreenBtnName(String value) => _offerScreenBtnName.value = value;

  final _iapScreenBtnName = 'Continue'.obs;
  String get iapScreenBtnName => _iapScreenBtnName.value;
  set iapScreenBtnName(String value) => _iapScreenBtnName.value = value;

  final _generateBackOfferCount = 5.obs;
  int get generateBackOfferCount => _generateBackOfferCount.value;
  set generateBackOfferCount(int value) =>
      _generateBackOfferCount.value = value;

  final _userSessionCount = 1.obs;
  int get userSessionCount => _userSessionCount.value;
  set userSessionCount(int value) => _userSessionCount.value = value;

  final _isOfferEveryTimeOnIAPBack = false.obs;
  bool get isOfferEveryTimeOnIAPBack => _isOfferEveryTimeOnIAPBack.value;
  set isOfferEveryTimeOnIAPBack(bool value) =>
      _isOfferEveryTimeOnIAPBack.value = value;

  showToast(String msg, {Color? textColor, Color? bgColor}) {
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: bgColor ?? Colors.black,
        textColor: textColor ?? Colors.white,
        fontSize: 16.0);
  }

  @override
  void onInit() {
    // userBusinessList = StorageService.getSwitchBusinessAccount();
    // log('userList :- $userBusinessList');
    // for (var i = 0; i < 5; i++) {
    //   _collectionList.add(
    //     ProductCollectionViewModel(
    //       productListCount: i + 1,
    //       name: 'Collection $i',
    //       isSelected: false,
    //       product: [],
    //       services: [],
    //     ),
    //   );
    // }
    attributesList = [
      'Size',
      'Color',
      'Material',
      'Weight',
      'Shape',
      'Texture',
      'Pattern',
      'Style',
      'Functionality',
      'Features',
      'Logo',
      'Packaging',
      'Fragrance',
      'Flavor',
      'Design',
      'Durability',
      'Certification',
      'Customization',
      'Warranty',
      'Eco-friendliness'
    ];
    facebookAppEvents.setAdvertiserTracking(enabled: true);
    OneSignalNotificationService.initOneSignalPlatformState();
    getDeviceId();
    getUserRole();
    super.onInit();
  }

  updateUserWithoutUsingIAPFeatureCount() async {
    try {
      Response? res = await UserRepository.getWithoutIAPUsingfeatureCount();
      log('UPDATE USER WITHOUT IAP FEATURE COUNT RESPONSE :- ${res?.data}');
      log('UPDATE USER WITHOUT IAP FEATURE COUNT :- ${res?.data['data']['withoutIAPUsingFeatureCounts']}');
      StorageService.saveWithoutIAPUsingFeatureCount(
          res?.data['data']['withoutIAPUsingFeatureCounts']);
    } catch (e) {
      log('UPDATE USER WITHOUT IAP FEATURE COUNT ERROR :- $e');
    }
    update();
  }

  getUserRole() async {
    if (!firebaseRemoteConfigService.isLoginAnonymous) {
      isUserGuest = StorageService.getUserRole() == 'guest';
      update();
    }
  }

  getDeviceId() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    // if (Platform.isAndroid) {
    final String? deviceIdT = await MobileDeviceIdentifier().getDeviceId();
    if (deviceIdT != null) {
      String finalId = base64Encode(deviceIdT.codeUnits);
      deviceId = finalId;
      log('Device Id :- $finalId');
    } else {
      log('Failed to fetch the unique Device ID');
    }
    // }
    /*else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceId = iosInfo.identifierForVendor;
      log('Device Id :- $deviceId');
    }*/
    update();
  }

  /// NEEL * THIS METHOD IS NOT USE IN WHOLE APP
  // void updateService(int index, ServiceData service) {
  //   businessServices[index] = service;
  //   update();
  // }

  /// NEEL * THIS METHOD IS NOT USE IN WHOLE APP
  // void updateProduct(int index, Product product) {
  //   appController.businessProducts[index] = product;
  //   update();
  // }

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

  bool isLocationPermissionGranted = false;

  Future<void> checkLocationPermission(ProgressLoader pl) async {
    var status = await Permission.location.status;
    var statusLA = await Permission.locationAlways.status;
    var statusLWIU = await Permission.locationWhenInUse.status;
    if (!status.isGranted || !statusLA.isGranted || !statusLWIU.isGranted) {
      await _requestLocationPermission(pl);
    } else {
      isLocationPermissionGranted = true;
      await fetchLocation(pl);
    }
  }

  Future<void> _requestLocationPermission(ProgressLoader pl) async {
    var status = await Permission.location.request();
    var statusLA = await Permission.locationAlways.request();
    var statusLWIU = await Permission.locationWhenInUse.request();
    if (status.isGranted || statusLWIU.isGranted || statusLA.isGranted) {
      isLocationPermissionGranted = true;
      await fetchLocation(pl);
      log('====== Bluetooth permission granted');
    } else {
      await openAppSettings();
      log('====== Bluetooth permission denied');
    }
    update();
  }

  fetchLocation(ProgressLoader pl) async {
    // if (status.isGranted || status2.isGranted) {
    try {
      if (await Geolocator.isLocationServiceEnabled()) {
        await pl.show();
        position = await LocationService.getCurrentPosition();
        await LocationService.decodeLocation();
        await pl.hide();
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
        await pl.hide();
        update();
        log('Latitude: ${position?.latitude}, longitude: ${position?.longitude}');
      } else {
        await pl.hide();
        await Geolocator.openLocationSettings();
        // Get.snackbar('Location', 'please turn on GPS first.');
      }
    } catch (e) {
      await pl.hide();
      log('$e');
    }
    // } else if (status.isPermanentlyDenied || status2.isPermanentlyDenied) {
    //   Geolocator.openLocationSettings();
    // }
  }

  Future<void> getSubscriptionStatus() async {
    try {
      if (subActive == true) {
        log('Update Subscription API Calling');
        log('Original App User Id :- ${RevenueCatService.customerInfoo?.originalAppUserId}');
        Response? updateSubscriptionRes =
            await SubscriptionRepository.updateSubscription(
                originalAppUserId:
                    RevenueCatService.customerInfoo?.originalAppUserId ?? '');
        log('Update Subscription API Response? :- $updateSubscriptionRes');
      }
      log('<<<<< API CALL = START = GET SUBSCRIPTION STATUS >>>>> ${DateTime.now().hour}:${DateTime.now().minute}');
      Response? res = await SubscriptionRepository.getSubscriptionStatus();
      log('##### GET SUBSCRIPTION STATUS ##### ${res?.data}');
      log('<<<<< API CALL = END = GET SUBSCRIPTION STATUS >>>>> ${DateTime.now().hour}:${DateTime.now().minute}');
      if (res?.data != null) {
        if (res?.data['data']['isSubscribe'] == true) {
          subActive = true;
        } else {
          subActive = false;
        }
      }
      if ((subActive ?? false)) {
        StorageService.saveSubStatus(true);
      } else {
        StorageService.saveSubStatus(false);
      }
      update();
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> getAllBusinessInfo() async {
    try {
      final res = await BusinessDetailsRepository.getAllBusinessDetails();
      businessesList.assignAll(res?.data ?? []);
      if (businessesList.isNotEmpty) {
        StorageService.saveIsBusinessCreated(true);
      } else {
        StorageService.saveIsBusinessCreated(false);
      }
      for (var element in businessesList) {
        if (element.id == StorageService.getBusinessId()) {
          selectedBusiness = element;
        }
      }
      if (selectedBusiness?.annualRevenue != null) {
        StorageService.saveCurrency(
          currencySymbol:
              selectedBusiness?.annualRevenue?.currency?.symbol ?? '',
          currencyCode: selectedBusiness?.annualRevenue?.currency?.code ?? '',
        );
      }
      if (Get.isRegistered<SettingsPageController>()) {
        SettingsPageController settingController = Get.find();
        settingController.update();
      }
    } catch (e) {
      log(e.toString());
    }
  }

  /// NEEL * THIS METHOD IS NOT USE IN WHOLE APP
  // Future<void> getBusinessInfo() async {
  //   String businesID = StorageService.getBusinessId();
  //   try {
  //     final res = await BusinessDetailsRepository.getBusinessDetails(businesID);
  //     selectedBusiness = res;
  //     log(selectedBusiness.toString());
  //     update();
  //   } catch (e) {
  //     log(e.toString());
  //   }
  // }

  Future<void> getAllTax() async {
    log('Business Id :- $selectedBusiness');
    try {
      final res = await TaxRepository.getAllTax(
          businessId: StorageService.getBusinessId());
      appliedTaxList1 = (res.data == null) ? [] : res.data!.tax!;
    } catch (e) {
      log('get All Tax Error :- ${e.toString()}');
    }
  }

  Future<void> getAllClientsOfCurrentBusiness() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await ClientsRepository.getAllClientsOfBusiness(
          id: StorageService.getBusinessId());
      businessClients.assignAll(res?.data ?? []);
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> getAllSupplierOfCurrentBusiness() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await SupplierRepository.getAllBusinessSupplier(
          id: StorageService.getBusinessId());
      businessSupplier.assignAll(res.data!.suppliers ?? []);
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> getAllProductsOfCurrentBusiness(String searchVal,
      {String? page}) async {
    isAPiLoading = true;
    businessProducts.clear();
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await ProductRepository.getAllProductsOfBusiness(
          id: StorageService.getBusinessId(),
          searchVal: searchVal,
          page: page ?? '1');
      businessProducts = res?.data ?? [];
      // businessProducts.assignAll(res.data ?? []);
      isAPiLoading = false;
      update();
    } catch (e) {
      isAPiLoading = false;
      log(e.toString());
    }
  }

  Future<void> getAllServicesOfCurrentBusiness() async {
    isAPiLoading = true;
    businessServices.clear();
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await ServiceRepository.getAllServicesOfBusiness(
        id: StorageService.getBusinessId(),
      );
      businessServices = res.data ?? [];
      // businessServices.assignAll(res.data ?? []);
      isAPiLoading = false;
    } catch (e) {
      isAPiLoading = false;
      log(e.toString());
    }
  }

  final _isBusinessListLoading = true.obs;

  bool get isBusinessListLoading => _isBusinessListLoading.value;

  set isBusinessListLoading(bool value) => _isBusinessListLoading.value = value;

  Future<void> getAllBusinessInvoices() async {
    isBusinessListLoading = true;
    update();
    if (Get.isRegistered<HomePageController>()) {
      HomePageController ctrl = Get.find();
      ctrl.update();
    }
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await InvoiceRepository.getAllInvoices(
          id: StorageService.getBusinessId());
      businessInvoiceList.assignAll(res?.data ?? []);
      update();
    } catch (e) {
      isBusinessListLoading = false;
      log(e.toString());
    }
    isBusinessListLoading = false;
    update();
  }

  clickViewAllBtn(String type) {
    if (type == 'Invoice') {
      Get.to(
        () => AllTypesInvoiceData(type: DashboardFilter.invoice),
      );
    } else if (type == 'Estimate') {
      Get.to(() => AllTypesInvoiceData(type: DashboardFilter.estimate));
    } else {
      Get.to(() => AllTypesInvoiceData(type: DashboardFilter.deliveryNote));
    }
  }

  getAllPaymentDetails() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await PaymentDetailsRepository.getAllPaymentMethod(
          id: StorageService.getBusinessId());
      appController.allPaymentMethod.data = res?.data;
      update();
    } catch (e) {
      log(e.toString());
    }
  }

  /// NEEL * THIS METHOD IS NOT USE IN WHOLE METHOD
  // void goToBusinessDetailsPage() {
  //   Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
  // }

  void closeKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  String getFirstLetter(String name) {
    List<String> nameParts = name.split(' ');
    String initials = '';

    for (String part in nameParts) {
      if (part.isNotEmpty) {
        initials += part[0].toUpperCase();
        if (initials.length == 2) break;
      }
    }

    return initials;
  }

  Future<File?> generate(
      {required TemplateArgument arguments, required PdfModel pdfModel}) async {
    File? pdfFile;
    ByteData bytes = await rootBundle.load(
      // StorageService.getTemplateId() == '1'
      // ? Assets.images.bg5.path
      // :
      Assets.images.serviceVector.path,
    );
    var background = bytes.buffer.asUint8List();

    if (pdfModel.templateId == 1) {
      await PdfService.generateGreenDesignTemplate(
        isPreview: arguments.isPreview,
        isInvoice: arguments.isInvoice,
        pdfModel: pdfModel,
        background: background,
      ).then((value) {
        pdfPath = value.path;
        pdfFile = value;
        return value;
      });
    } else if (pdfModel.templateId == 2) {
      await PdfService.generate3rdDesignTemplate(
        isPreview: arguments.isPreview,
        isInvoice: arguments.isInvoice,
        pdfModel: pdfModel,
        background: background,
      ).then((value) {
        pdfPath = value.path;
        pdfFile = value;
        return value;
      });
    } else if (pdfModel.templateId == 3) {
      await PdfService.generate4thDesignTemplate(
        isPreview: arguments.isPreview,
        isInvoice: arguments.isInvoice,
        pdfModel: pdfModel,
        background: background,
      ).then((value) {
        pdfPath = value.path;
        pdfFile = value;
        return value;
      });
    } else {
      await PdfService.generateGreyDesignTemplate(
        isPreview: arguments.isPreview,
        isInvoice: arguments.isInvoice,
        pdfModel: pdfModel,
        background: background,
      ).then((value) {
        pdfPath = value.path;
        pdfFile = value;
        return value;
      });
    }
    update();
    return pdfFile;
  }

  Future<SearchLocationModel?> searchLocationFromAPI(String searchQuery) async {
    try {
      final response = await http.get(
          Uri.parse(
              'https://api.radar.io/v1/search/autocomplete?query=$searchQuery&layers=place%2Cstreet%2Cneighborhood%2CpostalCode%2Clocality&limit=15'),
          headers: {
            'Authorization':
                'prj_live_pk_e6cc102efc32ced4de39e61566b1c17cf1449697'
          });
      log('response.statusCode :- ${response.statusCode}');
      if (response.statusCode == 200) {
        return SearchLocationModel.fromJson(jsonDecode(response.body));
      } else {
        log('Failed to load data');
        return null;
      }
    } catch (e) {
      log('Error getting location: $e');
      return Future.error(e);
    }
  }

  /// STRING AND DIGIT BOTH
  TextInputFormatter stringAndDigitTextFormat =
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9 -]'));

  /// ONLY STRING
  TextInputFormatter onlyStringTextInput =
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]'));

  /// ONLY DIGIT
  TextInputFormatter onlyDigitTextInput =
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'));

  /// ONLY DIGIT WITHOUT POINT
  TextInputFormatter digitWithoutPoint =
      FilteringTextInputFormatter.allow(RegExp(r'[0-9]'));

  /// EMAIL TEXT INPUT FORMAT
  TextInputFormatter emailTextInput =
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9@._-]'));

  /// WEBSITE TEXT INPUT FORMAT
  TextInputFormatter webTextInput =
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9:/._-]'));

  TextInputFormatter priceTextInput = FilteringTextInputFormatter.allow(
    RegExp(r'^\d+\.?\d{0,3}'),
  );

  TextInputFormatter digitsOnlyWithOnePoint =
      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'));
}

class TemplateArgument {
  final bool isPreview;
  final bool isInvoice;
  final bool? isShare;
  final bool? shareToMail;

  TemplateArgument({
    required this.isPreview,
    required this.isInvoice,
    this.isShare = false,
    this.shareToMail = false,
  });
}
