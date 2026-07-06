import 'dart:convert';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/pdf_model.dart';
import '../../preview_page/views/preview_page_view.dart';
import '../../../utils/firebase_events.dart';
import '../../../data/models/country_base_tax_model.dart';
import '../../../data/repositories/tax_repository.dart';
import '../../../theme/common_widget/invoice_level_tax_bottomsheet.dart/tax_listing_bottomsheet.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../../../exports.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/payment_method_details_response_model.dart';
import '../../../data/repositories/estimate_repository.dart';
import '../../../theme/common_widget/common_client_dialoge.dart';
import '../../../theme/common_widget/common_draft_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../create_invoice_page/views/create_invoice_page_view.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../product_list_page/views/batch/create_batch_view.dart';
import '../../product_list_page/views/batch_bottomsheet.dart';
import '../../product_list_page/views/product_quantity_sheet.dart';
import '../../service_list_page/views/service_quantity_sheet.dart';
import '../views/create_estimate_page_view.dart';

class CreateEstimatePageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController clientNameController = TextEditingController();
  TextEditingController estimateDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));
  TextEditingController dueDateController = TextEditingController(
      text: DateFormat('yMMMMd').format(DateTime.now().add(7.days)));
  TextEditingController estimateNumberController = TextEditingController();
  TextEditingController prefixController = TextEditingController(text: 'EST ');
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController businessNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController industryController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController flatAmountController = TextEditingController();
  TextEditingController taxLablController = TextEditingController(text: 'TDS');
  TextEditingController taxAmountPrController = TextEditingController();
  TextEditingController chargeItemNameController = TextEditingController();
  TextEditingController chargeAmountController = TextEditingController();
  TextEditingController photoEditingController = TextEditingController();
  TextEditingController addNoteEditingController = TextEditingController();
  TextEditingController gstNumberController = TextEditingController();

  HomePageController homePageController = Get.find();

  var argData;

  int? receivedTemplateIdTemp;

  final _estimateDate = Rx<DateTime?>(DateTime.now());

  DateTime? get estimateDate => _estimateDate.value;

  set estimateDate(DateTime? value) => _estimateDate.value = value;

  final _dueDate = Rx<DateTime?>(DateTime.now().add(7.days));

  DateTime? get dueDate => _dueDate.value;

  set dueDate(DateTime? value) => _dueDate.value = value;

  final _isOpenPreffix = false.obs;

  bool get isOpenPreffix => _isOpenPreffix.value;

  set isOpenPreffix(bool value) => _isOpenPreffix.value = value;

  final _isOpenProduct = true.obs;

  bool get isOpenProduct => _isOpenProduct.value;

  set isOpenProduct(bool value) => _isOpenProduct.value = value;

  final _isOpenService = true.obs;

  bool get isOpenService => _isOpenService.value;

  set isOpenService(bool value) => _isOpenService.value = value;

  final _isOpenMore = false.obs;

  bool get isOpenMore => _isOpenMore.value;

  set isOpenMore(bool value) => _isOpenMore.value = value;

  final _estimateNumberPrefix = 'EST '.obs;

  String get estimateNumberPrefix => _estimateNumberPrefix.value;

  set estimateNumberPrefix(String value) => _estimateNumberPrefix.value = value;

  final _selectedClientId = Rx<String?>(null);

  get selectedClientId => _selectedClientId.value;

  set selectedClientId(value) => _selectedClientId.value = value;

  final _estimateNumber = ''.obs;

  String get estimateNumber => _estimateNumber.value;

  set estimateNumber(String value) => _estimateNumber.value = value;

  final count = 0.obs;
  final _filteredClients = <BusinessClient>[].obs;

  List<BusinessClient> get filteredClients => _filteredClients.value;

  final _selectedSignature = ''.obs;

  String get selectedSignature => _selectedSignature.value;

  set selectedSignature(String value) => _selectedSignature.value = value;

  set filteredClients(List<BusinessClient> value) =>
      _filteredClients.value = value;
  final _isclientSelected = false.obs;

  bool get isclientSelected => _isclientSelected.value;

  set isclientSelected(bool value) => _isclientSelected.value = value;

  final _selectedProducts = <Product>[].obs;

  List<Product> get selectedProducts => _selectedProducts;

  set selectedProducts(List<Product> value) => _selectedProducts.value = value;

  final _selectedServices = <ServiceData>[].obs;

  List<ServiceData> get selectedServices => _selectedServices.value;

  set selectedServices(List<ServiceData> value) =>
      _selectedServices.value = value;

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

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

  final _totalServiceSubTotal = 0.0.obs;

  get totalServiceSubTotal => _totalServiceSubTotal.value;

  set totalServiceSubTotal(value) => _totalServiceSubTotal.value = value;

  final _allReceivedPaymentList = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get allReceivedPaymentList =>
      _allReceivedPaymentList;

  set allReceivedPaymentList(List<Map<String, dynamic>> value) =>
      _allReceivedPaymentList.value = value;

  final _totalProductSubTotal = 0.0.obs;

  get totalProductSubTotal => _totalProductSubTotal.value;

  set totalProductSubTotal(value) => _totalProductSubTotal.value = value;

  final _totalAmount = 0.0.obs;

  get totalAmount => _totalAmount.value;

  set totalAmount(value) => _totalAmount.value = value;

  final _grandTotal = 0.0.obs;

  get grandTotal => _grandTotal.value;

  set grandTotal(value) => _grandTotal.value = value;

  final _totalCharges = 0.00.obs;

  get totalCharges => _totalCharges.value;

  set totalCharges(value) => _totalCharges.value = value;

  final _totalDiscount = 0.0.obs;

  get totalDiscount => _totalDiscount.value;

  set totalDiscount(value) => _totalDiscount.value = value;

  final _totalTax = '0.0'.obs;

  get totalTax => _totalTax.value;

  set totalTax(value) => _totalTax.value = value;

  final _totalBalanceAmount = 0.0.obs;

  get totalBalanceAmount => _totalBalanceAmount.value;

  set totalBalanceAmount(value) => _totalBalanceAmount.value = value;

  final _totalBalanceDue = 0.0.obs;

  get totalBalanceDue => _totalBalanceDue.value;

  set totalBalanceDue(value) => _totalBalanceDue.value = value;

  final _discountAndChargeValue = <String, dynamic>{}.obs;

  Map<String, dynamic> get discountAndChargeValue =>
      _discountAndChargeValue.value;

  set discountAndChargeValue(Map<String, dynamic> value) =>
      _discountAndChargeValue.value = value;

  final _businessLogoPath = ''.obs;

  get businessLogoPath => _businessLogoPath.value;

  set businessLogoPath(value) => _businessLogoPath.value = value;

  final _signatureImportPath = Rx<String?>(null);

  String? get signatureImportPath => _signatureImportPath.value;

  set signatureImportPath(String? value) => _signatureImportPath.value = value;

  final _isSavedSignature = false.obs;

  bool get isSavedSignature => _isSavedSignature.value;

  set isSavedSignature(bool value) => _isSavedSignature.value = value;

  final _isAddDiscount = false.obs;

  bool get isAddDiscount => _isAddDiscount.value;

  set isAddDiscount(bool value) => _isAddDiscount.value = value;

  final _isAddTax = false.obs;

  bool get isAddTax => _isAddTax.value;

  set isAddTax(bool value) => _isAddTax.value = value;

  final _isAddCharges = false.obs;

  bool get isAddCharges => _isAddCharges.value;

  set isAddCharges(bool value) => _isAddCharges.value = value;

  final _allChargesList = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get allChargesList => _allChargesList;

  set allChargesList(List<Map<String, dynamic>> value) =>
      _allChargesList.value = value;

  final _isSelectedPaymentMethodCash = false.obs;

  bool get isSelectedPaymentMethodCash => _isSelectedPaymentMethodCash.value;

  set isSelectedPaymentMethodCash(bool value) =>
      _isSelectedPaymentMethodCash.value = value;

  final _selectedPaymentInfo = <String>[].obs;

  List<String> get selectedPaymentInfo => _selectedPaymentInfo.value;

  set selectedPaymentInfo(List<String> value) =>
      _selectedPaymentInfo.value = value;

  final _isSelectedMarkPaidOptions = false.obs;

  bool get isSelectedMarkPaidOptions => _isSelectedMarkPaidOptions.value;

  set isSelectedMarkPaidOptions(bool value) =>
      _isSelectedMarkPaidOptions.value = value;

  final _isPaymentInfo = false.obs;

  bool get isPaymentInfo => _isPaymentInfo.value;

  set isPaymentInfo(bool value) => _isPaymentInfo.value = value;

  final _selectedBankInfo = <BankTransfer>[].obs;

  List<BankTransfer> get selectedBankInfo => _selectedBankInfo.value;

  set selectedBankInfo(List<BankTransfer> value) =>
      _selectedBankInfo.value = value;
  final _isClientListShow = false.obs;

  bool get isClientListShow => _isClientListShow.value;

  set isClientListShow(bool value) => _isClientListShow.value = value;

  final _selectedPaypalAc = <Paypal>[].obs;

  List<Paypal> get selectedPaypalAc => _selectedPaypalAc.value;

  set selectedPaypalAc(List<Paypal> value) => _selectedPaypalAc.value = value;

  final _selectedchecqe = <Cheque>[].obs;

  List<Cheque> get selectedchecqe => _selectedchecqe.value;

  set selectedchecqe(List<Cheque> value) => _selectedchecqe.value = value;

  final _selectedAnyOtherMethod = <OtherPayment>[].obs;

  List<OtherPayment> get selectedAnyOtherMethod =>
      _selectedAnyOtherMethod.value;

  set selectedAnyOtherMethod(List<OtherPayment> value) =>
      _selectedAnyOtherMethod.value = value;

  final _isPaidEstimate = false.obs;

  bool get isPaidEstimate => _isPaidEstimate.value;

  set isPaidEstimate(bool value) => _isPaidEstimate.value = value;

  final _selectedPaymentMethodIds = <String>[].obs;

  List<String> get selectedPaymentMethodIds => _selectedPaymentMethodIds.value;

  set selectedPaymentMethodIds(List<String> value) =>
      _selectedPaymentMethodIds.value = value;

  final _taxDropDownList = <String>['TDS', 'TCS'].obs;

  List<String> get taxDropDownList => _taxDropDownList.value;

  set taxDropDownList(List<String> value) => _taxDropDownList.value = value;

  final _chargesControllerList = <ChargesControllerViewModel>[].obs;

  List<ChargesControllerViewModel> get chargesControllerList =>
      _chargesControllerList.value;

  set chargesControllerList(List<ChargesControllerViewModel> value) =>
      _chargesControllerList.value = value;

  final _chargesFocusNode = <FocusNode>[].obs;

  List<FocusNode> get chargesFocusNode => _chargesFocusNode.value;

  set chargesFocusNode(List<FocusNode> value) =>
      _chargesFocusNode.value = value;

  final _markPaymentMethodList = <Map<String, dynamic>>[
    {
      'icon': Assets.icons.bankTransfer.svg(),
      'name': 'Bank Transfer',
      'isSelected': false
    },
    {'icon': Assets.icons.paypal.svg(), 'name': 'Paypal', 'isSelected': false},
    {'icon': Assets.icons.cheque.svg(), 'name': 'Cheque', 'isSelected': false},
    {'icon': Assets.icons.cash.svg(), 'name': 'Cash', 'isSelected': false},
    {
      'icon': Assets.icons.add.svg(color: AppColors.white),
      'name': 'Any Other',
      'isSelected': false
    },
  ].obs;

  final _selectedContactClient = Contact().obs;

  Contact get selectedContactClient => _selectedContactClient.value;

  set selectedContactClient(Contact value) =>
      _selectedContactClient.value = value;

  fillClientDetails() {
    clientNameController.setText(selectedContactClient.displayName);
    if (selectedContactClient.phones.isNotEmpty) {
      phoneNumberController
          .setText(selectedContactClient.phones[0].number.trim());
    }
    if (selectedContactClient.emails.isNotEmpty) {
      emailController.setText(selectedContactClient.emails[0].address);
    }
    update();
  }

  List<Map<String, dynamic>> get markPaymentMethodList =>
      _markPaymentMethodList.value;

  set markPaymentMethodList(List<Map<String, dynamic>> value) =>
      _markPaymentMethodList.value = value;

  final _selectedMarkPaid = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get selectedMarkPaid => _selectedMarkPaid.value;

  set selectedMarkPaid(List<Map<String, dynamic>> value) =>
      _selectedMarkPaid.value = value;

  final _estimateStatus = Rx<String?>(null);

  get estimateStatus => _estimateStatus.value;

  set estimateStatus(value) => _estimateStatus.value = value;

  final _selectedCountry = 'IN'.obs;

  String get selectedCountry => _selectedCountry.value;

  set selectedCountry(String value) => _selectedCountry.value = value;

  final _phoneCode = '91'.obs;

  String get phoneCode => _phoneCode.value;

  set phoneCode(String value) => _phoneCode.value = value;

  final _taxList = <ProductTax>[].obs;

  List<ProductTax> get taxList => _taxList.value;

  set taxList(List<ProductTax> value) => _taxList.value = value;

  final _countryBaseTaxList = <ProductTax>[].obs;

  List<ProductTax> get countryBaseTaxList => _countryBaseTaxList.value;

  set countryBaseTaxList(List<ProductTax> value) =>
      _countryBaseTaxList.value = value;

  final _selectedInvLvlTax = <ProductTax>[].obs;

  List<ProductTax> get selectedInvLvlTax => _selectedInvLvlTax.value;

  set selectedInvLvlTax(List<ProductTax> value) =>
      _selectedInvLvlTax.value = value;

  ScrollController scrollController = ScrollController();

  RxBool isCustomizeQty = true.obs;

  RxInt selectedTemplateId = 0.obs;
  List templateList = [
    Assets.images.mainTemplate.path,
    Assets.images.template1.path,
    Assets.images.template2.path,
    Assets.images.template3.path,
    Assets.images.template4.path,
    Assets.images.template5.path,
    Assets.images.template7.path,
  ];

  openInvoiceLevelTaxBottomSheet() {
    Get.bottomSheet(
      const TaxListingBottomsheet(
        page: 'Estimate',
      ),
      isScrollControlled: true,
    );
  }

  void addCharge() async {
    appController.closeKeyboard();
    if (chargesControllerList.isEmpty) {
      chargesControllerList.add(ChargesControllerViewModel(
        label: TextEditingController(),
        value: TextEditingController(),
      ));
      chargesFocusNode.add(FocusNode());
      chargesFocusNode.last.requestFocus();
    } else if (chargesControllerList.last.label.text.isNotEmpty &&
        chargesControllerList.last.value.text.isNotEmpty) {
      chargesControllerList.add(ChargesControllerViewModel(
        label: TextEditingController(),
        value: TextEditingController(),
      ));
      chargesFocusNode.add(FocusNode());
      chargesFocusNode.last.requestFocus();
    } else {
      appController.showToast(
          'Please Enter charge lable or value before add new charge');
    }
    update();
  }

  openPaymentMethod() async {
    await Get.bottomSheet(
      const PaymentMethodBottomsheetView(
        page: 'Estimate',
      ),
      isScrollControlled: true,
    );
  }

  onPressedEditInvoiceNumber() {
    estimateNumber = estimateNumberController.text;
    estimateNumberPrefix = prefixController.text;
    update();
    Get.back();
  }

  onClickAddPaymentMethod() {
    if (selectedPaymentInfo.isEmpty) {
      log('PAYMENT INFO SELECTED');
      for (var element in appController.bankInfo) {
        element['isSelected'] = false;
      }
      for (var element in appController.paypalInfo) {
        element['isSelected'] = false;
      }
      for (var element in appController.chequeInfo) {
        element['isSelected'] = false;
      }
      for (var element in appController.otherPaymentInfo) {
        element['isSelected'] = false;
      }
      isPaymentInfo = true;
      Get.toNamed(Routes.PAYMENT_INFO_PAGE, arguments: 'Estimate');
    } else {
      log('PAYMENT INFO NOT SELECTED');
      isPaymentInfo = true;
      Get.toNamed(Routes.PAYMENT_INFO_PAGE, arguments: 'Estimate');
    }
  }

  showClientDialog(/*BuildContext context*/) {
    /// == == NEEL == ==
    Get.bottomSheet(
      const CommonClientSelectionSheet(page: 'Estimate'),
      isScrollControlled: true,
    );

    /// == == ORIGINAL == ==
    // showDialog(
    //   context: context,
    //   builder: (context) => AlertDialog(
    //       contentPadding: EdgeInsets.zero,
    //       titlePadding: EdgeInsets.zero,
    //       shape: RoundedRectangleBorder(
    //           borderRadius: BorderRadius.all(Radius.circular(0.r))),
    //       content: const CommonClientDialoge(
    //         page: 'Estimate',
    //       )),
    // );
  }

  void editEstimateNumber() {
    Get.bottomSheet(
      const EditEstimateNumberBottomsheetView(),
      isScrollControlled: true,
    );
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

  // void createClient(ProgressLoader pl) async {
  //   if (clientNameController.text.isEmpty) {
  //     showSnackBar(
  //         title: 'Client!',
  //         message: 'Please enter client name',
  //         bgColor: AppColors.red);
  //   } else if (emailController.text.isNotEmpty &&
  //       !emailController.text.isEmail) {
  //     showSnackBar(
  //         title: 'Client',
  //         message: 'Please Enter Valid Email',
  //         bgColor: AppColors.red);
  //   } else if (phoneNumberController.text.isNotEmpty &&
  //       phoneNumberController.text.length != country!.example.length) {
  //     showSnackBar(
  //         title: 'Client',
  //         message: 'Please Enter Valid Mobile Number',
  //         bgColor: AppColors.red);
  //   } else {
  //     await pl.show();
  //     try {
  //       await ClientsRepository.createClient(
  //         clientList: [
  //           ClientRequestModel(
  //             address: Address(
  //               street: (streetAddressController.text.isEmpty)
  //                   ? null
  //                   : streetAddressController.text,
  //               city: cityController.text.isEmpty ? null : cityController.text,
  //               state:
  //                   stateController.text.isEmpty ? null : stateController.text,
  //               postalCode: postalCodeController.text.isEmpty
  //                   ? null
  //                   : postalCodeController.text,
  //               country: countryController.text.isEmpty
  //                   ? null
  //                   : countryController.text,
  //               geo: Geo(
  //                 lat: '${position?.latitude}',
  //                 long: '${position?.longitude}',
  //               ),
  //             ),
  //             gstNumber: gstNumberController.text.isNotEmpty
  //                 ? gstNumberController.text
  //                 : null,
  //             business: appController.selectedBusiness?.id,
  //             email: emailController.text.isEmpty ? null : emailController.text,
  //             name: clientNameController.text,
  //             countryCode: selectedCountry,
  //             phoneCode: '${country?.phoneCode ?? 91}',
  //             mobileNumber: phoneNumberController.text.isEmpty
  //                 ? null
  //                 : phoneNumberController.text,
  //           )
  //         ],
  //         businessId: appController.selectedBusiness?.id ?? '',
  //       );
  //       await appController.getAllClientsOfCurrentBusiness();
  //       await pl.hide();
  //       clientNameController.clear();
  //       emailController.clear();
  //       phoneNumberController.clear();
  //       gstNumberController.clear();
  //       streetAddressController.clear();
  //       cityController.clear();
  //       postalCodeController.clear();
  //       stateController.clear();
  //       countryController.clear();
  //       appController.update();
  //       selectedClientId = appController.businessClients.first.id;
  //       clientNameController.text =
  //           appController.businessClients.first.name ?? '';
  //       update();
  //       Get.back();
  //       Get.back();
  //       appController.showToast('Client created successfully');
  //     } on DioException catch (e) {
  //       await pl.hide();
  //       showSnackBar(
  //         title: 'Client',
  //         message: e.response?.data['message'],
  //         bgColor: AppColors.red,
  //       );
  //     } catch (e) {
  //       await pl.hide();
  //       log(e.toString());
  //     }
  //   }
  // }

  void onSavePressed(ProgressLoader pl) async {
    if (businessNameController.text.isEmpty) {
      showSnackBar(
          title: 'Business',
          message: 'Please Enter Business Name',
          bgColor: AppColors.red);
    } else {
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
      log('Data :-${jsonEncode(addressData)}');
      try {
        if (StorageService.getBusinessId() == '') return;
        final res = await BusinessDetailsRepository.updateBusinessDetails(
          businessId: StorageService.getBusinessId(),
          address: jsonEncode(addressData),
          businessName: businessNameController.text,
          mobileNumber: phoneNumberController.text,
          email: emailController.text,
          website: websiteController.text,
          countryCode: selectedCountry,
          logo: businessLogoPath,
        );
        await appController.getAllBusinessInfo();
        await pl.hide();
        update();
        appController.update();
        Get.back();
        showSnackBar(
            title: 'Business',
            message: res?.data['message'] ??
                'Business details update successfully!');
      } on DioException catch (e) {
        showSnackBar(
            title: 'Business',
            message: e.response?.data['message'],
            bgColor: AppColors.red);
        await pl.hide();
      } catch (e) {
        log('$e');
        await pl.hide();
      }
    }
  }

  void removeDueDate() {
    dueDate = null;
    dueDateController.text = '';
  }

  Future<DateTime?> pickDate(
      {DateTime? initialDate, bool isDueDate = false}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: (isDueDate) ? DateTime.now() : DateTime(2000),
      lastDate: (isDueDate) ? DateTime(2100) : DateTime.now(),
    );
  }

  Future<void> pickEstimateDate() async {
    estimateDate = await pickDate();
    if (estimateDate != null) {
      estimateDateController.text = DateFormat('yMMMMd').format(estimateDate!);
    } else {
      estimateDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }
  }

  Future<void> pickDueDate() async {
    DateTime? selectedDueDate = dueDate ?? DateTime.now().add(7.days);
    selectedDueDate = await pickDate(
      initialDate: dueDate ?? DateTime.now().add(7.days),
      isDueDate: true,
    );
    if (selectedDueDate != null) {
      dueDate = selectedDueDate;
      dueDateController.text = DateFormat('yMMMMd').format(dueDate!);
    } /*else {
      dueDateController.text = DateFormat('yMMMMd').format(dueDate!);
    }*/
  }

  Map<String, dynamic> processMap(Map<String, dynamic> inputMap) {
    Map<String, dynamic> result = {};
    inputMap.forEach((key, value) {
      if (key != '_id') {
        if (key == 'allChargesList' && value is List) {
          List<Map<String, dynamic>> processedList = [];
          for (var item in value) {
            Map<String, dynamic> newItem = Map.from(item);
            newItem.remove('_id');
            processedList.add(newItem);
          }
          result[key] = processedList;
        } else if (value is String && value.isEmpty) {
        } else if (value is double) {
          result[key] = value.toStringAsFixed(2);
        } else {
          result[key] = value;
        }
      }
    });
    return result;
  }

  List<AllPaymentMethods> allMethodsList = [];

  ///online create
//   onPressedGenerateEstimate(BuildContext context, ProgressLoader pl) async {
//     try {
//       /*if (estimateNumber == '') {
//         Get.snackbar('Estimate', 'Please Enter Estimate Number');
//       } else*/
//       if (estimateDateController.text.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter estimate date',
//             bgColor: AppColors.red);
//       } /*else if (dueDateController.text.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter due date',
//             bgColor: AppColors.red);
//       }*/
//       /*else if (estimateNumberController.text.isEmpty) {
//         Get.snackbar('Estimate', 'Please Enter Estimate Number');
//       }*/
//       else if (clientNameController.text.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter client name',
//             bgColor: AppColors.red);
//       } else if (selectedClientId == null) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter valid client',
//             bgColor: AppColors.red);
//       } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Select product or service',
//             bgColor: AppColors.red);
//       }
//       /* else if (photoEditingController.text.isEmpty) {
//         Get.snackbar('Estimate', 'Please Select image');
//       } else if (signatureImportPath == null || signatureImportPath!.isEmpty) {
//         Get.snackbar('Estimate', 'Please Select signature');
//       } else if (addNoteEditingController.text.isEmpty) {
//         Get.snackbar('Estimate', 'Please Enter Note');
//       } */
//       else {
//         onSavedDiscountAndChargesData();
//         appController.closeKeyboard();
//         await pl.show();
//
//         List<Map<String, dynamic>> estimateProducts = [];
//         for (var element in selectedProducts) {
//           estimateProducts.add({
//             'product': element.id.toString(),
//             // 'priceWithDiscount': element.priceWithDiscount.toString(),
//             'quantity': element.selectedQuantity,
//             'price': element.sellingPrice?.toStringAsFixed(2) ?? '0.0',
//             // element.priceWithTax == 0
//             //     ? element.priceWithoutTax
//             //     : element.priceWithTax,
//           });
//         }
//
//         List<Map<String, dynamic>> estimateServices = [];
//         for (var element in selectedServices) {
//           estimateServices.add({
//             'service': element.id,
//             // 'priceWithDiscount': element.priceWithDiscount.toString(),
//             'quantity': element.selectedQuantity,
//             'price': element.sellingPrice?.toStringAsFixed(2) ?? '0'
//             // 'price': element.priceWithTax == 0
//             //     ? element.priceWithoutTax
//             //     : element.priceWithTax,
//           });
//         }
//         selectedPaymentMethodIds.clear();
//         for (var element in selectedBankInfo) {
//           selectedPaymentMethodIds.add(element.id!);
//         }
//
//         for (var element in selectedAnyOtherMethod) {
//           selectedPaymentMethodIds.add(element.id!);
//         }
//
//         for (var element in selectedPaypalAc) {
//           selectedPaymentMethodIds.add(element.id!);
//         }
//
//         for (var element in selectedchecqe) {
//           selectedPaymentMethodIds.add(element.id!);
//         }
//
//         Response res = await EstimateRepository.createEstimate(
//           data: {
//             if (photoEditingController.text.isNotEmpty)
//               'attachmentImage':
//                   await MultipartFile.fromFile(photoEditingController.text),
//             if (signatureImportPath != null)
//               'signatureImage': selectedSignature,
//             // await MultipartFile.fromFile(signatureImportPath!),
//
//             'business': StorageService.getBusinessId(),
//             if (estimateNumber.isNotEmpty)
//               'estimateNumber': estimateNumber.toString(),
//             if (estimateNumber.isNotEmpty && estimateNumberPrefix.isNotEmpty)
//               'prefix': estimateNumberPrefix.toString(),
//
//             if (selectedClientId != null) 'client': selectedClientId.toString(),
//             if (estimateProducts.isNotEmpty)
//               'productItems': jsonEncode(estimateProducts),
//             if (estimateServices.isNotEmpty)
//               'serviceItems': jsonEncode(estimateServices),
//             'subtotal': (totalProductSubTotal + totalServiceSubTotal)
//                 .toStringAsFixed(2),
//             if (discountAndChargeValue.isNotEmpty)
//               'discountAndChargeValue':
//                   jsonEncode(processMap(discountAndChargeValue)),
//             if (discountAndChargeValue.isNotEmpty)
//               'dueAmount': discountAndChargeValue['totalBalanceAmount']
//                   .toStringAsFixed(2),
//             if (estimateDate != null) 'issueDate': estimateDate,
//             if (dueDate != null) 'dueDate': dueDate,
//             if (addNoteEditingController.text.isNotEmpty)
//               'note': addNoteEditingController.text,
//             if (discountAndChargeValue.isNotEmpty)
//               'total':
//                   discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
//             if (selectedPaymentMethodIds.isNotEmpty)
//               'paymentDetail': jsonEncode(selectedPaymentMethodIds),
//             if (totalServiceSubTotal != null)
//               'serviceSubTotal': totalServiceSubTotal,
//             if (totalProductSubTotal != null)
//               'productSubTotal': totalProductSubTotal,
//             'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
//             'estimateStatus': isPaidEstimate == true ? 'Checked' : 'Unchecked',
//           },
//         );
//
//         /// == == == == == NEEL * NAVIGATE TO PREVIEW SCREEN AFTER CREATE == == == == ==
//         final estimate = await EstimateRepository.getEstimateById(
//             estimateId: res.data['data']['_id']);
//
//         await pl.hide();
//         homePageController.update();
//         showSnackBar(
//           title: 'Estimate',
//           message: res.data['message'] ?? 'Estimate create successfully!',
//         );
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => CommonPreviewUpdateDeleteView(
//               templateUrl: estimate.data?.templateUrl ?? '',
//               pageType: 'Estimate',
//               dueDate: estimate.data?.dueDate ?? DateTime.now(),
//               typeNumber: estimate.data?.estimateNumber ?? '',
//               status: estimate.data?.estimateStatus ?? 'Unchecked',
//               clientName: estimate.data?.client?.name ?? '',
//               totalAmount: estimate.data?.total.toString(),
//               typesData: estimate.data,
//               fromCreate: true,
//             ),
//           ),
//         );
//
//         await homePageController.getAllBusinessEstimates();
//
//         /// == == == == == ORIGINAL == == == == ==
//         //   if (res.data['templateUrl'] != null) {
//         //     await FileStoreLocalStorageUtils.openDownloadedFile(
//         //         context, res.data['templateUrl'], pl);
//         //   }
//         //   await pl.hide();
//         //   Get.back();
//         //   appController.update();
//         //   homePageController.update();
//         //   showSnackBar(
//         //     title: 'Estimate',
//         //     message: res.data['message'] ?? 'Estimate create successfully!',
//         //   );
//       }
//     } on DioException catch (e) {
//       await pl.hide();
//       log('CREATE ESTIMATE == DIO EXCEPTION == ${e.response}');
//       showSnackBar(
//         title: 'Estimate',
//         message: e.response?.data['message'] ?? 'Something went wrong.',
//         bgColor: AppColors.red,
//       );
//     } catch (e) {
//       await pl.hide();
//       log('CREATE ESTIMATE == ERROR == $e');
//     }
//   }
  /// online update
//   updateEstimate(ProgressLoader pl, BuildContext context) async {
//     try {
//       if (estimateNumber == '') {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter Estimate Number',
//             bgColor: AppColors.red);
//       } else if (estimateDateController.text.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter estimate date',
//             bgColor: AppColors.red);
//       } /*else if (dueDateController.text.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter due date',
//             bgColor: AppColors.red);
//       }*/
//       else if (estimateNumberController.text.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter Estimate Number',
//             bgColor: AppColors.red);
//       } else if (clientNameController.text.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter client name',
//             bgColor: AppColors.red);
//       } else if (selectedClientId == null) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Enter valid client',
//             bgColor: AppColors.red);
//       } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
//         showSnackBar(
//             title: 'Estimate',
//             message: 'Please Select product or service',
//             bgColor: AppColors.red);
//       }
//       /* else if (photoEditingController.text.isEmpty) {
//         Get.snackbar('Estimate', 'Please Select image');
//       } else if (signatureImportPath == null || signatureImportPath!.isEmpty) {
//         Get.snackbar('Estimate', 'Please Select signature');
//       } else if (addNoteEditingController.text.isEmpty) {
//         Get.snackbar('Estimate', 'Please Enter Note');
//       } */
//       else {
//         onSavedDiscountAndChargesData();
//         appController.closeKeyboard();
//         await pl.show();
//
//         List<Map<String, dynamic>> estimateProducts = [];
//         for (var element in selectedProducts) {
//           estimateProducts.add({
//             'product': element.id.toString(),
//             // 'priceWithDiscount': element.priceWithDiscount.toString(),
//             'quantity': element.selectedQuantity.toString(),
//             'price': element.sellingPrice?.toStringAsFixed(2) ?? '0.0'
//             // 'price': element.priceWithTax == 0
//             // ? element.priceWithoutTax ?? 0
//             // : element.priceWithTax ?? 0,
//           });
//         }
//
//         List<Map<String, dynamic>> estimateServices = [];
//         for (var element in selectedServices) {
//           estimateServices.add({
//             'service': element.id.toString(),
//             // 'priceWithDiscount': element.priceWithDiscount.toString(),
//             'quantity': element.selectedQuantity.toString(),
//             'price': element.sellingPrice?.toStringAsFixed(2) ?? '0.0'
//             // 'price': element.priceWithTax == 0
//             //     ? element.priceWithoutTax ?? 0
//             //     : element.priceWithTax ?? 0,
//           });
//         }
//         selectedPaymentMethodIds.clear();
//         for (var element in selectedBankInfo) {
//           selectedPaymentMethodIds.add(element.id!);
//         }
//
//         for (var element in selectedAnyOtherMethod) {
//           selectedPaymentMethodIds.add(element.id!);
//         }
//
//         for (var element in selectedPaypalAc) {
//           selectedPaymentMethodIds.add(element.id!);
//         }
//
//         for (var element in selectedchecqe) {
//           selectedPaymentMethodIds.add(element.id!);
//         }
//
//         if (estimateStatus != 'Draft') {
//           Map<String, dynamic> estimateData = {
//             // if (photoEditingController.text.isNotEmpty)
//             // if (photoEditingController.text.startsWith('http') == false)
//             'attachmentImage': photoEditingController.text.isEmpty
//                 ? ''
//                 : await MultipartFile.fromFile(photoEditingController.text),
//             if (signatureImportPath != null && signatureImportPath!.isNotEmpty)
//               // if (signatureImportPath!.startsWith('http') == false)
//               'signatureImage': selectedSignature,
//             // await MultipartFile.fromFile(signatureImportPath!),
//
//             'business': StorageService.getBusinessId(),
//             if (estimateNumber.isNotEmpty)
//               'estimateNumber': estimateNumber.toString(),
//
//             // if (estimateNumber.isNotEmpty && estimateNumberPrefix.isNotEmpty)
//             'prefix': estimateNumberPrefix.toString(),
//
//             if (selectedClientId != null) 'client': selectedClientId.toString(),
//             'productItems': jsonEncode(estimateProducts),
//             'serviceItems': jsonEncode(estimateServices),
//             if (totalProductSubTotal != null || totalServiceSubTotal != null)
//               'subtotal': (totalProductSubTotal + totalServiceSubTotal)
//                   .toStringAsFixed(2),
//             if (discountAndChargeValue.isNotEmpty)
//               'discountAndChargeValue':
//                   jsonEncode(processMap(discountAndChargeValue)),
//             if (discountAndChargeValue.isNotEmpty)
//               'dueAmount': discountAndChargeValue['totalBalanceAmount']
//                   .toStringAsFixed(2),
//             if (estimateDate != null) 'issueDate': estimateDate,
//             if (dueDate != null) 'dueDate': dueDate,
//             if (addNoteEditingController.text.isNotEmpty)
//               'note': addNoteEditingController.text,
//             if (discountAndChargeValue.isNotEmpty)
//               'total':
//                   discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
//             // if (selectedPaymentMethodIds.isNotEmpty)
//             'paymentDetail': jsonEncode(selectedPaymentMethodIds),
//             if (totalServiceSubTotal != null)
//               'serviceSubTotal': totalServiceSubTotal,
//             if (totalProductSubTotal != null)
//               'productSubTotal': totalProductSubTotal,
//             'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
//             'estimateStatus': isPaidEstimate == true ? 'Checked' : 'Unchecked',
//           };
//           Response res = await EstimateRepository.updateEstimate(
//             data: estimateData,
//             estimateId: argData.id!,
//           );
//           await homePageController.getAllBusinessEstimates();
//           final estimate =
//               await EstimateRepository.getEstimateById(estimateId: argData.id);
//           await pl.hide();
//           appController.update();
//           homePageController.update();
//           showSnackBar(
//               title: 'Estimate',
//               message: res.data['message'] ?? 'Estimate update successfully!');
//
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) => CommonPreviewUpdateDeleteView(
//                 templateUrl: estimate.data?.templateUrl ?? '',
//                 pageType: 'Estimate',
//                 dueDate: estimate.data?.dueDate ?? DateTime.now(),
//                 typeNumber: estimate.data?.estimateNumber ?? '',
//                 status: estimate.data?.estimateStatus ?? 'Unchecked',
//                 clientName: estimate.data?.client?.name ?? '',
//                 totalAmount: estimate.data?.total.toString(),
//                 typesData: estimate.data,
//                 fromCreate: false,
//               ),
//             ),
//           );
//         } else {
//           Map<String, dynamic> draftData = {
//             'business': StorageService.getBusinessId(),
//             if (photoEditingController.text.isNotEmpty)
//               if (photoEditingController.text.startsWith('http') == false)
//                 'attachmentImage':
//                     await MultipartFile.fromFile(photoEditingController.text),
//             // if (signatureImportPath != null && signatureImportPath!.isNotEmpty)
//             // if (signatureImportPath!.startsWith('http') == false)
//             'signatureImage': selectedSignature,
//             // await MultipartFile.fromFile(signatureImportPath!),
//             if (estimateNumber != '')
//               'estimateNumber': estimateNumber.toString(),
//
//             // if (estimateNumber.isNotEmpty && estimateNumberPrefix.isNotEmpty)
//             'prefix': estimateNumberPrefix.toString(),
//
//             if (selectedClientId != null) 'client': selectedClientId.toString(),
//             'productItems': jsonEncode(estimateProducts),
//             'serviceItems': jsonEncode(estimateServices),
//             'subtotal': (totalProductSubTotal + totalServiceSubTotal)
//                 .toStringAsFixed(2),
//             if (discountAndChargeValue.isNotEmpty)
//               'discountAndChargeValue':
//                   jsonEncode(processMap(discountAndChargeValue)),
//             if (discountAndChargeValue.isNotEmpty)
//               'dueAmount': discountAndChargeValue['totalBalanceAmount']
//                   .toStringAsFixed(2),
//             if (estimateDate != null) 'issueDate': estimateDate,
//             if (dueDate != null) 'dueDate': dueDate,
//             if (addNoteEditingController.text.isNotEmpty)
//               'note': addNoteEditingController.text,
//             if (discountAndChargeValue.isNotEmpty)
//               'total':
//                   discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
//             if (selectedPaymentMethodIds.isNotEmpty)
//               'paymentDetail': jsonEncode(selectedPaymentMethodIds),
//             if (totalServiceSubTotal != null)
//               'serviceSubTotal': totalServiceSubTotal,
//             if (totalProductSubTotal != null)
//               'productSubTotal': totalProductSubTotal,
//             'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
//             'estimateStatus': isPaidEstimate == true ? 'Checked' : 'Unchecked',
//           };
//           Response res = await EstimateRepository.updateDraftEstimate(
//             estimateId: argData.id,
//             data: draftData,
//           );
//           await homePageController.getAllBusinessEstimates();
//           appController.update();
//           homePageController.update();
//           await pl.hide();
//           Get.back();
//           Get.back();
//           showSnackBar(
//               title: 'Estimate',
//               message: res.data['message'] ?? 'Estimate update successfully!');
//         }
//       }
//     } on DioException catch (e) {
//       await pl.hide();
//       showSnackBar(
//         title: 'Estimate',
//         message: e.response?.data['message'] ?? 'Something went wrong.',
//         bgColor: AppColors.red,
//       );
//     } catch (e) {
//       await pl.hide();
//       log('$e');
//     }
//   }

  // Update PDF Generate Offline
  updateEstimate(ProgressLoader pl, BuildContext context) async {
    try {
      if (estimateNumber == '') {
        showSnackBar(
            title: 'Estimate',
            message: 'Please Enter Estimate Number',
            bgColor: AppColors.red);
      } else if (estimateDateController.text.isEmpty) {
        showSnackBar(
            title: 'Estimate',
            message: 'Please Enter estimate date',
            bgColor: AppColors.red);
      } else if (dueDateController.text.isEmpty) {
        showSnackBar(
            title: 'Estimate',
            message: 'Please Enter due date',
            bgColor: AppColors.red);
      } else if (estimateNumberController.text.isEmpty) {
        showSnackBar(
            title: 'Estimate',
            message: 'Please Enter Estimate Number',
            bgColor: AppColors.red);
      } else if (clientNameController.text.isEmpty) {
        showSnackBar(
            title: 'Estimate',
            message: 'Please Enter client name',
            bgColor: AppColors.red);
      } else if (selectedClientId == null) {
        showSnackBar(
            title: 'Estimate',
            message: 'Please Enter valid client',
            bgColor: AppColors.red);
      } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
        showSnackBar(
            title: 'Estimate',
            message: 'Please Select product or service',
            bgColor: AppColors.red);
      }
      /* else if (photoEditingController.text.isEmpty) {
        Get.snackbar('Estimate', 'Please Select image');
      } else if (signatureImportPath == null || signatureImportPath!.isEmpty) {
        Get.snackbar('Estimate', 'Please Select signature');
      } else if (addNoteEditingController.text.isEmpty) {
        Get.snackbar('Estimate', 'Please Enter Note');
      } */
      else {
        onSavedDiscountAndChargesData();
        appController.closeKeyboard();
        await pl.show();
        allMethodsList.clear();
        List<BankTransfer> finalBankInfo =
            removeDuplicateBankInfo(selectedBankInfo);
        List<Cheque> finalChequeList = removeDuplicateCheques(selectedchecqe);
        List<Paypal> finalPaypalAc = removeDuplicatePaypals(selectedPaypalAc);
        List<OtherPayment> finalOtherPayment =
            removeDuplicateOtherPayments(selectedAnyOtherMethod);

        List<Map<String, dynamic>> estimateProducts = [];
        for (var element in selectedProducts) {
          estimateProducts.add({
            'product': element.id.toString(),
            // 'priceWithDiscount': element.priceWithDiscount.toString(),
            'quantity': element.selectedQuantity.toString(),
            // 'price': element.sellingPrice?.toStringAsFixed(2) ?? '0.0'
            'price': element.basePrice?.toStringAsFixed(2) ?? '0.0'
            // 'price': element.priceWithTax == 0
            // ? element.priceWithoutTax ?? 0
            // : element.priceWithTax ?? 0,
          });
        }

        List<Map<String, dynamic>> estimateServices = [];

        for (var element in selectedServices) {
          estimateServices.add({
            'service': element.id.toString(),
            // 'priceWithDiscount': element.priceWithDiscount.toString(),
            'quantity': element.selectedQuantity.toString(),
            'price': element.basePrice?.toStringAsFixed(2) ?? '0.0'
            // 'price': element.priceWithTax == 0
            //     ? element.priceWithoutTax ?? 0
            //     : element.priceWithTax ?? 0,
          });
        }

        for (var element in selectedBankInfo) {
          selectedPaymentMethodIds.add(element.id!);
        }

        for (var element in selectedAnyOtherMethod) {
          selectedPaymentMethodIds.add(element.id!);
        }

        for (var element in selectedPaypalAc) {
          selectedPaymentMethodIds.add(element.id!);
        }

        for (var element in selectedchecqe) {
          selectedPaymentMethodIds.add(element.id!);
        }

        BusinessClient? client;

        for (BusinessClient element in appController.businessClients) {
          if (element.id == selectedClientId) {
            client = element;
          }
        }

        for (var element in finalBankInfo) {
          allMethodsList.add(AllPaymentMethods(
            accountHolderName: element.accountHolderName,
            accountNumber: element.accountNumber,
            bankName: element.bankName,
            branchName: element.branchName,
            id: element.id,
            isSelected: element.isSelected,
            ifscCode: element.ifscCode,
          ));
        }

        for (var element in finalOtherPayment) {
          allMethodsList.add(AllPaymentMethods(
            id: element.id,
            address: element.address,
            mode: element.mode,
            isSelected: element.isSelected,
          ));
        }

        for (var element in finalPaypalAc) {
          allMethodsList.add(AllPaymentMethods(
            id: element.id,
            isSelected: element.isSelected,
            paypalId: element.paypalId,
            accountHolderName: element.accountHolderName,
          ));
        }

        for (var element in finalChequeList) {
          allMethodsList.add(AllPaymentMethods(
            id: element.id,
            isSelected: element.isSelected,
            accountHolderName: element.accountHolderName,
            chequeId: element.chequeId,
            accountNumber: element.accountHolderName,
          ));
        }

        File? estimateFile = await appController.generate(
          arguments: TemplateArgument(isPreview: false, isInvoice: false),
          pdfModel: PdfModel(
            templateId: receivedTemplateIdTemp ??
                int.parse(StorageService.getSelectedTemplateId().toString()),
            isQtyColumn: isCustomizeQty.value,
            alloverTaxList: selectedInvLvlTax,
            billType: 'Estimate',
            billfrom: appController.selectedBusiness ?? BusinessInfo(),
            billTo: client ?? BusinessClient(),
            items: selectedProducts,
            services: selectedServices,
            date: estimateDate ?? DateTime.now(),
            dueDate: dueDate ?? DateTime.now().add(7.days),
            number: estimateNumber.isNotEmpty ? estimateNumber : 'Mint Invoice',
            taxType: 'On Total',
            discountType: 'On Total',
            discountSubType:
                discountController.text.isEmpty ? 'Flat' : 'percentage',
            // customerSignature: customerSignature,
            // mySignature: mySignature,
            // signatureImage: signatureImage,
            // inclusive: inclusive,
            subTotalAmount: totalProductSubTotal + totalServiceSubTotal,
            totalAmount: totalAmount,
            discountAmount: discountController.text.isEmpty
                ? double.parse(flatAmountController.text.isEmpty
                    ? '0'
                    : flatAmountController.text)
                : double.parse(discountController.text.isEmpty
                    ? '0'
                    : discountController.text),
            totalTax: double.parse(totalTax.toString()),

            // shippingAmount: shippingAmount,

            amountDue: discountAndChargeValue['totalBalanceAmount'],
            taxRate: double.parse(totalTax.toString()),
            paidAmount: totalBalanceDue,
            totalChargeAmount: discountAndChargeValue['charges'] ?? 0,
            isOpen: true,
            note: addNoteEditingController.text,
            allPaymentMethods: allMethodsList,
            signatureImage: (signatureImportPath?.isNotEmpty ?? false)
                ? signatureImportPath.toString()
                : null,
            attachmentImage: (photoEditingController.text.isNotEmpty)
                ? photoEditingController.text.toString()
                : null,
          ),
        );

        if (estimateStatus != 'Draft') {
          Stream<List<int>>? stream;
          int? length;
          if (estimateFile?.path != null) {
            File file = File(estimateFile!.path);
            stream = file.openRead();
            length = await file.length();
          }

          Map<String, dynamic> estimateData = {
            if (photoEditingController.text.isNotEmpty)
              if (photoEditingController.text.startsWith('http') == false)
                /*'attachmentImage': photoEditingController.text.isEmpty
                ? ''
                :*/
                'attachmentImage':
                    await MultipartFile.fromFile(photoEditingController.text),
            if (signatureImportPath != null && signatureImportPath!.isNotEmpty)
              // if (signatureImportPath!.startsWith('http') == false)
              'signatureImage': selectedSignature,
            // await MultipartFile.fromFile(signatureImportPath!),

            'business': StorageService.getBusinessId(),
            if (estimateNumber.isNotEmpty)
              'estimateNumber': estimateNumber.toString(),
            if (selectedClientId != null) 'client': selectedClientId.toString(),
            'productItems': jsonEncode(estimateProducts),
            'serviceItems': jsonEncode(estimateServices),
            if (totalProductSubTotal != null || totalServiceSubTotal != null)
              'subtotal': (totalProductSubTotal + totalServiceSubTotal)
                  .toStringAsFixed(2),
            if (discountAndChargeValue.isNotEmpty)
              'discountAndChargeValue':
                  jsonEncode(processMap(discountAndChargeValue)),
            if (discountAndChargeValue.isNotEmpty)
              'dueAmount': discountAndChargeValue['totalBalanceAmount']
                  .toStringAsFixed(2),
            if (estimateDate != null) 'issueDate': estimateDate,
            if (dueDate != null) 'dueDate': dueDate,
            if (addNoteEditingController.text.isNotEmpty)
              'note': addNoteEditingController.text,
            if (discountAndChargeValue.isNotEmpty)
              'total':
                  discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
            if (selectedPaymentMethodIds.isNotEmpty)
              'paymentDetail': jsonEncode(selectedPaymentMethodIds),
            if (totalServiceSubTotal != null)
              'serviceSubTotal': totalServiceSubTotal,
            if (totalProductSubTotal != null)
              'productSubTotal': totalProductSubTotal,
            'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
            'estimateStatus': isPaidEstimate == true ? 'Checked' : 'Unchecked',

            if (estimateFile?.path != null && estimateFile!.path.isNotEmpty)
              'estimateUrl': MultipartFile(stream!, length!,
                  filename: 'estimate.pdf',
                  contentType: DioMediaType.parse('application/pdf')),
          };
          Response? res = await EstimateRepository.updateEstimate(
            data: estimateData,
            estimateId: argData.id!,
          );

          await homePageController.getAllBusinessEstimates();
          final estimate =
              await EstimateRepository.getEstimateById(estimateId: argData.id);

          await pl.hide();
          appController.update();
          homePageController.update();
          Get.back();
          showSnackBar(
              title: 'Estimate',
              message: res?.data['message'] ?? 'Estimate update successfully!');
          Navigator.popUntil(context, (route) => route.isCurrent);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => CommonPreviewUpdateDeleteView(
                templateUrl: estimate?.data?.templateUrl ?? '',
                invoiceUrl: estimate?.data?.estimateUrl,
                pageType: 'Estimate',
                dueDate: estimate?.data?.dueDate ?? DateTime.now(),
                typeNumber: estimate?.data?.estimateNumber ?? '',
                status: estimate?.data?.estimateStatus ?? 'Unchecked',
                clientName: estimate?.data?.client?.name ?? '',
                totalAmount: estimate?.data?.total.toString(),
                typesData: estimate?.data,
                fromCreate: false,
                docFile: estimateFile,
              ),
            ),
          );
        } else {
          Map<String, dynamic> draftData = {
            'business': StorageService.getBusinessId(),
            if (photoEditingController.text.isNotEmpty)
              if (photoEditingController.text.startsWith('http') == false)
                'attachmentImage':
                    await MultipartFile.fromFile(photoEditingController.text),
            // if (signatureImportPath != null && signatureImportPath!.isNotEmpty)
            // if (signatureImportPath!.startsWith('http') == false)
            'signatureImage': selectedSignature,
            // await MultipartFile.fromFile(signatureImportPath!),
            if (estimateNumber != '')
              'estimateNumber': estimateNumber.toString(),
            if (selectedClientId != null) 'client': selectedClientId.toString(),
            'productItems': jsonEncode(estimateProducts),
            'serviceItems': jsonEncode(estimateServices),
            'subtotal': (totalProductSubTotal + totalServiceSubTotal)
                .toStringAsFixed(2),
            if (discountAndChargeValue.isNotEmpty)
              'discountAndChargeValue':
                  jsonEncode(processMap(discountAndChargeValue)),
            if (discountAndChargeValue.isNotEmpty)
              'dueAmount': discountAndChargeValue['totalBalanceAmount']
                  .toStringAsFixed(2),
            if (estimateDate != null) 'issueDate': estimateDate,
            if (dueDate != null) 'dueDate': dueDate,
            if (addNoteEditingController.text.isNotEmpty)
              'note': addNoteEditingController.text,
            if (discountAndChargeValue.isNotEmpty)
              'total':
                  discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
            if (selectedPaymentMethodIds.isNotEmpty)
              'paymentDetail': jsonEncode(selectedPaymentMethodIds),
            if (totalServiceSubTotal != null)
              'serviceSubTotal': totalServiceSubTotal,
            if (totalProductSubTotal != null)
              'productSubTotal': totalProductSubTotal,
            'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
            'estimateStatus': isPaidEstimate == true ? 'Checked' : 'Unchecked',
          };
          Response? res = await EstimateRepository.updateDraftEstimate(
            estimateId: argData.id,
            data: draftData,
          );
          await homePageController.getAllBusinessEstimates();
          final estimate =
              await EstimateRepository.getEstimateById(estimateId: argData.id);
          await pl.hide();
          appController.update();
          homePageController.update();
          showSnackBar(
              title: 'Estimate',
              message: res?.data['message'] ?? 'Estimate update successfully!');

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => CommonPreviewUpdateDeleteView(
                templateUrl: estimate?.data?.templateUrl ?? '',
                invoiceUrl: estimate?.data?.estimateUrl,
                pageType: 'Estimate',
                dueDate: estimate?.data?.dueDate ?? DateTime.now(),
                typeNumber: estimate?.data?.estimateNumber ?? '',
                status: estimate?.data?.estimateStatus ?? 'Unchecked',
                clientName: estimate?.data?.client?.name ?? '',
                totalAmount: estimate?.data?.total.toString(),
                typesData: estimate?.data,
                fromCreate: false,
              ),
            ),
          );
        }
      }
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Estimate',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  // Craete PDF Generate Offline
  onPressedGenerateEstimate(BuildContext context, ProgressLoader pl) async {
    // if (invoiceNumber == '') {
    //   Get.snackbar('Invoice', 'Please Enter Invoice Name');
    // } else
    if (estimateDateController.text.isEmpty || estimateDate == null) {
      Get.snackbar('Estimate', 'Please Enter Estimate date');
    } else if (dueDateController.text.isEmpty || dueDate == null) {
      Get.snackbar('Estimate', 'Please Enter due date');
    } else if (appController.selectedBusiness?.id == null) {
      Get.snackbar('Estimate', 'Please Select business');
    } else if (clientNameController.text.isEmpty) {
      Get.snackbar('Estimate', 'Please Enter client name');
    } else if (selectedClientId == null) {
      Get.snackbar('Estimate', 'Please Select Valid Client');
    } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
      Get.snackbar('Estimate', 'Please Select product or service');
    }
    /* else if (photoEditingController.text.isEmpty) {
      Get.snackbar('Invoice', 'Please Select image');
    } else if (signatureImportPath == null || signatureImportPath!.isEmpty) {
      Get.snackbar('Invoice', 'Please Select signature');
    } else if (addNoteEditingController.text.isEmpty) {
      Get.snackbar('Invoice', 'Please Enter Note');
    } */
    else {
      onSavedDiscountAndChargesData();
      allMethodsList.clear();
      List<BankTransfer> finalBankInfo =
          removeDuplicateBankInfo(selectedBankInfo);
      List<Cheque> finalChequeList = removeDuplicateCheques(selectedchecqe);
      List<Paypal> finalPaypalAc = removeDuplicatePaypals(selectedPaypalAc);
      List<OtherPayment> finalOtherPayment =
          removeDuplicateOtherPayments(selectedAnyOtherMethod);
      await pl.show();
      List<Map<String, dynamic>> estimateProducts = [];
      List<Map<String, dynamic>> estimateServices = [];

      for (var element in selectedBankInfo) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedAnyOtherMethod) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedPaypalAc) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedchecqe) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedServices) {
        estimateServices.add({
          'service': element.id,
          'quantity': element.selectedQuantity,
          'price': element.basePrice?.toStringAsFixed(2) ?? '0.0',
        });
      }

      for (var element in selectedProducts) {
        estimateProducts.add({
          'product': element.id.toString(),
          'quantity': element.selectedQuantity.toString(),
          'price': element.sellingPrice?.toStringAsFixed(2) ?? '0.0',
          'basePrice': element.basePrice?.toStringAsFixed(2) ?? '0.0',
        });
      }

      BusinessClient? client;

      for (BusinessClient element in appController.businessClients) {
        if (element.id == selectedClientId) {
          client = element;
        }
      }

      for (var element in finalBankInfo) {
        allMethodsList.add(AllPaymentMethods(
          accountHolderName: element.accountHolderName,
          accountNumber: element.accountNumber,
          bankName: element.bankName,
          branchName: element.branchName,
          id: element.id,
          isSelected: element.isSelected,
          ifscCode: element.ifscCode,
        ));
      }

      for (var element in finalOtherPayment) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          address: element.address,
          mode: element.mode,
          isSelected: element.isSelected,
        ));
      }

      for (var element in finalPaypalAc) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          paypalId: element.paypalId,
          accountHolderName: element.accountHolderName,
        ));
      }

      for (var element in finalChequeList) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          accountHolderName: element.accountHolderName,
          chequeId: element.chequeId,
          accountNumber: element.accountHolderName,
        ));
      }

      File? estimateFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateIdTemp ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          alloverTaxList: selectedInvLvlTax,
          billType: 'Estimate',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          billTo: client ?? BusinessClient(),
          items: selectedProducts,
          services: selectedServices,
          date: estimateDate ?? DateTime.now(),
          dueDate: dueDate ?? DateTime.now().add(7.days),
          number: estimateNumber.isNotEmpty
              ? estimateNumber
              : 'EST_MINT_${appController.businessEstimateList.length + 1}',
          taxType: 'On Total',
          discountType: 'On Total',
          discountSubType:
              discountController.text.isEmpty ? 'Flat' : 'percentage',
          // customerSignature: customerSignature,
          // mySignature: mySignature,
          // signatureImage: signatureImage,
          // inclusive: inclusive,
          subTotalAmount: totalProductSubTotal + totalServiceSubTotal,
          totalAmount: totalAmount,
          discountAmount: discountController.text.isEmpty
              ? double.parse(flatAmountController.text.isEmpty
                  ? '0'
                  : flatAmountController.text)
              : double.parse(discountController.text.isEmpty
                  ? '0'
                  : discountController.text),
          totalTax: double.parse(totalTax.toString()),
          // shippingAmount: shippingAmount,
          amountDue: discountAndChargeValue['totalBalanceAmount'],
          taxRate: double.parse(totalTax.toString()),
          paidAmount: totalBalanceDue,
          totalChargeAmount: discountAndChargeValue['charges'] ?? 0,
          isOpen: true,
          note: addNoteEditingController.text,
          allPaymentMethods: allMethodsList,
          signatureImage: (signatureImportPath?.isNotEmpty ?? false)
              ? signatureImportPath.toString()
              : null,
          attachmentImage: (photoEditingController.text.isNotEmpty)
              ? photoEditingController.text.toString()
              : null,
        ),
      );

      ///
      try {
        Stream<List<int>>? stream;
        int? length;
        if (estimateFile?.path != null) {
          File file = File(estimateFile!.path);
          stream = file.openRead();
          length = await file.length();
        }
        Response? res = await EstimateRepository.createEstimate(
          data: {
            if (photoEditingController.text.isNotEmpty)
              'attachmentImage':
                  await MultipartFile.fromFile(photoEditingController.text),
            if (signatureImportPath != null)
              'signatureImage': selectedSignature,
            // await MultipartFile.fromFile(signatureImportPath!),
            'business': StorageService.getBusinessId(),
            if (estimateNumber.isNotEmpty)
              'estimateNumber': estimateNumber.toString(),
            if (selectedClientId != null) 'client': selectedClientId.toString(),
            if (estimateProducts.isNotEmpty)
              'productItems': jsonEncode(estimateProducts),
            if (estimateServices.isNotEmpty)
              'serviceItems': jsonEncode(estimateServices),
            'subtotal': (totalProductSubTotal + totalServiceSubTotal)
                .toStringAsFixed(2),
            if (discountAndChargeValue.isNotEmpty)
              'discountAndChargeValue':
                  jsonEncode(processMap(discountAndChargeValue)),
            if (discountAndChargeValue.isNotEmpty)
              'dueAmount': discountAndChargeValue['totalBalanceAmount']
                  .toStringAsFixed(2),
            if (estimateDate != null) 'issueDate': estimateDate,
            if (dueDate != null) 'dueDate': dueDate,
            if (addNoteEditingController.text.isNotEmpty)
              'note': addNoteEditingController.text,
            if (discountAndChargeValue.isNotEmpty)
              'total':
                  discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
            if (selectedPaymentMethodIds.isNotEmpty)
              'paymentDetail': jsonEncode(selectedPaymentMethodIds),
            if (totalServiceSubTotal != null)
              'serviceSubTotal': totalServiceSubTotal,
            if (totalProductSubTotal != null)
              'productSubTotal': totalProductSubTotal,
            'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
            'estimateStatus': isPaidEstimate == true ? 'Checked' : 'Unchecked',
            if (estimateFile?.path != null && estimateFile!.path.isNotEmpty)
              'estimateUrl': MultipartFile(stream!, length!,
                  filename: 'estimate.pdf',
                  contentType: DioMediaType.parse('application/pdf')),
          },
        );
        await homePageController.getAllBusinessEstimates();

        /// == == == == == NEEL * NAVIGATE TO PREVIEW SCREEN AFTER CREATE == == == == ==
        final estimate = await EstimateRepository.getEstimateById(
            estimateId: res?.data['data']['_id']);
        await pl.hide();

        homePageController.update();

        showSnackBar(
          title: 'Estimate',
          message: res?.data['message'] ?? 'Estimate create successfully!',
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => CommonPreviewUpdateDeleteView(
              invoiceUrl: estimate?.data?.estimateUrl,
              pageType: 'Estimate',
              dueDate: estimate?.data?.dueDate ?? DateTime.now(),
              typeNumber: estimate?.data?.estimateNumber ?? '',
              status: estimate?.data?.estimateStatus ?? 'Unchecked',
              clientName: estimate?.data?.client?.name ?? '',
              totalAmount: estimate?.data?.total.toString(),
              typesData: estimate?.data,
              fromCreate: true,
              templateUrl: estimate?.data?.templateUrl ?? '',
              docFile: estimateFile,
            ),
          ),
        );
      } on DioException catch (e) {
        await pl.hide();
        showSnackBar(
          title: 'Estimate',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  setAllEstimateData(ProgressLoader pl) async {
    await pl.show();
    List<String> selectedPaymentInfoss = [];
    if (argData != null) {
      if (argData.paymentDetail.bankTransfer.isNotEmpty) {
        selectedPaymentInfoss.add('Bank Transfer');
      }
      if (argData.paymentDetail.paypal.isNotEmpty) {
        selectedPaymentInfoss.add('Paypal');
      }
      if (argData.paymentDetail.cheque.isNotEmpty) {
        selectedPaymentInfoss.add('Cheque');
      }
      if (argData.paymentDetail.otherPayments.isNotEmpty) {
        selectedPaymentInfoss.add('Other Method');
      }
      if (argData.isSelectedCashPaymentMethod == true) {
        selectedPaymentInfoss.add('Cash');
      }

      for (var element in argData.serviceItems!) {
        selectedServices.add(
          ServiceData(
            id: element.serviceId,
            title: element.service,
            selectedQuantity: int.parse(element.quantity),
            sellingPrice: num.parse(element.price?.toString() ?? '0'),
          ),
        );
      }

      for (var element in argData.productItems) {
        selectedProducts.add(
          Product(
            id: element.productId,
            title: element.product,
            selectedQuantity: int.parse(element.quantity),
            sellingPrice: num.parse(element.price?.toString() ?? '0'),
          ),
        );
      }

      if (selectedProducts.isNotEmpty) {
        await setProduct();
      }
      if (selectedServices.isNotEmpty) {
        await setServices();
      }

      estimateStatus = argData.estimateStatus;
      isSavedSignature = true;
      isclientSelected = true;
      clientNameController.text = argData!.client?.name! ?? '';
      selectedClientId = argData!.client?.id! ?? '';
      discountAndChargeValue = argData.discountAndChargeValue ?? {};
      estimateNumberController.text = argData.estimateNumber ?? '';
      estimateNumber = argData.estimateNumber?.toString() ?? '';
      prefixController.text = argData.prefix ?? '';
      estimateNumberPrefix = argData.prefix ?? '';
      dueDate = argData.dueDate ?? DateTime.now();
      estimateDate = argData.issueDate ?? DateTime.now();
      photoEditingController.text = argData.attachmentImage ?? '';
      selectedBankInfo =
          removeDuplicateBankInfo(argData.paymentDetail!.bankTransfer);

      selectedchecqe = removeDuplicateCheques(argData.paymentDetail.cheque);
      selectedAnyOtherMethod =
          removeDuplicateOtherPayments(argData.paymentDetail.otherPayments);
      selectedPaymentInfo = selectedPaymentInfoss;
      selectedPaypalAc = removeDuplicatePaypals(argData.paymentDetail.paypal);
      totalServiceSubTotal = double.parse(argData.serviceSubTotal ?? '0');
      totalCharges = argData.discountAndChargeValue?['charges'] != null
          ? double.parse(argData.discountAndChargeValue['charges'].toString())
          : 0.0;
      totalDiscount = argData.discountAndChargeValue?['discount'] != null
          ? double.parse(argData.discountAndChargeValue['discount'].toString())
          : 0.0;
      totalTax = argData.discountAndChargeValue?['tax'] != null
          ? '${argData.discountAndChargeValue?['tax']}'
          : '0.0';
      grandTotal = argData.discountAndChargeValue?['grandTotalAmount'] != null
          ? double.parse(
              argData.discountAndChargeValue['grandTotalAmount'].toString())
          : 0.0;
      signatureImportPath = argData.signatureImage?.signatureImage;
      selectedSignature = selectedSignature =
          argData.signatureImage != null ? argData.signatureImage.id : '';
      isSelectedPaymentMethodCash = argData.isSelectedCashPaymentMethod!;
      totalProductSubTotal = double.parse(argData.productSubTotal ?? '0');
      totalBalanceDue = argData.dueAmount;
      estimateDateController.text =
          DateFormat('yMMMMd').format(argData.issueDate ?? DateTime.now());
      addNoteEditingController.text = argData.note ?? '';
      isPaidEstimate = argData.estimateStatus == 'Checked' ? true : false;
      isOpenMore = true;
    }
    setAllDiscountValue();
    calculationProductSubTotal(calcFrom: 'Product');
    calculationServiceSubTotal(calcFrom: 'Service');
    if (chargesControllerList.isEmpty) {
      isAddCharges = false;
    }
    if (discountController.text.isEmpty && flatAmountController.text.isEmpty) {
      isAddDiscount = false;
    }
    await pl.hide();
    update();
  }

  makeEstimatePaidUnPaid() {
    if (isPaidEstimate) {
      isPaidEstimate = false;
    } else {
      isPaidEstimate = true;
      // markPaidBottomSheet();
    }
    update();
  }

  void markPaidBottomSheet() {
    for (var element in markPaymentMethodList) {
      element['isSelected'] = false;
    }
    isSelectedMarkPaidOptions =
        markPaymentMethodList.any((item) => item['isSelected']);
    update();
    Get.bottomSheet(
      const MarkPaidBottomSheet(),
      isScrollControlled: true,
    );
  }

  onClickMarkPaidDone() async {
    for (var element in markPaymentMethodList) {
      if (element['isSelected'] == true) {
        bool isAvailable = selectedMarkPaid.contains(element);
        if (!isAvailable) {
          selectedMarkPaid.add(element);
        }
      } else {
        bool isAvailable = selectedMarkPaid.contains(element);
        if (isAvailable) {
          selectedMarkPaid.remove(element);
        }
      }
    }
    isPaidEstimate = true;
    Get.back();
    update();
  }

  void editBusinessInfo() {
    selectedCountry = appController.selectedBusiness?.countryCode ?? 'IN';
    businessNameController.text = appController.selectedBusiness?.name ?? '';
    phoneNumberController.text =
        appController.selectedBusiness?.mobileNumber.toString() ?? '';
    emailController.text = appController.selectedBusiness?.email ?? '';
    websiteController.text = appController.selectedBusiness?.website ?? '';
    streetAddressController.text =
        appController.selectedBusiness?.address?.street ?? '';
    cityController.text = appController.selectedBusiness?.address?.city ?? '';
    stateController.text = appController.selectedBusiness?.address?.state ?? '';
    postalCodeController.text =
        appController.selectedBusiness?.address?.postalCode ?? '';
    countryController.text =
        appController.selectedBusiness?.address?.country ?? '';
    businessLogoPath = appController.selectedBusiness?.logo ?? '';
    Get.to(() => const EditBusinessInfoPage());
  }

  void importbusinesslogo() async {
    businessLogoPath = await FileService.pickFileBottomsheet();
    update();
  }

  void fetchLocation() async {
    Get.dialog(const Center(
        child: SizedBox(
            height: 40, width: 40, child: CircularProgressIndicator())));
    position = await LocationService.getCurrentPosition();
    await LocationService.decodeLocation();
    Get.back();
    countryController.text = LocationService.placemark?.country ?? '';
    stateController.text = LocationService.placemark?.administrativeArea ?? '';
    cityController.text = LocationService.placemark?.locality ?? '';
    postalCodeController.text = LocationService.placemark?.postalCode ?? '';
    streetAddressController.text = [
      LocationService.placemark?.name ?? '',
      LocationService.placemark?.street ?? '',
      LocationService.placemark?.thoroughfare ?? ''
    ].join(', ');
    log('Latitude: ${position?.latitude}, longitude: ${position?.longitude}');
  }

  setProduct() async {
    await appController.getAllProductsOfCurrentBusiness('');
    if (selectedProducts.isEmpty) {
      for (int i = 0; i < appController.businessProducts.length; i++) {
        appController.businessProducts[i].selectedQuantity = 0;
      }
      for (ProductCollectionViewModel element in appController.collectionList) {
        if (element.product != null) {
          for (Product products in element.product!) {
            products.selectedQuantity = 0;
          }
        }
      }
    } else {
      for (int i = 0; i < appController.businessProducts.length; i++) {
        for (int j = 0; j < selectedProducts.length; j++) {
          if (appController.businessProducts[i].id == selectedProducts[j].id) {
            appController.businessProducts[i].selectedQuantity =
                selectedProducts[j].selectedQuantity;
            selectedProducts[j].quantity =
                appController.businessProducts[i].quantity;
            selectedProducts[j] = appController.businessProducts[i];
          }
        }
      }

      for (ProductCollectionViewModel element in appController.collectionList) {
        for (Product selectedProduct in selectedProducts) {
          for (Product product in element.product!) {
            if (selectedProduct == product) {
              product.selectedQuantity = selectedProduct.selectedQuantity;
            }
          }
        }
      }
    }
    update();
    appController.update();
  }

  void onPressedBackOnDiscountView() {
    chargeAmountController.clear();
    chargeItemNameController.clear();
    discountController.clear();
    flatAmountController.clear();
    taxAmountPrController.clear();
    taxLablController.clear();
    allChargesList.clear();
    isAddCharges = false;
    isAddDiscount = false;
    isAddTax = false;
    totalDiscount = 0.0;
    totalTax = '0.0';
    totalCharges = 0.0;
    totalBalanceAmount = 0.0;
    grandTotal = totalAmount;
    Get.back();
  }

  clearAllDiscount() {
    discountController.clear();
    flatAmountController.clear();
    isAddDiscount = false;
    totalDiscount = 0.0;
    discountAndChargeValue['discount'] = totalDiscount;
    discountAndChargeValue['discountAmount'] = discountController.text;
    discountAndChargeValue['flatAmount'] = flatAmountController.text;
    discountAndChargeValue['isAddDiscount'] = isAddDiscount;
    update();
  }

  void onSavedDiscountAndChargesData() {
    allChargesList.clear();
    if (chargesControllerList.isNotEmpty) {
      for (var element in chargesControllerList) {
        if (element.label.text.isNotEmpty && element.value.text.isNotEmpty) {
          allChargesList.add({
            'chargeLbl': element.label.text,
            'amount': element.value.text,
          });
        }
      }
    }

    List<Map<String, dynamic>> allTaxList = [];
    double finalAmount =
        totalProductSubTotal + totalServiceSubTotal - totalDiscount;

    double finalTax = 0.0;

    log(finalAmount.toString());

    for (var element in selectedInvLvlTax) {
      log('element.value :- ${element.value}');
      finalTax = (finalAmount * (element.value! / 100));
      log('final Tax :- $finalTax');
      allTaxList.add(
        {
          'id': element.id,
          'label': element.label,
          'value': element.value,
          'taxAmount': finalTax.toStringAsFixed(2),
          'taxDeduction': element.taxDeduction,
        },
      );
    }

    discountAndChargeValue = {
      'discount': totalDiscount,
      'tax': double.parse(totalTax).toStringAsFixed(2),
      'charges': totalCharges,
      'totalAmount': totalProductSubTotal + totalServiceSubTotal,
      'grandTotalAmount': grandTotal,
      'chargeAmount': chargeAmountController.text,
      'chargeItem': chargeItemNameController.text,
      'discountAmount': discountController.text,
      'flatAmount': flatAmountController.text,
      'taxAmount': taxAmountPrController.text.isEmpty
          ? '0'
          : (taxAmountPrController.text == 'null')
              ? '0'
              : taxAmountPrController.text,
      'taxLbl': taxLablController.text,
      'allChargesList': allChargesList.obs.value,
      'allTaxList': allTaxList,
      'isAddCharges': isAddCharges,
      'isAddDiscount': isAddDiscount,
      'totalBalanceAmount': totalBalanceAmount,
      'isAddTax': isAddTax,
    };

    log('discountAndChargeValue :- $discountAndChargeValue');
    // Get.back();
  }

  void onChangedDiscountValue(
      double totalAmount, String value, String feildName) {
    if (feildName == 'discount') {
      flatAmountController.text = '';
      if (value.isNotEmpty) {
        if (double.parse(value) >= 100) {
          discountController.text = '100';
        }
      }
    } else {
      discountController.text = '';
    }
    if (discountController.text.isEmpty &&
        flatAmountController.text.isNotEmpty) {
      calculateTotalDiscount(
          totalAmount, 0, double.parse(flatAmountController.text));
    } else if (flatAmountController.text.isEmpty &&
        discountController.text.isNotEmpty) {
      calculateTotalDiscount(
        totalAmount,
        double.parse(discountController.text),
        0,
      );
    } else if (flatAmountController.text.isEmpty &&
        discountController.text.isEmpty) {
      totalDiscount = 0.0;
      calculateTax();
      // calculationGrandTotal();
    } else {
      calculateTotalDiscount(
        totalAmount,
        double.parse(discountController.text),
        double.parse(flatAmountController.text),
      );
    }
  }

  double calculateTotalDiscount(
    double price,
    double percentDiscount,
    double flatDiscount,
  ) {
    if (percentDiscount > 0 && flatDiscount > 0) {
      log('DIS IF PART');
      double percentDiscountAmount = price * (percentDiscount / 100);
      totalDiscount = percentDiscountAmount + flatDiscount;
    } else if (percentDiscount > 0) {
      totalDiscount = price * (percentDiscount / 100);
    } else if (flatDiscount > 0) {
      if (flatDiscount > price) {
        flatAmountController.text = price.toStringAsFixed(2);
        totalDiscount = price;
      } else {
        totalDiscount = flatDiscount;
      }
    } else {
      totalDiscount = 0.0;
    }
    // calculationGrandTotal();
    calculateTax();
    return totalDiscount;
  }

  void setAllDiscountValue() {
    // if (discountAndChargeValue.isEmpty) {
    //   Get.to(() => const DiscountTaxAndChargePageView(),
    //       transition: Transition.downToUp);
    // } else {
    log('$discountAndChargeValue');
    chargeAmountController.text = discountAndChargeValue['chargeAmount'] ?? '';
    chargeItemNameController.text = discountAndChargeValue['chargeItem'] ?? '';
    discountController.text =
        discountAndChargeValue['discountAmount']?.toString() ?? '';
    flatAmountController.text =
        discountAndChargeValue['flatAmount']?.toString() ?? '';
    taxAmountPrController.text =
        discountAndChargeValue['taxAmount']?.toString() ?? '';
    taxLablController.text = discountAndChargeValue['taxLbl']?.toString() ?? '';
    allChargesList = List<Map<String, dynamic>>.from(
        discountAndChargeValue['allChargesList']);
    isAddCharges = discountAndChargeValue['isAddCharges'];
    isAddDiscount = discountAndChargeValue['isAddDiscount'];
    isAddTax = discountAndChargeValue['isAddTax'];
    selectedInvLvlTax = List<ProductTax>.from(
        discountAndChargeValue['allTaxList']
            .map((x) => ProductTax.fromJson(x)));
    totalDiscount = double.parse(discountAndChargeValue['discount'].toString());
    totalTax = discountAndChargeValue['tax'].toString();
    totalBalanceAmount =
        double.parse(discountAndChargeValue['totalBalanceAmount'].toString());
    totalCharges = double.parse(discountAndChargeValue['charges'].toString());
    grandTotal =
        double.parse(discountAndChargeValue['grandTotalAmount'].toString());
    totalAmount =
        double.parse(discountAndChargeValue['totalAmount'].toString());
    log('$allChargesList');
    log(jsonEncode(selectedInvLvlTax));

    for (var element in allChargesList) {
      chargesControllerList.add(ChargesControllerViewModel(
          label: TextEditingController(
              text: element['chargeLbl']?.toString() ?? ''),
          value: TextEditingController(
              text: element['amount']?.toString() ?? '')));
      chargesFocusNode.add(FocusNode());
    }
    //   Get.to(() => const DiscountTaxAndChargePageView());
    // }
  }

  // onPressedTaxAddRemoveButton(String value, double totalAmount) {
  //   if (taxLablController.text.isEmpty) {
  //     Get.snackbar('Tax', 'Please enter tax Label.');
  //   } else {
  //     if (taxAmountPrController.text.isEmpty) {
  //       Get.snackbar('Tax', 'Please enter tax amount.');
  //     } else {
  //       if (value == 'add') {
  //         calculateTax(
  //             totalAmount, double.parse(taxAmountPrController.text), true);
  //       } else {
  //         calculateTax(
  //             totalAmount, double.parse(taxAmountPrController.text), false);
  //       }
  //     }
  //   }
  // }

  onChnagedTaxAmountPr(String value) {
    if (value.isNotEmpty) {
      if (double.parse(value) >= 100) {
        taxAmountPrController.text = '100';
      }
    }
  }

  String calculateTax() {
    double totalAmount =
        totalProductSubTotal + totalServiceSubTotal - totalDiscount;

    log('totalAmount is here :- $totalAmount');

    double rate = 0.0;

    for (var element in selectedInvLvlTax) {
      if (element.taxDeduction == 0) {
        rate += element.value ?? 0.0;
        log('rate :- $rate');
      } else if (element.taxDeduction == 1) {
        rate -= element.value ?? 0.0;
        log('rate :- $rate');
      }
    }

    bool addTax = false;
    addTax = rate >= 0.0;
    log('addTax :- $addTax');

    if (addTax) {
      totalTax = (totalAmount * (rate / 100)).toString();
      log('Total Tax is here :- $totalTax');
      calculationGrandTotal();
      return totalTax;
    } else {
      totalTax = '${(totalAmount * (rate / 100))}';
      log('Total Tax is here :- $totalTax');
      calculationGrandTotal();
      return totalTax;
    }
  }

  void onPressedMoreCharges() {
    if (chargeItemNameController.text.isEmpty) {
      showSnackBar(
        title: 'Charges',
        message: 'Please enter charges item name.',
        bgColor: AppColors.red,
      );
    } else if (chargeAmountController.text.isEmpty) {
      showSnackBar(
        title: 'Charges',
        message: 'Please enter charges totalAmount.',
        bgColor: AppColors.red,
      );
    } else {
      allChargesList.add({
        'chargeLbl': chargeItemNameController.text,
        'amount': chargeAmountController.text,
      });
      // if (totalCharges == 0.0) {
      //   totalCharges = double.parse(chargeAmountController.text);
      // } else {
      //   totalCharges += double.parse(chargeAmountController.text);
      // }
      // calculationGrandTotal();
      // appController.closeKeyboard();
      calculateTotalChargeAmount();
      chargeItemNameController.text = '';
      chargeAmountController.text = '';
    }
  }

  /// NEEL
  calculateTotalChargeAmount() {
    double totalChargeAmount = 0.0;
    for (Map<String, dynamic> item in allChargesList) {
      totalChargeAmount += double.parse(item['amount']);
    }
    totalCharges = totalChargeAmount;
    log(totalCharges.toString());
    calculationGrandTotal();
    appController.closeKeyboard();
    update();
  }

  void onChangeVariable(String value) {
    if (value == 'discount') {
      isAddDiscount = true;
    } else if (value == 'tax') {
      isAddTax = true;
    } else if (value == 'charge') {
      allChargesList.clear();
      isAddCharges = true;
    }
  }

  removeSelectedProduct(Product product) {
    selectedProducts.remove(product);
    calculationProductSubTotal();
    update();
  }

  calculationProductSubTotal({String? calcFrom}) {
    totalProductSubTotal = 0.0;
    num price = 0.0;
    for (var element in selectedProducts) {
      // if (element.priceWithTax == 0.0) {
      //   price = element.priceWithoutTax ?? 0;
      // } else {
      //   price = element.priceWithTax ?? 0;
      // }
      totalProductSubTotal += element.selectedQuantity! *
          double.parse(element.sellingPrice?.toString() ?? '0');
    }
    calculationGrandTotal(calcFrom: calcFrom);
    update();
  }

  double calculateGrandTotalDiscountAndTax(
      double price, double percentDiscount, double flatDiscount,
      {bool? isUpdate}) {
    if (isUpdate == false) {
      if (discountAndChargeValue['discount'] != null ||
          discountAndChargeValue['charges'] != null ||
          discountAndChargeValue['tax'] != null ||
          totalBalanceDue != 0.0) {
        chargeAmountController.text =
            discountAndChargeValue['chargeAmount'] != null
                ? discountAndChargeValue['chargeAmount'].toString()
                : '';
        chargeItemNameController.text =
            discountAndChargeValue['chargeItem'] != null
                ? discountAndChargeValue['chargeItem'].toString()
                : '';
        discountController.text =
            discountAndChargeValue['discountAmount'] != null
                ? discountAndChargeValue['discountAmount'].toString()
                : discountController.text;
        flatAmountController.text = discountAndChargeValue['flatAmount'] != null
            ? discountAndChargeValue['flatAmount'].toString()
            : flatAmountController.text;
        taxAmountPrController.text = discountAndChargeValue['taxAmount'] != null
            ? discountAndChargeValue['taxAmount'].toString()
            : '';
        taxLablController.text = discountAndChargeValue['taxLbl'] != null
            ? discountAndChargeValue['taxLbl'].toString()
            : '';

        allChargesList = List<Map<String, dynamic>>.from(
            discountAndChargeValue['allChargesList'] ?? []);
        isAddCharges = discountAndChargeValue['isAddCharges'] ?? false;
        isAddDiscount = discountAndChargeValue['isAddDiscount'] ??
                (discountController.text.isNotEmpty ||
                    flatAmountController.text.isNotEmpty)
            ? true
            : false;
        isAddTax = discountAndChargeValue['isAddTax'] ?? false;
        totalDiscount =
            double.parse(discountAndChargeValue['discount']?.toString() ?? '0');
        totalTax = discountAndChargeValue['tax']?.toString() ?? '';
        totalBalanceAmount = double.parse(
            discountAndChargeValue['totalBalanceAmount']?.toString() ?? '0');
        totalCharges =
            double.parse(discountAndChargeValue['charges']?.toString() ?? '0');
        grandTotal = double.parse(
            discountAndChargeValue['grandTotalAmount']?.toString() ?? '0');
        totalAmount = double.parse(
            discountAndChargeValue['totalAmount']?.toString() ?? '0');
      }
    }

    calculateTotalDiscount(totalProductSubTotal + totalServiceSubTotal,
        percentDiscount, flatDiscount);

    if (discountAndChargeValue['discount'] != null ||
        discountAndChargeValue['charges'] != null ||
        discountAndChargeValue['tax'] != null ||
        totalBalanceDue != 0.0) {
      discountAndChargeValue = {
        'discount': totalDiscount,
        'tax': totalTax,
        'charges': totalCharges,
        'totalAmount': totalAmount,
        'grandTotalAmount': grandTotal,
        'chargeAmount': chargeAmountController.text,
        'chargeItem': chargeItemNameController.text,
        'discountAmount': discountController.text,
        'flatAmount': flatAmountController.text,
        'taxAmount': taxAmountPrController.text,
        'taxLbl': taxLablController.text,
        'allChargesList': allChargesList.obs.value,
        'isAddCharges': isAddCharges,
        'isAddDiscount': isAddDiscount,
        'totalBalanceAmount': totalBalanceAmount,
        'isAddTax': isAddTax,
      };

      log('discountAndChargeValue :- $discountAndChargeValue');
    }
    return totalDiscount;
  }

  calculationGrandTotal({String? calcFrom}) {
    if (calcFrom != null) {
      calculateGrandTotalDiscountAndTax(
          totalProductSubTotal + totalServiceSubTotal,
          discountController.text.isEmpty
              ? 0
              : double.parse(discountController.text),
          flatAmountController.text.isEmpty
              ? 0
              : double.parse(flatAmountController.text),
          isUpdate: argData != null);
    }
    grandTotal = totalProductSubTotal +
        totalServiceSubTotal -
        totalDiscount +
        totalCharges +
        double.parse(totalTax);
    totalBalanceAmount = totalProductSubTotal +
        totalServiceSubTotal -
        totalDiscount +
        totalCharges +
        double.parse(totalTax) -
        totalBalanceDue;
    discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;
    discountAndChargeValue['grandTotalAmount'] = grandTotal;
    discountAndChargeValue['totalAmount'] =
        totalProductSubTotal + totalServiceSubTotal;
    update();
  }

  setServices() async {
    await appController.getAllServicesOfCurrentBusiness();
    log('selectedServices :- $selectedServices');
    if (selectedServices.isEmpty) {
      for (var i = 0; i < appController.businessServices.length; i++) {
        appController.businessServices[i].selectedQuantity = 0;
      }

      for (var element in appController.collectionList) {
        log('element.services :- ${element.services}');
        if (element.services != null) {
          for (var service in element.services!) {
            service.selectedQuantity = 0;
          }
        }
      }
    } else {
      for (var i = 0; i < appController.businessServices.length; i++) {
        for (var j = 0; j < selectedServices.length; j++) {
          if (appController.businessServices[i].id == selectedServices[j].id) {
            appController.businessServices[i].selectedQuantity =
                selectedServices[j].selectedQuantity;

            /// NEEL * =======
            selectedServices[j].quantity =
                appController.businessServices[i].quantity;

            selectedServices[j] = appController.businessServices[i];

            /// ==============
          }
        }
      }

      for (var element in appController.collectionList) {
        for (var selectedService in selectedServices) {
          for (var service in element.services!) {
            if (selectedService == service) {
              service.selectedQuantity = selectedService.selectedQuantity;
            }
          }
        }
      }
    }
    update();
    appController.update();
  }

  removeSelectedService(ServiceData service) {
    selectedServices.remove(service);
    calculationServiceSubTotal();
    update();
  }

  calculationServiceSubTotal({String? calcFrom}) {
    totalServiceSubTotal = 0.0;
    num price = 0;
    for (var element in selectedServices) {
      // if (element.priceWithTax == 0) {
      //   price = element.priceWithoutTax!;
      // } else {
      //   price = element.priceWithTax!;
      // }
      log('price :- $price');
      totalServiceSubTotal += element.selectedQuantity! *
          double.parse(element.sellingPrice?.toString() ?? '0');
    }
    calculationGrandTotal(calcFrom: calcFrom);
    update();
  }

  void filterClients() {
    final query = clientNameController.text.toLowerCase();
    filteredClients = appController.businessClients.where((client) {
      final nameLower = client.name?.toLowerCase() ?? '';
      final numberLower = client.mobileNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();

    update();
  }

  getAllInvLvlTax() async {
    try {
      CountryBaseTaxModel res = await TaxRepository.getAllInvLvlTax(
          businessId: StorageService.getBusinessId());
      log('getAllInvLvlTax :- $res');
      taxList = res.data ?? [];
      for (var element in taxList) {
        for (var tax in selectedInvLvlTax) {
          if (element.id == tax.taxId) {
            element.isSelected = true;
          }
        }
      }
      update();
    } catch (e) {
      log('Get Country Wise Tax API Error :- ${e.toString()}');
    }
  }

  getCountryWiseTaxAPI() async {
    try {
      CountryBaseTaxModel res = await TaxRepository.getCountryBaseTax(
          country:
              appController.selectedBusiness?.address?.country?.toLowerCase() ??
                  '');
      log('CountryBaseTaxModel :- $res');
      countryBaseTaxList = res.data ?? [];
      update();
    } catch (e) {
      log('Get Country Wise Tax API Error :- ${e.toString()}');
    }
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('create_estimate_screen', {});
    if (Get.arguments != null) {
      argData = Get.arguments[0];
      receivedTemplateIdTemp = Get.arguments[1];
    }

    selectedBankInfo.clear();
    selectedPaypalAc.clear();
    selectedchecqe.clear();
    selectedAnyOtherMethod.clear();
    // estimateDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    // dueDateController.text =
    //     DateFormat('yMMMMd').format(DateTime.now().add(7.days));
    // dueDate = DateTime.now().add(7.days);
    // estimateDate = DateTime.now();
    filteredClients = appController.businessClients;
    clientNameController.addListener(filterClients);
    getCountryWiseTaxAPI();
    getAllInvLvlTax();
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });

    super.onInit();
  }

  @override
  void onClose() {
    clientNameController.removeListener(filterClients);
    super.onClose();
  }

  saveDraftEstimate(ProgressLoader pl) async {
    onSavedDiscountAndChargesData();
    selectedPaymentMethodIds.clear();
    appController.closeKeyboard();
    await pl.show();
    try {
      List<Map<String, dynamic>> estimateProducts = [];
      for (var element in selectedProducts) {
        estimateProducts.add({
          'product': element.id.toString(),
          // 'priceWithDiscount': element.priceWithDiscount.toString(),
          'quantity': element.selectedQuantity.toString(),
          'price': element.sellingPrice ?? '0',
        });
      }

      List<Map<String, dynamic>> estimateServices = [];
      for (var element in selectedServices) {
        estimateServices.add({
          'service': element.id,
          // 'priceWithDiscount': element.priceWithDiscount.toString(),
          'quantity': element.selectedQuantity,
          'price': element.sellingPrice?.toStringAsFixed(2) ?? '0.0',
          // 'price': element.priceWithTax ?? element.priceWithoutTax,
        });
      }

      for (var element in selectedBankInfo) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedAnyOtherMethod) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedPaypalAc) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedchecqe) {
        selectedPaymentMethodIds.add(element.id!);
      }

      Map<String, dynamic> draftData = {
        'business': StorageService.getBusinessId(),
        if (photoEditingController.text.isNotEmpty)
          'attachmentImage':
              await MultipartFile.fromFile(photoEditingController.text),
        if (signatureImportPath != null) 'signatureImage': selectedSignature,
        // await MultipartFile.fromFile(signatureImportPath!),
        if (estimateNumber != '') 'estimateNumber': estimateNumber.toString(),

        if (estimateNumber.isNotEmpty && estimateNumberPrefix.isNotEmpty)
          'prefix': estimateNumberPrefix.toString(),

        if (selectedClientId != null) 'client': selectedClientId.toString(),
        if (estimateProducts.isNotEmpty)
          'productItems': jsonEncode(estimateProducts),
        if (estimateServices.isNotEmpty)
          'serviceItems': jsonEncode(estimateServices),
        if (totalProductSubTotal != 0.0 && totalServiceSubTotal != 0.0)
          'subtotal':
              (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
        if (discountAndChargeValue.isNotEmpty)
          'discountAndChargeValue':
              jsonEncode(processMap(discountAndChargeValue)),

        if (discountAndChargeValue.isNotEmpty)
          'dueAmount':
              discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2),
        if (estimateDate != null) 'issueDate': estimateDate,
        if (dueDate != null) 'dueDate': dueDate,
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
        if (discountAndChargeValue.isNotEmpty)
          'total':
              discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
        if (selectedPaymentMethodIds.isNotEmpty)
          'paymentDetail': jsonEncode(selectedPaymentMethodIds),
        if (totalServiceSubTotal != null)
          'serviceSubTotal': totalServiceSubTotal,
        if (totalProductSubTotal != null)
          'productSubTotal': totalProductSubTotal,
        'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
        'estimateStatus': 'Draft',
      };
      Response? res =
          await EstimateRepository.createDraftEstimate(data: draftData);
      await homePageController.getAllBusinessEstimates();
      appController.update();
      homePageController.update();
      await pl.hide();
      Get.back();
      Get.back();
      showSnackBar(
        title: 'Estimate',
        message: res?.data['message'] ?? 'Draft saved successfully!',
      );
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE DRAFT ESTIMATE == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Estimate',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE DRAFT ESTIMATE == ERROR == $e');
    }
  }

  ///online preview
//   previewEstimate(ProgressLoader pl) async {
//     pl.show();
//     try {
//       List<Map<String, dynamic>> estimateProducts = [];
//       for (var element in selectedProducts) {
//         estimateProducts.add({
//           'product': element.id.toString(),
//           // 'priceWithDiscount': element.priceWithDiscount.toString(),
//           'quantity': element.selectedQuantity.toString(),
//           'price': element.sellingPrice?.toString() ?? '0',
//         });
//       }
//
//       List<Map<String, dynamic>> estimateServices = [];
//       for (var element in selectedServices) {
//         estimateServices.add({
//           'service': element.id,
//           // 'priceWithDiscount': element.priceWithDiscount.toString(),
//           'quantity': element.selectedQuantity,
//           'price': element.sellingPrice?.toString() ?? '0',
//           // 'price': element.priceWithTax ?? element.priceWithoutTax,
//         });
//       }
//       selectedPaymentMethodIds.clear();
//       for (var element in selectedBankInfo) {
//         selectedPaymentMethodIds.add(element.id ?? '');
//       }
//
//       for (var element in selectedAnyOtherMethod) {
//         selectedPaymentMethodIds.add(element.id ?? '');
//       }
//
//       for (var element in selectedPaypalAc) {
//         selectedPaymentMethodIds.add(element.id ?? '');
//       }
//
//       for (var element in selectedchecqe) {
//         selectedPaymentMethodIds.add(element.id ?? '');
//       }
//       onSavedDiscountAndChargesData();
//       Map<String, dynamic> draftData = {
//         'business': StorageService.getBusinessId(),
//         if (photoEditingController.text.isNotEmpty)
//           'attachmentImage':
//               await MultipartFile.fromFile(photoEditingController.text),
//         if (signatureImportPath != null) 'signatureImage': selectedSignature,
//         // await MultipartFile.fromFile(signatureImportPath!),
//         if (estimateNumber != '') 'estimateNumber': estimateNumber.toString(),
//         if (selectedClientId != null) 'client': selectedClientId.toString(),
//         'productItems': jsonEncode(estimateProducts),
//         'serviceItems': jsonEncode(estimateServices),
//         if (totalProductSubTotal != 0.0 && totalServiceSubTotal != 0.0)
//           'subtotal':
//               (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
//         if (discountAndChargeValue.isNotEmpty)
//           'discountAndChargeValue':
//               jsonEncode(processMap(discountAndChargeValue)),
//         if (discountAndChargeValue.isNotEmpty)
//           'dueAmount':
//               discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2),
//         if (estimateDate != null) 'issueDate': estimateDate,
//         if (dueDate != null) 'dueDate': dueDate,
//         if (addNoteEditingController.text.isNotEmpty)
//           'note': addNoteEditingController.text,
//         if (discountAndChargeValue.isNotEmpty)
//           'total':
//               discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
//         if (selectedPaymentMethodIds.isNotEmpty)
//           'paymentDetail': jsonEncode(selectedPaymentMethodIds),
//         if (totalServiceSubTotal != null)
//           'serviceSubTotal': totalServiceSubTotal,
//         if (totalProductSubTotal != null)
//           'productSubTotal': totalProductSubTotal,
//         'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
//         'estimateStatus': 'Draft',
//       };
//
//       final res = await CommonRepository.invoicePreview(
//         data: draftData,
//         apiEndPoint: ApiEndpoint.estimatePreview,
//       );
//       pl.hide();
//       if (res.data['imageUrl1'] != null) {
//         Get.toNamed(Routes.PREVIEW_PAGE, arguments: res.data['imageUrl1']);
//       } else {
//         showSnackBar(
//           title: 'Estimate',
//           message: res.data['message'] ?? 'Preview page not found',
//           bgColor: AppColors.red,
//         );
//       }
//     } on DioException catch (e) {
//       await pl.hide();
//       showSnackBar(
//         title: 'Estimate',
//         message: e.response?.data['message'] ?? 'Something went wrong.',
//         bgColor: AppColors.red,
//       );
//     } catch (e) {
//       await pl.hide();
//       log('$e');
//     }
//   }

  ///offline preview

  previewEstimate(ProgressLoader pl) async {
    await pl.show();
    try {
      onSavedDiscountAndChargesData();
      allMethodsList.clear();
      List<BankTransfer> finalBankInfo =
          removeDuplicateBankInfo(selectedBankInfo);
      List<Cheque> finalChequeList = removeDuplicateCheques(selectedchecqe);
      List<Paypal> finalPaypalAc = removeDuplicatePaypals(selectedPaypalAc);
      List<OtherPayment> finalOtherPayment =
          removeDuplicateOtherPayments(selectedAnyOtherMethod);
      await pl.show();
      List<Map<String, dynamic>> estimateProducts = [];
      List<Map<String, dynamic>> estimateServices = [];

      for (var element in selectedBankInfo) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedAnyOtherMethod) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedPaypalAc) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedchecqe) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedServices) {
        estimateServices.add({
          'service': element.id,
          'quantity': element.selectedQuantity,
          'price': element.basePrice?.toStringAsFixed(2) ?? '0.0',
        });
      }

      for (var element in selectedProducts) {
        estimateProducts.add({
          'product': element.id.toString(),
          'quantity': element.selectedQuantity.toString(),
          'price': element.sellingPrice?.toStringAsFixed(2) ?? '0.0',
          'basePrice': element.basePrice?.toStringAsFixed(2) ?? '0.0',
        });
      }

      BusinessClient? client;

      for (BusinessClient element in appController.businessClients) {
        if (element.id == selectedClientId) {
          client = element;
        }
      }

      for (var element in finalBankInfo) {
        allMethodsList.add(AllPaymentMethods(
          accountHolderName: element.accountHolderName,
          accountNumber: element.accountNumber,
          bankName: element.bankName,
          branchName: element.branchName,
          id: element.id,
          isSelected: element.isSelected,
          ifscCode: element.ifscCode,
        ));
      }

      for (var element in finalOtherPayment) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          address: element.address,
          mode: element.mode,
          isSelected: element.isSelected,
        ));
      }

      for (var element in finalPaypalAc) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          paypalId: element.paypalId,
          accountHolderName: element.accountHolderName,
        ));
      }

      for (var element in finalChequeList) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          accountHolderName: element.accountHolderName,
          chequeId: element.chequeId,
          accountNumber: element.accountHolderName,
        ));
      }

      File? estimateFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateIdTemp ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          alloverTaxList: selectedInvLvlTax,
          billType: 'Estimate',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          billTo: client ?? BusinessClient(),
          items: selectedProducts,
          services: selectedServices,
          date: estimateDate ?? DateTime.now(),
          dueDate: dueDate ?? DateTime.now().add(7.days),
          number: estimateNumber.isNotEmpty
              ? estimateNumber
              : 'EST_MINT_${appController.businessEstimateList.length + 1}',
          taxType: 'On Total',
          discountType: 'On Total',
          discountSubType:
              discountController.text.isEmpty ? 'Flat' : 'percentage',
          // customerSignature: customerSignature,
          // mySignature: mySignature,
          // signatureImage: signatureImage,
          // inclusive: inclusive,
          subTotalAmount: totalProductSubTotal + totalServiceSubTotal,
          totalAmount: totalAmount,
          discountAmount: discountController.text.isEmpty
              ? double.parse(flatAmountController.text.isEmpty
                  ? '0'
                  : flatAmountController.text)
              : double.parse(discountController.text.isEmpty
                  ? '0'
                  : discountController.text),
          totalTax: double.parse(totalTax.toString()),
          // shippingAmount: shippingAmount,
          amountDue: discountAndChargeValue['totalBalanceAmount'],
          taxRate: double.parse(totalTax.toString()),
          paidAmount: totalBalanceDue,
          totalChargeAmount: discountAndChargeValue['charges'] ?? 0,
          isOpen: true,
          note: addNoteEditingController.text,
          allPaymentMethods: allMethodsList,
          signatureImage: (signatureImportPath?.isNotEmpty ?? false)
              ? signatureImportPath.toString()
              : null,
          attachmentImage: (photoEditingController.text.isNotEmpty)
              ? photoEditingController.text.toString()
              : null,
        ),
      );

      pl.hide();
      Get.to(
        () => PreviewPageView(
          docFile: estimateFile,
        ),
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  List<BankTransfer> removeDuplicateBankInfo(List<BankTransfer> bankList) {
    final Map<String, BankTransfer> uniqueMap = {};

    for (var bank in bankList) {
      if (bank.id != null) {
        uniqueMap[bank.id!] = bank; // The latest occurrence will be kept
      }
    }

    return uniqueMap.values.toList();
  }

  List<Cheque> removeDuplicateCheques(List<Cheque> chequeList) {
    final Map<String, Cheque> uniqueMap = {};

    for (var cheque in chequeList) {
      if (cheque.id != null) {
        uniqueMap[cheque.id!] = cheque; // Keep only the latest occurrence
      }
    }

    return uniqueMap.values.toList();
  }

  List<Paypal> removeDuplicatePaypals(List<Paypal> paypalList) {
    final Map<String, Paypal> uniqueMap = {};

    for (var paypal in paypalList) {
      if (paypal.id != null) {
        uniqueMap[paypal.id!] = paypal;
      }
    }

    return uniqueMap.values.toList();
  }

  List<OtherPayment> removeDuplicateOtherPayments(
      List<OtherPayment> paymentList) {
    final Map<String, OtherPayment> uniqueMap = {};

    for (var payment in paymentList) {
      if (payment.id != null) {
        uniqueMap[payment.id!] = payment; // Keep only the latest occurrence
      }
    }

    return uniqueMap.values.toList();
  }

  updateDraftEstimate(ProgressLoader pl) async {
    selectedPaymentMethodIds.clear();
    try {
      pl.show();
      List<Map<String, dynamic>> estimateProducts = [];
      for (var element in selectedProducts) {
        estimateProducts.add({
          'product': element.id.toString(),
          // 'priceWithDiscount': element.priceWithDiscount.toString(),
          'quantity': element.selectedQuantity.toString(),
          'price': element.sellingPrice ?? 0,
          // 'price': (element.priceWithTax == 0)
          //     ? element.priceWithoutTax ?? 0
          //     : element.priceWithTax ?? 0,
        });
      }

      List<Map<String, dynamic>> estimateServices = [];
      for (var element in selectedServices) {
        estimateServices.add({
          'service': element.id,
          // 'priceWithDiscount': element.priceWithDiscount.toString(),
          'price': element.sellingPrice ?? 0,
          'quantity': element.selectedQuantity,
          // 'price': (element.priceWithTax == 0)
          //     ? element.priceWithoutTax ?? 0
          //     : element.priceWithTax ?? 0,
        });
      }

      for (var element in selectedBankInfo) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedAnyOtherMethod) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedPaypalAc) {
        selectedPaymentMethodIds.add(element.id!);
      }

      for (var element in selectedchecqe) {
        selectedPaymentMethodIds.add(element.id!);
      }
      onSavedDiscountAndChargesData();

      Map<String, dynamic> draftData = {
        'business': StorageService.getBusinessId(),
        if (photoEditingController.text.isNotEmpty)
          if (photoEditingController.text.startsWith('http') == false)
            'attachmentImage':
                await MultipartFile.fromFile(photoEditingController.text),
        if (signatureImportPath != null && signatureImportPath!.isNotEmpty)
          // if (signatureImportPath!.startsWith('http') == false)
          'signatureImage': selectedSignature,
        // await MultipartFile.fromFile(signatureImportPath!),
        if (estimateNumber != '') 'estimateNumber': estimateNumber.toString(),

        if (estimateNumber.isNotEmpty && estimateNumberPrefix.isNotEmpty)
          'prefix': estimateNumberPrefix.toString(),

        if (selectedClientId.toString().isNotEmpty)
          'client': selectedClientId.toString(),
        'productItems': jsonEncode(estimateProducts),
        'serviceItems': jsonEncode(estimateServices),
        if (totalProductSubTotal != 0.0 && totalServiceSubTotal != 0.0)
          'subtotal':
              (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
        if (discountAndChargeValue.isNotEmpty)
          'discountAndChargeValue':
              jsonEncode(processMap(discountAndChargeValue)),
        if (discountAndChargeValue.isNotEmpty)
          'dueAmount':
              discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2),
        if (estimateDate != null) 'issueDate': estimateDate,
        if (dueDate != null) 'dueDate': dueDate,
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
        if (discountAndChargeValue.isNotEmpty)
          'total': discountAndChargeValue['grandTotalAmount'].toString(),
        if (selectedPaymentMethodIds.isNotEmpty)
          'paymentDetail': jsonEncode(selectedPaymentMethodIds),
        if (totalServiceSubTotal != null)
          'serviceSubTotal': totalServiceSubTotal,
        if (totalProductSubTotal != null)
          'productSubTotal': totalProductSubTotal,
        'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
        'estimateStatus': 'Draft',
      };

      log('draft data = $draftData');

      await EstimateRepository.updateDraftEstimate(
        estimateId: argData.id,
        data: draftData,
      );
      await homePageController.getAllBusinessEstimates();
      appController.update();
      homePageController.update();
      pl.hide();
      Get.back();
      Get.back();
      showSnackBar(
        title: 'Estimate',
        message: 'Estimate saved successfully!',
      );
    } on DioException catch (e) {
      pl.hide();
      showSnackBar(
        title: 'Estimate',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      pl.hide();
      log('$e');
    }
  }

  showDraftBottomsheet(ProgressLoader pl, BuildContext context) {
    if (estimateStatus == null) {
      if (estimateNumberController.text.isEmpty &&
          clientNameController.text.isEmpty &&
          selectedClientId == null &&
          (selectedProducts.isEmpty && selectedServices.isEmpty) &&
          photoEditingController.text.isEmpty &&
          signatureImportPath == null) {
        Get.back();
      } else {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            contentPadding: EdgeInsets.zero,
            titlePadding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(0.r))),
            content: CommonDraftBottomSheet(
              onClose: () {
                Get.back();
              },
              onDiscard: () {
                Get.back();
                Get.back();
              },
              onDraft: () async {
                Get.back();
                argData != null
                    ? await adService.showInterAds(() async {
                        await updateDraftEstimate(pl);
                      }, AdsLabel.estimateIntrestitial)
                    : await adService.showInterAds(() async {
                        await saveDraftEstimate(pl);
                      }, AdsLabel.estimateIntrestitial);
              },
            ),
          ),
        );

        /// SAVE DRAFT DIALOG
        // Get.defaultDialog(
        //   title: 'Draft',
        //   content: Column(
        //     mainAxisSize: MainAxisSize.min,
        //     children: [
        //       Text(
        //         'Save Estimate as draft ?',
        //         style: TextStyles.semiBold(18.sp),
        //       ),
        //     ],
        //   ),
        //   actions: [
        //     TextButton(
        //       onPressed: () async {
        //         argData != null
        //             ? await updateDraftEstimate(pl)
        //             : await saveDraftEstimate(pl);
        //       },
        //       child: Text(
        //         argData != null ? 'Update' : 'Yes',
        //         style: TextStyles.medium(20.sp, fontColor: AppColors().dynamicThemeColor),
        //       ),
        //     ),
        //     TextButton(
        //       onPressed: () {
        //         Get.back();
        //         Get.back();
        //       },
        //       child: Text(
        //         'No',
        //         style: TextStyles.medium(20.sp, fontColor: AppColors().dynamicThemeColor),
        //       ),
        //     ),
        //   ],
        //   titleStyle: TextStyles.bold(22.sp),
        // );
      }
    } else {
      Get.back();
    }
  }

  openBatchBottomSheet(Product product, int val) {
    Get.bottomSheet(
      BatchBottomSheet(
        onClose: () {
          Get.back();
        },
        onDiscard: () {
          Get.back();
        },
        onAddBatch: () {
          Get.back();
          Get.to(
            () => CreateBatchView(
              product: product,
              isUpdate: false,
              fromSelection: true,
              val: val,
              page: 'Estimate',
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  openProductQtySheet({
    required int index,
    required Product product,
  }) {
    Get.bottomSheet(
      ProductQuantitySheet(
        index: index,
        page: 'Estimate',
        product: product,
      ),
      isScrollControlled: true,
    );
  }

  saveProductQuantity(int index, int quantity) {
    if (discountController.text.isNotEmpty ||
        flatAmountController.text.isNotEmpty) {
      discountController.clear();
      flatAmountController.clear();
      isAddDiscount = false;
    }
    selectedProducts[index].selectedQuantity = quantity;
    calculationProductSubTotal(calcFrom: 'Product');
    update();
  }

  openServiceQtySheet({required int index, required ServiceData service}) {
    Get.bottomSheet(
      ServiceQuantitySheet(
        index: index,
        page: 'Estimate',
        service: service,
      ),
      isScrollControlled: true,
    );
  }

  saveServiceQuantity(int index, int quantity) {
    if (discountController.text.isNotEmpty ||
        flatAmountController.text.isNotEmpty) {
      discountController.clear();
      flatAmountController.clear();
      isAddDiscount = false;
    }
    selectedServices[index].selectedQuantity = quantity;
    calculationServiceSubTotal(calcFrom: 'Service');
    update();
  }

  String? requireValidation(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    }
    return null;
  }

  TextEditingController productController = TextEditingController();

  String? productServiceValidation() {
    if (selectedProducts.isEmpty && selectedServices.isEmpty) {
      return 'Product / Service is Required';
    }
    return null;
  }

  removeSignature() {
    signatureImportPath = null;
    selectedSignature = '';
    update();
  }

  onSaveSelectedTax() {
    selectedInvLvlTax.clear();
    for (var element in taxList) {
      if (element.isSelected == true) {
        selectedInvLvlTax.add(element);
      }
    }
    for (var element in countryBaseTaxList) {
      if (element.isSelected == true) {
        selectedInvLvlTax.add(element);
      }
    }

    log('selectedInvLvlTax :- ${jsonEncode(selectedInvLvlTax)}');
    calculateTax();
    Get.back();
  }

  double calculateAllCharges() {
    totalCharges = 0.0;
    for (var element in chargesControllerList) {
      totalCharges += double.parse(
          element.value.text.isEmpty ? '0' : element.value.text.toString());
    }
    calculationGrandTotal();
    update();
    return totalCharges;
  }

  removePhoto() {
    photoEditingController.clear();
    update();
  }

  void onProductsReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    Product product = selectedProducts.removeAt(oldIndex);
    selectedProducts.insert(newIndex, product);
    update();
  }

  void onServicesReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    ServiceData service = selectedServices.removeAt(oldIndex);
    selectedServices.insert(newIndex, service);
    update();
  }
}
