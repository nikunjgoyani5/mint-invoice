import 'dart:convert';
import '../../../data/models/pdf_model.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../utils/firebase_events.dart';
import '../../../../exports.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/country_base_tax_model.dart';
import '../../../data/models/create_invoice_model.dart' as create;
import '../../../data/models/payment_method_details_response_model.dart';
import '../../../data/models/request/add_invoice_request)model.dart';
import '../../../data/repositories/common_repository.dart';
import '../../../data/repositories/invoice_repository.dart';
import '../../../data/repositories/tax_repository.dart';
import '../../../theme/common_widget/common_client_dialoge.dart';
import '../../../theme/common_widget/common_draft_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/invoice_level_tax_bottomsheet.dart/tax_listing_bottomsheet.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../preview_page/views/preview_page_view.dart';
import '../../product_list_page/views/batch/create_batch_view.dart';
import '../../product_list_page/views/batch_bottomsheet.dart';
import '../../product_list_page/views/product_quantity_sheet.dart';
import '../../service_list_page/views/service_quantity_sheet.dart';
import '../../settings_page/controllers/settings_page_controller.dart';
import '../views/create_invoice_page_view.dart';

class RecivedPaymentViewModel {
  final TextEditingController amount;
  String selectedPaymentMethod;
  String selectedPaymentDate;
  final TextEditingController transactionId;
  final TextEditingController notes;
  DateTime receivedPaymentDate;
  bool amountIsMandatory;
  bool selectedPaymentIsMandatory;
  bool selectedDateIsMandatory;

  RecivedPaymentViewModel({
    required this.amount,
    required this.selectedPaymentMethod,
    required this.selectedPaymentDate,
    required this.transactionId,
    required this.notes,
    required this.receivedPaymentDate,
    this.amountIsMandatory = false,
    this.selectedPaymentIsMandatory = false,
    this.selectedDateIsMandatory = false,
  });
}

class ChargesControllerViewModel {
  TextEditingController label;
  TextEditingController value;

  ChargesControllerViewModel({
    required this.label,
    required this.value,
  });
}

class CreateInvoicePageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController photoEditingController = TextEditingController();
  TextEditingController addNoteEditingController = TextEditingController();
  TextEditingController invoiceDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));
  TextEditingController dueDateController = TextEditingController(
      text: DateFormat('yMMMMd').format(DateTime.now().add(7.days)));
  TextEditingController invoiceNumberController = TextEditingController();
  TextEditingController prefixController = TextEditingController(text: 'INV');
  TextEditingController businessNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController industryController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController gstNumberController = TextEditingController();
  TextEditingController clientNameController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController flatAmountController = TextEditingController();
  TextEditingController taxLablController = TextEditingController(text: 'TDS');
  TextEditingController taxAmountPrController = TextEditingController();
  TextEditingController chargeItemNameController = TextEditingController();
  TextEditingController chargeAmountController = TextEditingController();
  TextEditingController receivedAmountController = TextEditingController();
  TextEditingController receivedTranController = TextEditingController();
  TextEditingController receivedNoteController = TextEditingController();
  SettingsPageController settingController = Get.put(SettingsPageController());

  final _maxMobileLength = 10.obs;
  int get maxMobileLength => _maxMobileLength.value;
  set maxMobileLength(int value) => _maxMobileLength.value = value;

  final _isCheckTax = true.obs;

  bool get isCheckTax => _isCheckTax.value;

  set isCheckTax(bool value) => _isCheckTax.value = value;

  final _chargesControllerList = <ChargesControllerViewModel>[].obs;

  List<ChargesControllerViewModel> get chargesControllerList =>
      _chargesControllerList.value;

  set chargesControllerList(List<ChargesControllerViewModel> value) =>
      _chargesControllerList.value = value;

  final _chargesFocusNode = <FocusNode>[].obs;

  List<FocusNode> get chargesFocusNode => _chargesFocusNode.value;

  set chargesFocusNode(List<FocusNode> value) =>
      _chargesFocusNode.value = value;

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

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  final _selectedProducts = <Product>[].obs;

  List<Product> get selectedProducts => _selectedProducts;

  set selectedProducts(List<Product> value) => _selectedProducts.value = value;

  final _selectedServices = <ServiceData>[].obs;

  List<ServiceData> get selectedServices => _selectedServices.value;

  set selectedServices(List<ServiceData> value) =>
      _selectedServices.value = value;

  /// NEEL
  final _invoiceDate = DateTime.now().obs;

  DateTime? get invoiceDate => _invoiceDate.value;

  set invoiceDate(DateTime? value) => _invoiceDate.value = value!;

  final _receviedPaymentList = <RecivedPaymentViewModel>[
    RecivedPaymentViewModel(
      amount: TextEditingController(),
      selectedPaymentMethod: 'Select Payment Method',
      selectedPaymentDate: DateFormat('dd/MM/yyyy').format(DateTime.now()),
      transactionId: TextEditingController(),
      notes: TextEditingController(),
      receivedPaymentDate: DateTime.now(),
    )
  ].obs;

  List<RecivedPaymentViewModel> get receviedPaymentList =>
      _receviedPaymentList.value;

  set receviedPaymentList(List<RecivedPaymentViewModel> value) =>
      _receviedPaymentList.value = value;

  /// ORIGINAL
  // final _invoiceDate = Rx<DateTime?>(null);
  // DateTime? get invoiceDate => _invoiceDate.value;
  // set invoiceDate(DateTime? value) => _invoiceDate.value = value;

  /// NEEL
  // final _dueDate = DateTime.now().add(7.days).obs;
  // DateTime? get dueDate => _dueDate.value;
  // set dueDate(DateTime? value) => _dueDate.value = value!;

  /// ORIGINAL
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

  final _receivedPaymentDate = Rx<DateTime?>(null);

  DateTime? get receivedPaymentDate => _receivedPaymentDate.value;

  set receivedPaymentDate(DateTime? value) =>
      _receivedPaymentDate.value = value;

  final _invoiceNumberPrefix = 'INV'.obs;

  String get invoiceNumberPrefix => _invoiceNumberPrefix.value;

  set invoiceNumberPrefix(String value) => _invoiceNumberPrefix.value = value;

  final _invoiceNumber = Rx<String?>(null);

  String? get invoiceNumber => _invoiceNumber.value;

  set invoiceNumber(String? value) => _invoiceNumber.value = value;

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

  final _allReceivedPaymentList = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get allReceivedPaymentList =>
      _allReceivedPaymentList;

  set allReceivedPaymentList(List<Map<String, dynamic>> value) =>
      _allReceivedPaymentList.value = value;

  final _totalCharges = 0.00.obs;

  double get totalCharges => _totalCharges.value;

  set totalCharges(double value) => _totalCharges.value = value;

  final _totalDiscount = 0.0.obs;

  double get totalDiscount => _totalDiscount.value;

  set totalDiscount(double value) => _totalDiscount.value = value;

  final _totalTax = '0.0'.obs;

  get totalTax => _totalTax.value;

  set totalTax(value) => _totalTax.value = value;

  final _totalAmount = 0.0.obs;

  get totalAmount => _totalAmount.value;

  set totalAmount(value) => _totalAmount.value = value;

  final _grandTotal = 0.0.obs;

  get grandTotal => _grandTotal.value;

  set grandTotal(value) => _grandTotal.value = value;

  final _selectedPaymentMethod = 'Select Payment Method'.obs;

  get selectedPaymentMethod => _selectedPaymentMethod.value;

  set selectedPaymentMethod(value) => _selectedPaymentMethod.value = value;

  final _selectedPaymentDate =
      DateFormat('dd/MM/yyyy').format(DateTime.now()).obs;

  String get selectedPaymentDate => _selectedPaymentDate.value;

  set selectedPaymentDate(String value) => _selectedPaymentDate.value = value;

  final _totalBalanceDue = 0.0.obs;

  double get totalBalanceDue => _totalBalanceDue.value;

  set totalBalanceDue(double value) => _totalBalanceDue.value = value;

  final _isReceivedPaymentEdit = false.obs;

  bool get isReceivedPaymentEdit => _isReceivedPaymentEdit.value;

  set isReceivedPaymentEdit(bool value) => _isReceivedPaymentEdit.value = value;

  final _selectedReceivedPaymentIndex = Rx<int?>(null);

  int? get selectedReceivedPaymentIndex => _selectedReceivedPaymentIndex.value;

  set selectedReceivedPaymentIndex(int? value) =>
      _selectedReceivedPaymentIndex.value = value;

  final _totalBalanceAmount = 0.0.obs;

  double get totalBalanceAmount => _totalBalanceAmount.value;

  set totalBalanceAmount(double value) => _totalBalanceAmount.value = value;

  final _totalServiceSubTotal = 0.0.obs;

  double get totalServiceSubTotal => _totalServiceSubTotal.value;

  set totalServiceSubTotal(double value) => _totalServiceSubTotal.value = value;

  final _totalProductSubTotal = 0.0.obs;

  double get totalProductSubTotal => _totalProductSubTotal.value;

  set totalProductSubTotal(double value) => _totalProductSubTotal.value = value;

  final _isPaidInvoice = false.obs;

  bool get isPaidInvoice => _isPaidInvoice.value;

  set isPaidInvoice(bool value) => _isPaidInvoice.value = value;

  final _discountAndChargeValue = <String, dynamic>{}.obs;

  Map<String, dynamic> get discountAndChargeValue =>
      _discountAndChargeValue.value;

  set discountAndChargeValue(Map<String, dynamic> value) =>
      _discountAndChargeValue.value = value;

  final _selectedBankInfo = <BankTransfer>[].obs;

  List<BankTransfer> get selectedBankInfo => _selectedBankInfo.value;

  set selectedBankInfo(List<BankTransfer> value) =>
      _selectedBankInfo.value = value;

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

  final _isPaymentInfo = false.obs;

  bool get isPaymentInfo => _isPaymentInfo.value;

  set isPaymentInfo(bool value) => _isPaymentInfo.value = value;

  final _businessLogoPath = Rx<String?>(null);
  get businessLogoPath => _businessLogoPath.value;
  set businessLogoPath(value) => _businessLogoPath.value = value;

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

  final _selectedMarkPaid = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get selectedMarkPaid => _selectedMarkPaid.value;

  set selectedMarkPaid(List<Map<String, dynamic>> value) =>
      _selectedMarkPaid.value = value;

  final _filteredClients = <BusinessClient>[].obs;

  List<BusinessClient> get filteredClients => _filteredClients.value;

  set filteredClients(List<BusinessClient> value) =>
      _filteredClients.value = value;

  final _isclientSelected = false.obs;

  bool get isclientSelected => _isclientSelected.value;

  set isclientSelected(bool value) => _isclientSelected.value = value;
  final _isClientListShow = false.obs;

  bool get isClientListShow => _isClientListShow.value;

  set isClientListShow(bool value) => _isClientListShow.value = value;

  final _selectedClientId = Rx<String?>(null);

  String? get selectedClientId => _selectedClientId.value;

  set selectedClientId(String? value) => _selectedClientId.value = value;

  final _invoiceStatus = Rx<String?>(null);

  get invoiceStatus => _invoiceStatus.value;

  set invoiceStatus(value) => _invoiceStatus.value = value;

  final _selectedPaymentMethodIds = <String>[].obs;

  List<String> get selectedPaymentMethodIds => _selectedPaymentMethodIds.value;

  set selectedPaymentMethodIds(List<String> value) =>
      _selectedPaymentMethodIds.value = value;

  RxBool isLoading = false.obs;

  final _selectedContactClient = Contact().obs;

  Contact get selectedContactClient => _selectedContactClient.value;

  set selectedContactClient(Contact value) =>
      _selectedContactClient.value = value;

  final _selectedSignature = ''.obs;

  String get selectedSignature => _selectedSignature.value;

  set selectedSignature(String value) => _selectedSignature.value = value;

  ScrollController scrollController = ScrollController();

  RxBool isCustomizeQty = true.obs;

  int? receivedTemplateIdTemp;

  List templateList = [
    Assets.images.mainTemplate.path,
    Assets.images.template1.path,
    Assets.images.template2.path,
    Assets.images.template3.path,
    Assets.images.template4.path,
    Assets.images.template5.path,
    Assets.images.template7.path,
  ];

  RxInt selectedTemplateId = 0.obs;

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

  // List<contacts.Contact> userContactList = [];

  // setContacts() {
  //   for (var element in userContactList) {
  //     filteredClients.add(BusinessClient(
  //         name: element.displayName,
  //         mobileNumber:
  //             element.phones.isNotEmpty ? element.phones.first.number : '',
  //         isPhoneBook: true));
  //   }
  //   update();
  // }

  List<Map<String, dynamic>> get markPaymentMethodList =>
      _markPaymentMethodList.value;

  set markPaymentMethodList(List<Map<String, dynamic>> value) =>
      _markPaymentMethodList.value = value;

  HomePageController homePageController = Get.find();

  var argData = Get.arguments[0];
  bool? convertFromEstimate = Get.arguments[1];

  final _selectedCountry = 'IN'.obs;

  String get selectedCountry => _selectedCountry.value;

  set selectedCountry(String value) => _selectedCountry.value = value;

  final _phoneCode = '91'.obs;

  String get phoneCode => _phoneCode.value;

  set phoneCode(String value) => _phoneCode.value = value;

  final _taxDropDownList = <String>['TDS', 'TCS'].obs;

  List<String> get taxDropDownList => _taxDropDownList.value;

  set taxDropDownList(List<String> value) => _taxDropDownList.value = value;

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

  final _dueDateValue = 'Due Date'.obs;
  String get dueDateValue => _dueDateValue.value;
  set dueDateValue(String value) => _dueDateValue.value = value;

  removeBusinessImage(ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await BusinessDetailsRepository.removeBusinessImage(
        businessID: appController.selectedBusiness?.id ?? '',
      );
      await appController.getAllBusinessInfo();
      await pl.hide();
      businessLogoPath = null;
      update();
      appController.update();
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
          title: 'Business',
          message: e.response?.data['message'],
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  @override
  Future<void> onInit() async {
    FirebaseEvents.setFirebaseEvent('create_invoice_screen', {});
    receivedTemplateIdTemp = Get.arguments[3];
    getAllInvLvlTax();
    getCountryWiseTaxAPI();
    filteredClients = appController.businessClients;
    clientNameController.addListener(filterClients);
    super.onInit();
  }

  @override
  void onClose() {
    clientNameController.removeListener(filterClients);
    super.onClose();
  }

  openInvoiceLevelTaxBottomSheet() {
    for (var element in taxList) {
      for (var tax in selectedInvLvlTax) {
        if (element.id == tax.taxId) {
          element.isSelected = true;
        }
      }
    }
    for (var element in countryBaseTaxList) {
      for (var tax in selectedInvLvlTax) {
        if (element.id == tax.taxId) {
          element.isSelected = true;
        }
      }
    }

    update();

    Get.bottomSheet(
      const TaxListingBottomsheet(
        page: 'Invoice',
      ),
      isScrollControlled: true,
    );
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

  void filterClients() {
    final query = clientNameController.text.toLowerCase();
    filteredClients = appController.businessClients.where((client) {
      final nameLower = client.name?.toLowerCase() ?? '';
      final numberLower = client.mobileNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();

    update();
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

  Future<DateTime?> pickDate(
      {DateTime? initialDate,
      bool isDueDate = false,
      DateTime? firstDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: (isDueDate) ? (invoiceDate ?? DateTime.now()) : DateTime(2000),
      lastDate: (isDueDate) ? DateTime(2100) : DateTime.now(),
    );
  }

  Future<void> pickInvoiceDate() async {
    DateTime? pickedDate = invoiceDate ?? DateTime.now();
    pickedDate = await pickDate(initialDate: invoiceDate ?? DateTime.now());
    if (pickedDate != null) {
      invoiceDate = pickedDate;
      invoiceDateController.text = DateFormat('yMMMMd').format(invoiceDate!);
      update();
      if (dueDate != null) {
        if (dueDate!
            .difference(invoiceDate ?? DateTime.now())
            .inDays
            .isNegative) {
          dueDate = (invoiceDate ?? DateTime.now()).add(7.days);
          dueDateController.text = DateFormat('yMMMMd').format(dueDate!);
        }
        update();
      }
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
    }
    update();
  }

  void removeDueDate() {
    dueDate = null;
    dueDateController.text = '';
    update();
  }

  onPressedEditInvoiceNumber() {
    invoiceNumber = invoiceNumberController.text;
    invoiceNumberPrefix = prefixController.text;
    update();
    Get.back();
  }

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
          address: jsonEncode(addressData.toString()),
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
            message: e.response?.data['message'] ?? 'Something went wrong',
            bgColor: AppColors.red);
        await pl.hide();
      } catch (e) {
        log('$e');
        await pl.hide();
      }
    }
  }

  void editInvoiceNumber(BuildContext context) {
    Get.bottomSheet(
      const EditInvoiceNumberBottomsheetView(),
      isScrollControlled: true,
    );
  }

  // void markPaidBottomSheet() {
  //   for (var element in markPaymentMethodList) {
  //     element['isSelected'] = false;
  //   }
  //   isSelectedMarkPaidOptions =
  //       markPaymentMethodList.any((item) => item['isSelected']);
  //   update();
  //   Get.bottomSheet(
  //     const MarkPaidBottomSheet(),
  //     isScrollControlled: true,
  //   );
  // }

  void editBusinessInfo() {
    selectedCountry = appController.selectedBusiness?.countryCode ?? 'IN';
    businessNameController.text = appController.selectedBusiness?.name ?? '';
    phoneNumberController.text =
        appController.selectedBusiness?.mobileNumber?.toString() ?? '';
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
    businessLogoPath = appController.selectedBusiness?.logo;
    Get.to(() => const EditBusinessInfoPageView(),
        transition: Transition.downToUp);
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

  void onPressedMoreCharges() {
    if (chargeItemNameController.text.isEmpty) {
      showSnackBar(
          title: 'Charges',
          message: 'Please enter charges item name.',
          bgColor: AppColors.red);
    } else if (chargeAmountController.text.isEmpty) {
      showSnackBar(
          title: 'Charges',
          message: 'Please enter charges totalAmount.',
          bgColor: AppColors.red);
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

  double calculateTotalDiscount(
      double price, double percentDiscount, double flatDiscount) {
    if (percentDiscount > 0 && flatDiscount > 0) {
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

  // onPressedTaxAddRemoveButton(String value, double totalAmount) {
  //   if (taxLablController.text.isEmpty) {
  //     showSnackBar(
  //         title: 'Tax',
  //         message: 'Please enter tax Label.',
  //         bgColor: AppColors.red);
  //   } else {
  //     if (taxAmountPrController.text.isEmpty) {
  //       showSnackBar(
  //           title: 'Tax',
  //           message: 'Please enter tax amount.',
  //           bgColor: AppColors.red);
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

  // onChnagedTaxAmountPr(String value) {
  //   if (value.isNotEmpty) {
  //     if (double.parse(value) >= 100) {
  //       taxAmountPrController.text = '100';
  //     }
  //     if (isCheckTax) {
  //       onPressedTaxAddRemoveButton(
  //           'add', (totalProductSubTotal + totalServiceSubTotal));
  //     } else {
  //       onPressedTaxAddRemoveButton(
  //           'remove', (totalProductSubTotal + totalServiceSubTotal));
  //     }
  //   }
  // }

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
        'isAddCharges': (chargesControllerList
                .any((e) => e.label.text.isNotEmpty && e.value.text.isNotEmpty))
            ? true
            : false,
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
    totalBalanceAmount = (totalProductSubTotal + totalServiceSubTotal) -
        totalDiscount +
        totalCharges +
        double.parse(totalTax) -
        totalBalanceDue;
    discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;
    discountAndChargeValue['grandTotalAmount'] = grandTotal;
    discountAndChargeValue['totalAmount'] =
        totalProductSubTotal + totalServiceSubTotal;
    log('===> Grand Total := $grandTotal');
    update();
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
      'isAddCharges': (chargesControllerList
              .any((e) => e.label.text.isNotEmpty && e.value.text.isNotEmpty))
          ? true
          : false,
      'isAddDiscount': isAddDiscount,
      'totalBalanceAmount': totalBalanceAmount,
      'isAddTax': isAddTax,
    };

    log('discountAndChargeValue :- $discountAndChargeValue');
    // Get.back();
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

  openPaymentMethod() async {
    await Get.bottomSheet(
      const PaymentMethodBottomsheetView(
        page: 'Invoice',
      ),
      isScrollControlled: true,
    );
  }

  onSelectReceivePaymentMethod(String value) {
    selectedPaymentMethod = value;

    Get.back();
  }

  Future<void> pickReceivedPaymentDate(DateTime paymentDate) async {
    DateTime? pickedDate = paymentDate;
    pickedDate =
        await pickDate(initialDate: receivedPaymentDate ?? DateTime.now());
    if (pickedDate != null) {
      receivedPaymentDate = pickedDate;
      selectedPaymentDate =
          DateFormat('dd/MM/yyyy').format(receivedPaymentDate!);
    }
  }

  void onSaveReceivedPayment() {
    if (receviedPaymentList.isEmpty) {
      receviedPaymentList.add(RecivedPaymentViewModel(
        amount: TextEditingController(),
        selectedPaymentMethod: 'Select Payment Method',
        selectedPaymentDate: DateFormat('dd/MM/yyyy').format(DateTime.now()),
        transactionId: TextEditingController(),
        notes: TextEditingController(),
        receivedPaymentDate: DateTime.now(),
      ));
    } else {
      if (receviedPaymentList.last.amount.text.isEmpty) {
        receviedPaymentList.last.amountIsMandatory = true;
        showSnackBar(
            title: 'Received Payment',
            message: 'Please enter received amount.',
            bgColor: AppColors.red);
      } else if (receviedPaymentList.last.selectedPaymentMethod ==
              'Select Payment Method' ||
          receviedPaymentList.last.selectedPaymentMethod == '') {
        receviedPaymentList.last.selectedPaymentIsMandatory = true;

        showSnackBar(
            title: 'Received Payment',
            message: 'Please select payment method.',
            bgColor: AppColors.red);
      } else if (receviedPaymentList.last.selectedPaymentDate ==
              'Select Date' ||
          receviedPaymentList.last.selectedPaymentDate == '') {
        receviedPaymentList.last.selectedDateIsMandatory = true;
        showSnackBar(
            title: 'Received Payment',
            message: 'Please select payment date.',
            bgColor: AppColors.red);
      } else if (double.parse(receviedPaymentList.last.amount.text) == 0) {
        showSnackBar(
            title: 'Received Payment',
            message: 'Amount can\'t be 0.',
            bgColor: AppColors.red);
      } else {
        // allReceivedPaymentList.add({
        //   'receivedPaymentDate': receviedPaymentList.last.selectedPaymentDate,
        //   'receivedAmount': receviedPaymentList.last.amount.text,
        //   'receivedPaymentMethod': receviedPaymentList.last.selectedPaymentMethod,
        //   'ReceivedPaymentTranId': receviedPaymentList.last.transactionId.text,
        //   'ReceivedPaymentNote': receviedPaymentList.last.notes.text,
        //   'receivedPaymentDateTime': receviedPaymentList.last.receivedPaymentDate,
        // });
        // if (totalBalanceDue == 0.0) {
        //   totalBalanceDue = double.parse(receivedAmountController.text);
        //   totalBalanceAmount = grandTotal - totalBalanceDue;
        // } else {
        //   totalBalanceDue += double.parse(receivedAmountController.text);
        //   totalBalanceAmount = grandTotal - totalBalanceDue;
        // }

        // discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;

        appController.closeKeyboard();
        receviedPaymentList.add(RecivedPaymentViewModel(
          amount: TextEditingController(),
          selectedPaymentMethod: 'Select Payment Method',
          selectedPaymentDate: DateFormat('dd/MM/yyyy').format(DateTime.now()),
          transactionId: TextEditingController(),
          notes: TextEditingController(),
          receivedPaymentDate: DateTime.now(),
        ));
        update();
      }
    }

    update();
  }

  void onClickRecivedPaymentList(int index) {
    isReceivedPaymentEdit = true;
    selectedReceivedPaymentIndex = index;
    selectedPaymentDate = allReceivedPaymentList[index]['receivedPaymentDate'];
    receivedAmountController.text =
        allReceivedPaymentList[index]['receivedAmount'].toString();
    selectedPaymentMethod =
        allReceivedPaymentList[index]['receivedPaymentMethod'];
    receivedTranController.text =
        allReceivedPaymentList[index]['ReceivedPaymentTranId'];
    receivedNoteController.text =
        allReceivedPaymentList[index]['ReceivedPaymentNote'];
  }

  void onEditReceivedPayment(String method) {
    if (method == 'delete') {
      totalBalanceDue -= double.parse(receivedAmountController.text);
      totalBalanceAmount = grandTotal - totalBalanceDue;
      discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;
      allReceivedPaymentList.removeAt(selectedReceivedPaymentIndex!);
    } else {
      totalBalanceDue -= double.parse(
          allReceivedPaymentList[selectedReceivedPaymentIndex!]
                  ['receivedAmount']
              .toString());
      totalBalanceDue += double.parse(receivedAmountController.text);
      // **********
      // NEEL
      totalBalanceAmount = grandTotal - totalBalanceDue;
      discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;
      // **********
      allReceivedPaymentList[selectedReceivedPaymentIndex!]['receivedAmount'] =
          receivedAmountController.text;
      allReceivedPaymentList[selectedReceivedPaymentIndex!]
          ['receivedPaymentMethod'] = selectedPaymentMethod;
      allReceivedPaymentList[selectedReceivedPaymentIndex!]
          ['ReceivedPaymentTranId'] = receivedTranController.text;
      allReceivedPaymentList[selectedReceivedPaymentIndex!]
          ['ReceivedPaymentNote'] = receivedNoteController.text;
      allReceivedPaymentList[selectedReceivedPaymentIndex!]
          ['receivedPaymentDate'] = selectedPaymentDate;
    }
    appController.closeKeyboard();
    receivedAmountController.clear();
    receivedTranController.clear();
    receivedNoteController.clear();
    selectedPaymentDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    selectedPaymentMethod = 'Select Payment Method';
    isReceivedPaymentEdit = false;
    selectedReceivedPaymentIndex = null;
    update();
  }

  void onPressedBackOnReceivedPaymentView() {
    receivedAmountController.clear();
    receivedTranController.clear();
    receivedNoteController.clear();
    selectedPaymentDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    selectedPaymentMethod = 'Select Payment Method';
    isReceivedPaymentEdit = false;
    selectedReceivedPaymentIndex = null;
    Get.back();
  }

  removeSelectedService(ServiceData service) {
    selectedServices.remove(service);
    calculationServiceSubTotal();
    update();
  }

  removeSelectedProduct(Product product) {
    selectedProducts.remove(product);
    calculationProductSubTotal();
    update();
  }

  setServices() async {
    await appController.getAllServicesOfCurrentBusiness();
    if (selectedServices.isEmpty) {
      for (int i = 0; i < appController.businessServices.length; i++) {
        appController.businessServices[i].selectedQuantity = 0;
      }

      for (ProductCollectionViewModel element in appController.collectionList) {
        if (element.services != null) {
          for (ServiceData service in element.services!) {
            service.selectedQuantity = 0;
          }
        }
      }
    } else {
      for (int i = 0; i < appController.businessServices.length; i++) {
        for (int j = 0; j < selectedServices.length; j++) {
          if (appController.businessServices[i].id == selectedServices[j].id) {
            appController.businessServices[i].selectedQuantity =
                selectedServices[j].selectedQuantity;
            selectedServices[j].quantity =
                appController.businessServices[i].quantity;
            selectedServices[j] = appController.businessServices[i];
          }
        }
      }

      for (ProductCollectionViewModel element in appController.collectionList) {
        for (ServiceData selectedService in selectedServices) {
          for (ServiceData service in element.services!) {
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

  calculationServiceSubTotal({String? calcFrom}) {
    totalServiceSubTotal = 0.0;
    num price = 0;
    for (var element in selectedServices) {
      totalServiceSubTotal += element.selectedQuantity! *
          double.parse(element.sellingPrice?.toString() ?? '0.0');
    }
    checkAlreadyPaidAmountCondition();
    calculationGrandTotal(calcFrom: calcFrom);
    update();
  }

  calculationProductSubTotal({String? calcFrom}) {
    totalProductSubTotal = 0.0;
    num price = 0.0;
    for (var element in selectedProducts) {
      totalProductSubTotal += element.selectedQuantity! *
          double.parse(element.sellingPrice?.toString() ?? '0.0');
    }
    checkAlreadyPaidAmountCondition();
    calculationGrandTotal(calcFrom: calcFrom);
    update();
  }

  checkAlreadyPaidAmountCondition() async {
    num totalAlreadyPaidAmount = 0.0;

    if (allReceivedPaymentList.isNotEmpty) {
      for (var item in allReceivedPaymentList) {
        totalAlreadyPaidAmount +=
            double.parse((item['receivedAmount'] ?? 0.0).toString());
      }
    }

    if ((totalProductSubTotal +
            totalServiceSubTotal +
            double.parse(totalTax.toString()) -
            totalDiscount +
            totalCharges) <
        totalAlreadyPaidAmount) {
      allReceivedPaymentList.clear();
      receviedPaymentList.clear();
      await onRemoveReceviedPayment();
      update();
    }
  }

  onClickAddPaymentMethod() {
    if (selectedPaymentInfo.isEmpty) {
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
      Get.toNamed(Routes.PAYMENT_INFO_PAGE, arguments: 'Invoice');
    } else {
      isPaymentInfo = true;
      Get.toNamed(Routes.PAYMENT_INFO_PAGE, arguments: 'Invoice');
    }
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

  //OFFLINE PDF GENERATE FUNCTION
  // onPressedGenerateInvoice(BuildContext context, ProgressLoader pl) async {
  //   // if (invoiceNumber == '') {
  //   //   Get.snackbar('Invoice', 'Please Enter Invoice Name');
  //   // } else
  //   if (invoiceDateController.text.isEmpty || invoiceDate == null) {
  //     Get.snackbar('Invoice', 'Please Enter invoice date');
  //   } else if (dueDateController.text.isEmpty || dueDate == null) {
  //     Get.snackbar('Invoice', 'Please Enter due date');
  //   } else if (appController.selectedBusiness?.id == null) {
  //     Get.snackbar('Invoice', 'Please Select business');
  //   } else if (clientNameController.text.isEmpty) {
  //     Get.snackbar('Invoice', 'Please Enter client name');
  //   } else if (selectedClientId == null) {
  //     Get.snackbar('Invoice', 'Please Select Valid Client');
  //   } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
  //     Get.snackbar('Invoice', 'Please Select product or service');
  //   } /* else if (photoEditingController.text.isEmpty) {
  //     Get.snackbar('Invoice', 'Please Select image');
  //   } else if (signatureImportPath == null || signatureImportPath!.isEmpty) {
  //     Get.snackbar('Invoice', 'Please Select signature');
  //   } else if (addNoteEditingController.text.isEmpty) {
  //     Get.snackbar('Invoice', 'Please Enter Note');
  //   } */
  //   else {
  //     // await pl.show();
  //     List<AddInvoiceProduct> product = [];
  //     List<AddInvoiceService> service = [];
  //     List<ReceivedPayment> receivedPayment = [];
  //
  //     for (var element in allReceivedPaymentList) {
  //       receivedPayment.add(ReceivedPayment(
  //           additionalNote: element['ReceivedPaymentNote'],
  //           amount: num.parse(element['receivedAmount']),
  //           date: element['receivedPaymentDateTime'],
  //           paymentMethod:
  //               element['receivedPaymentMethod'].toString().toLowerCase(),
  //           transactionId: element['ReceivedPaymentTranId']));
  //     }
  //
  //     for (var element in selectedBankInfo) {
  //       selectedPaymentMethodIds.add(element.id!);
  //     }
  //
  //     for (var element in selectedAnyOtherMethod) {
  //       selectedPaymentMethodIds.add(element.id!);
  //     }
  //
  //     for (var element in selectedPaypalAc) {
  //       selectedPaymentMethodIds.add(element.id!);
  //     }
  //
  //     for (var element in selectedchecqe) {
  //       selectedPaymentMethodIds.add(element.id!);
  //     }
  //
  //     for (var i = 0; i < selectedServices.length; i++) {
  //       service.add(AddInvoiceService(
  //           service: selectedServices[i].id!,
  //           price: selectedServices[i].priceWithTax == 0
  //               ? selectedServices[i].priceWithoutTax.toString()
  //               : selectedServices[i].priceWithTax.toString(),
  //           quantity: selectedServices[i].selectedQuantity.toString()));
  //     }
  //     for (var i = 0; i < selectedProducts.length; i++) {
  //       product.add(AddInvoiceProduct(
  //           product: selectedProducts[i].id!,
  //           price: selectedProducts[i].priceWithTax == 0
  //               ? selectedProducts[i].priceWithoutTax.toString()
  //               : selectedProducts[i].priceWithTax.toString(),
  //           quantity: selectedProducts[i].selectedQuantity.toString()));
  //     }
  //
  //     BusinessClient? client;
  //
  //     for (BusinessClient element in appController.businessClients) {
  //       if (element.id == selectedClientId) {
  //         client = element;
  //       }
  //     }
  //
  //     await appController.generate(
  //       arguments: TemplateArgument(isPreview: false, isInvoice: true),
  //       pdfModel: PdfModel(
  //         billType: 'Invoice',
  //         billfrom: appController.selectedBusiness ?? BusinessInfo(),
  //         billTo: client ?? BusinessClient(),
  //         items: selectedProducts,
  //         date: invoiceDate!,
  //         dueDate: dueDate!,
  //         number: invoiceNumber ?? 'Mint Invoice',
  //         taxType: 'On Total',
  //         discountType: 'On Total',
  //         discountSubType:
  //             discountController.text.isEmpty ? 'Flat' : 'percentage',
  //         // customerSignature: customerSignature,
  //         // mySignature: mySignature,
  //         // signatureImage: signatureImage,
  //         // inclusive: inclusive,
  //         subTotalAmount: totalProductSubTotal + totalServiceSubTotal,
  //         totalAmount: totalAmount,
  //         discountAmount: discountController.text.isEmpty
  //             ? double.parse(flatAmountController.text.isEmpty
  //                 ? '0'
  //                 : flatAmountController.text)
  //             : double.parse(discountController.text.isEmpty
  //                 ? '0'
  //                 : discountController.text),
  //         totalTax: double.parse(totalTax.toString()),
  //         // shippingAmount: shippingAmount,
  //         amountDue: discountAndChargeValue['totalBalanceAmount'],
  //         taxRate: double.parse(totalTax.toString()),
  //         paidAmount: totalBalanceDue,
  //         totalChargeAmount: discountAndChargeValue["charges"] ?? 0,
  //         note: addNoteEditingController.text,
  //       ),
  //     );
  //   }
  // }

  onPressedGenerateInvoice2(BuildContext context, ProgressLoader pl) async {
    // if (invoiceNumber == '') {
    //   Get.snackbar('Invoice', 'Please Enter Invoice Name');
    // } else

    if (invoiceDateController.text.isEmpty || invoiceDate == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Enter invoice date',
          bgColor: AppColors.red);
    } else if (dueDateController.text.isEmpty || dueDate == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Enter due date',
          bgColor: AppColors.red);
    } else if (appController.selectedBusiness?.id == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Select business',
          bgColor: AppColors.red);
    } else if (clientNameController.text.isEmpty) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Enter client name',
          bgColor: AppColors.red);
      // Get.snackbar('Invoice', 'Please Enter client name');
    } else if (selectedClientId == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Select Valid Client',
          bgColor: AppColors.red);
    } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Select product or service',
          bgColor: AppColors.red);
    } else if (photoEditingController.text.isEmpty) {
      Get.snackbar('Invoice', 'Please Select image');
    } else if (signatureImportPath == null || signatureImportPath!.isEmpty) {
      Get.snackbar('Invoice', 'Please Select signature');
    } else if (addNoteEditingController.text.isEmpty) {
      Get.snackbar('Invoice', 'Please Enter Note');
    }
    // else {
    onSavedDiscountAndChargesData();
    appController.closeKeyboard();
    await pl.show();
    List<AddInvoiceProduct> product = [];
    List<AddInvoiceService> service = [];
    List<ReceivedPayment> receivedPayment = [];
    selectedPaymentMethodIds.clear();

    for (var element in allReceivedPaymentList) {
      receivedPayment.add(ReceivedPayment(
          additionalNote: element['ReceivedPaymentNote'],
          amount: num.parse(element['receivedAmount']),
          date: element['receivedPaymentDateTime'],
          paymentMethod:
              element['receivedPaymentMethod'].toString().toLowerCase(),
          transactionId: element['ReceivedPaymentTranId']));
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

    for (var i = 0; i < selectedServices.length; i++) {
      service.add(AddInvoiceService(
          service: selectedServices[i].id!,
          price: selectedServices[i].sellingPrice?.toStringAsFixed(2) ?? '0',
          // price: selectedServices[i].priceWithTax == 0
          //     ? selectedServices[i].priceWithoutTax.toString()
          //     : selectedServices[i].priceWithTax.toString(),
          quantity: selectedServices[i].selectedQuantity.toString()));
    }
    for (var i = 0; i < selectedProducts.length; i++) {
      product.add(AddInvoiceProduct(
          product: selectedProducts[i].id!,
          price: selectedProducts[i].sellingPrice?.toStringAsFixed(2) ?? '0',

          // price: selectedProducts[i].priceWithTax == 0
          //     ? selectedProducts[i].priceWithoutTax.toString()
          //     : selectedProducts[i].priceWithTax.toString(),
          quantity: selectedProducts[i].selectedQuantity.toString()));
    }
    DateTime apiStartTime = DateTime.now();

    // log('API call start at: $apiStartTime');

    try {
      if (StorageService.getBusinessId() == '') return;

      final res = await InvoiceRepository.createInvoice(
        businessDetail: appController.selectedBusiness?.id.toString(),
        client: selectedClientId?.toString(),
        discountAndChargeValue: discountAndChargeValue.isEmpty
            ? null
            : jsonEncode(processMap(discountAndChargeValue)),
        dueAmount: discountAndChargeValue.isEmpty
            ? null
            : discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2),
        dueDate: dueDate != null ? '$dueDate' : null,
        invoicePrefix: (invoiceNumber != null && invoiceNumberPrefix.isNotEmpty)
            ? invoiceNumberPrefix
            : null,
        invoiceNumber: invoiceNumber != null ? '$invoiceNumber' : null,
        issueDate: invoiceDate?.toString(),
        note: addNoteEditingController.text.isEmpty
            ? null
            : addNoteEditingController.text,
        partialPayments:
            receivedPayment.isEmpty ? null : jsonEncode(receivedPayment),
        paymentDetail: selectedPaymentMethodIds.isEmpty
            ? null
            : jsonEncode(selectedPaymentMethodIds),
        productItems: product.isEmpty ? null : jsonEncode(product),
        serviceItems: service.isEmpty ? null : jsonEncode(service),
        subtotal:
            (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
        total: discountAndChargeValue.isEmpty
            ? null
            : discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
        productSubTotal: totalProductSubTotal == 0.0
            ? null
            : totalProductSubTotal.toStringAsFixed(2),
        serviceSubTotal: totalServiceSubTotal == 0.0
            ? null
            : totalServiceSubTotal.toStringAsFixed(2),
        isSelectedCashPaymentMethod: isSelectedPaymentMethodCash,
        invoiceStatus: isPaidInvoice == true ? 'Paid' : 'Unpaid',
        signatureImage: selectedSignature.isNotEmpty ? selectedSignature : null,
        attachmentImage: photoEditingController.text.isEmpty
            ? null
            : photoEditingController.text,
      );
      log(jsonEncode(res?.data));
      create.CreateInvoiceDataModel createInvoiceDataModel =
          create.createInvoiceModelFromJson(jsonEncode(res?.data));

      // final invoice = await InvoiceRepository.getInvoicesById(
      //     invoiceId: res?.data['data']['_id']);
      // log('Single Invoice :- ${jsonEncode(invoice)}');
      await appController.getAllBusinessInvoices();

      await pl.hide();
      appController.update();
      homePageController.update();
      showSnackBar(
          title: 'Invoice',
          message: res?.data['message'] ?? 'Invoice create successfully!');

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => CommonPreviewUpdateDeleteView(
            pageType: 'Invoice',
            // dueDate:  createInvoiceDataModel.data?.dueDate ?? DateTime.now(),
            dueDate: createInvoiceDataModel.data?.dueDate != null
                ? createInvoiceDataModel.data!.dueDate
                : DateTime.now(),
            typeNumber: createInvoiceDataModel.data?.invoiceNumber ?? '',
            status: createInvoiceDataModel.data?.invoiceStatus ?? 'Unpaid',
            clientName: createInvoiceDataModel.data?.client?.name ?? '',
            totalAmount: createInvoiceDataModel.data?.total.toString(),
            typesData: createInvoiceDataModel.data,
            fromCreate: true,
            templateUrl: createInvoiceDataModel.templateUrl,
          ),
        ),
      );
      DateTime endTime = DateTime.now();
      // log('API call end at: $endTime');
    } on DioException catch (e) {
      await pl.hide();
      if (e.response?.statusCode == 403) {
        showGuestAlertDailoge();
      } else {
        showSnackBar(
          title: 'Invoice',
          message: e.response?.data['message'] ?? 'something went wrong',
          bgColor: AppColors.red,
        );
      }
    } catch (e) {
      await pl.hide();
      log('$e');
    }
    // }
  }

  List<AllPaymentMethods> allMethodsList = [];

  ///New Green Template
  Future<void> onPressedGenerateInvoice(
      BuildContext context, ProgressLoader pl) async {
    allMethodsList.clear();
    if (selectedClientId == null) {
      showSnackBar(
          title: 'Invoice', message: 'Select a client', bgColor: AppColors.red);
    } else {
      await pl.show();

      onSavedDiscountAndChargesData();
      List<ProductItem> product = [];
      List<ServiceItem> service = [];
      List<PartialPayment> receivedPayment = [];

      for (var element in allReceivedPaymentList) {
        receivedPayment.add(PartialPayment(
            additionalNote: element['ReceivedPaymentNote'],
            amount: num.parse(element['receivedAmount']),
            date: element['receivedPaymentDateTime'],
            paymentMethod:
                element['receivedPaymentMethod'].toString().toLowerCase(),
            transactionId: element['ReceivedPaymentTranId']));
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

      for (var i = 0; i < selectedServices.length; i++) {
        service.add(ServiceItem(
            service: selectedServices[i].id!,
            price: selectedServices[i].basePrice?.toStringAsFixed(2) ?? '0',
            quantity: selectedServices[i].selectedQuantity.toString()));
      }
      for (var i = 0; i < selectedProducts.length; i++) {
        product.add(ProductItem(
            product: selectedProducts[i].id!,
            price: selectedProducts[i].sellingPrice?.toStringAsFixed(2) ?? '0',
            basePrice: selectedProducts[i].basePrice?.toStringAsFixed(2) ?? '0',
            quantity: selectedProducts[i].selectedQuantity.toString()));
      }

      BusinessClient? client;

      for (BusinessClient element in appController.businessClients) {
        if (element.id == selectedClientId) {
          client = element;
        }
      }

      for (var element in selectedBankInfo) {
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

      for (var element in selectedAnyOtherMethod) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          address: element.address,
          mode: element.mode,
          isSelected: element.isSelected,
        ));
      }

      for (var element in selectedPaypalAc) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          paypalId: element.paypalId,
          accountHolderName: element.accountHolderName,
        ));
      }

      for (var element in selectedchecqe) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          accountHolderName: element.accountHolderName,
          chequeId: element.chequeId,
          accountNumber: element.accountHolderName,
        ));
      }

      PdfModel pdfModel = PdfModel(
        templateId: receivedTemplateIdTemp ??
            int.parse(StorageService.getSelectedTemplateId().toString()),
        isQtyColumn: isCustomizeQty.value,
        alloverTaxList: selectedInvLvlTax,
        billType: 'Invoice',
        billfrom: appController.selectedBusiness ?? BusinessInfo(),
        billTo: client ?? BusinessClient(),
        items: selectedProducts,
        services: selectedServices,
        date: invoiceDate ?? DateTime.now(),
        dueDate: dueDate ?? DateTime.now().add(7.days),
        number:
            "$invoiceNumberPrefix ${invoiceNumber ?? "_MINT_${appController.businessInvoiceList.length + 1}"}",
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
        note: addNoteEditingController.text,

        paymentOptions: [],

        allPaymentMethods: allMethodsList,

        signatureImage: (signatureImportPath?.isNotEmpty ?? false)
            ? signatureImportPath.toString()
            : null,
        attachmentImage: (photoEditingController.text.isNotEmpty)
            ? photoEditingController.text.toString()
            : null,
      );
      DateTime startTime = DateTime.now();
      log('API Call Start Time: $startTime');
      File? file = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: true),
        pdfModel: pdfModel,
      );
      try {
        final res = await InvoiceRepository.createInvoice(
          invoiceUrl: file?.path,
          businessDetail: appController.selectedBusiness?.id.toString(),
          client: selectedClientId?.toString(),
          discountAndChargeValue: discountAndChargeValue.isEmpty
              ? null
              : jsonEncode(processMap(discountAndChargeValue)),
          dueAmount: discountAndChargeValue.isEmpty
              ? null
              : discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2),
          dueDate: dueDate != null ? '$dueDate' : null,
          invoiceNumber: invoiceNumber != null
              ? '$invoiceNumberPrefix $invoiceNumber'
              : null,
          issueDate: invoiceDate?.toString(),
          note: addNoteEditingController.text.isEmpty
              ? null
              : addNoteEditingController.text,
          partialPayments:
              receivedPayment.isEmpty ? null : jsonEncode(receivedPayment),
          paymentDetail: selectedPaymentMethodIds.isEmpty
              ? null
              : jsonEncode(selectedPaymentMethodIds),
          productItems: product.isEmpty ? null : jsonEncode(product),
          serviceItems: service.isEmpty ? null : jsonEncode(service),
          subtotal:
              (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
          total: discountAndChargeValue.isEmpty
              ? null
              : discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
          productSubTotal: totalProductSubTotal == 0.0
              ? null
              : totalProductSubTotal.toStringAsFixed(2),
          serviceSubTotal: totalServiceSubTotal == 0.0
              ? null
              : totalServiceSubTotal.toStringAsFixed(2),
          isSelectedCashPaymentMethod: isSelectedPaymentMethodCash,
          invoiceStatus: isPaidInvoice == true ? 'Paid' : 'Unpaid',
          signatureImage:
              selectedSignature.isNotEmpty ? selectedSignature : null,
          attachmentImage: photoEditingController.text.isEmpty
              ? null
              : photoEditingController.text,
        );
        // final invoice = await InvoiceRepository.getInvoicesById(
        //     invoiceId: res.data['data']['_id']);
        StorageService.setCreateNewInvoiceTutShow(false);
        StorageService.saveUserGenerateFirstInvoice(true);
        await pl.hide();
        appController.update();
        homePageController.update();
        // showSnackBar(
        //     title: 'Invoice',
        //     message: res?.data['message'] ?? 'Invoice create successfully!');
        create.CreateInvoiceDataModel createInvoiceDataModel =
            create.createInvoiceModelFromJson(jsonEncode(res?.data));

        DateTime endTime = DateTime.now();
        log('API Call End Time: $endTime');
        await adService.showInterAds(() async {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => CommonPreviewUpdateDeleteView(
                invoiceUrl: createInvoiceDataModel.data?.invoiceUrl,
                pageType: 'Invoice',
                // dueDate:  createInvoiceDataModel.data?.dueDate ?? DateTime.now(),
                dueDate: createInvoiceDataModel.data?.dueDate != null
                    ? createInvoiceDataModel.data!.dueDate!
                    : DateTime.now(),
                typeNumber: createInvoiceDataModel.data?.invoiceNumber ?? '',
                status: createInvoiceDataModel.data?.invoiceStatus ?? 'Unpaid',
                clientName: createInvoiceDataModel.data?.client?.name ?? '',
                totalAmount: createInvoiceDataModel.data?.total.toString(),
                typesData: createInvoiceDataModel.data,
                fromCreate: true,
                docFile: file,
                templateUrl: createInvoiceDataModel.templateUrl ?? '',
              ),
            ),
          );
        }, AdsLabel.invoiceIntrestitial);
        appController.getAllBusinessInvoices();
      } on DioException catch (e) {
        await pl.hide();
        showSnackBar(
          title: 'Invoice',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      } catch (e) {
        await pl.hide();
        log('$e');
      }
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

  setAllInvoiceData(ProgressLoader pl) async {
    if (argData != null) {
      log('argData.partialPayments :- ${jsonEncode(argData.partialPayments)}');
      try {
        await pl.show();
        List<String> selectedPaymentInfoss = [];
        if (argData.paymentDetail != null) {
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
        }
        receviedPaymentList.clear();
        for (var element in argData.partialPayments) {
          receviedPaymentList.add(RecivedPaymentViewModel(
              amount: TextEditingController(text: element.amount.toString()),
              selectedPaymentMethod: element.paymentMethod,
              selectedPaymentDate:
                  DateFormat('dd/MM/yyyy').format(element.date),
              transactionId: TextEditingController(text: element.transactionId),
              notes: TextEditingController(text: element.additionalNote),
              receivedPaymentDate: element.date));
          allReceivedPaymentList.add({
            'receivedPaymentDate':
                DateFormat('dd/MM/yyyy').format(element.date),
            'receivedAmount': element.amount,
            'receivedPaymentMethod': element.paymentMethod,
            'ReceivedPaymentTranId': element.transactionId,
            'ReceivedPaymentNote': element.additionalNote,
            'receivedPaymentDateTime': element.date,
          });
        }
        log('allReceivedPaymentList :- $allReceivedPaymentList');
        log('receviedPaymentList :- $receviedPaymentList');

        if (argData.partialPayments.isEmpty) {
          totalBalanceDue = 0.0;
        } else {
          for (var element in argData.partialPayments) {
            totalBalanceDue += double.parse(element.amount.toString());
          }
        }
        update();

        for (var element in argData.serviceItems) {
          selectedServices.add(ServiceData(
            id: element.serviceId,
            title: element.service,
            selectedQuantity: int.parse(element.quantity),
            sellingPrice: double.parse(element.price?.toString() ?? '0'),
          ));
        }

        for (var element in argData.productItems) {
          selectedProducts.add(Product(
            id: element.productId,
            title: element.product,
            selectedQuantity: int.parse(element.quantity),
            sellingPrice: double.parse(element.price?.toString() ?? '0'),
          ));
        }
        if (selectedProducts.isNotEmpty) {
          await setProduct();
        }
        if (selectedServices.isNotEmpty) {
          await setServices();
        }

        invoiceStatus = argData.invoiceStatus;
        isSavedSignature = true;
        isclientSelected = true;
        clientNameController.text = argData!.client?.name ?? '';
        invoiceDate = argData.issueDate ?? DateTime.now();
        invoiceDateController.text =
            DateFormat('yMMMMd').format(argData.issueDate ?? DateTime.now());
        invoiceNumberController.text = argData.invoiceNumber ?? '';
        invoiceNumber = argData.invoiceNumber ?? '';
        invoiceNumberPrefix = argData.prefix ?? '';
        prefixController.text = argData.prefix ?? '';
        selectedClientId = argData!.client?.id! ?? '';
        discountAndChargeValue = argData.discountAndChargeValue ?? {};
        dueDate = argData.dueDate /*?? DateTime.now().add(7.days)*/;
        if (dueDate != null) {
          dueDateController.text = DateFormat('yMMMMd').format(argData.dueDate);
        } else {
          dueDateController.clear();
        }

        photoEditingController.text = argData.attachmentImage ?? '';
        selectedBankInfo =
            removeDuplicateBankInfo(argData.paymentDetail?.bankTransfer ?? []);
        selectedchecqe =
            removeDuplicateCheques(argData.paymentDetail?.cheque ?? []);
        selectedAnyOtherMethod = removeDuplicateOtherPayments(
            argData.paymentDetail?.otherPayments ?? []);
        selectedPaymentInfo = selectedPaymentInfoss;
        selectedPaypalAc =
            removeDuplicatePaypals(argData.paymentDetail?.paypal ?? []);
        totalServiceSubTotal = double.parse(argData.serviceSubTotal ?? '0');
        signatureImportPath = argData.signatureImage?.signatureImage;
        selectedSignature = (argData.signatureImage != null &&
                argData.signatureImage.id != null)
            ? argData.signatureImage.id
            : '';

        isSelectedPaymentMethodCash =
            argData.isSelectedCashPaymentMethod ?? false;
        totalProductSubTotal = double.parse(argData.productSubTotal ?? '0');
        totalCharges = argData!.discountAndChargeValue?['charges'] != null
            ? double.parse(argData.discountAndChargeValue['charges'].toString())
            : 0.0;
        totalDiscount = argData.discountAndChargeValue?['discount'] != null
            ? double.parse(
                argData.discountAndChargeValue['discount'].toString())
            : 0.0;
        totalTax = argData.discountAndChargeValue?['tax'] != null
            ? '${argData.discountAndChargeValue?['tax']}'
            : '0.0';
        grandTotal = argData.discountAndChargeValue?['grandTotalAmount'] != null
            ? double.parse(
                argData.discountAndChargeValue['grandTotalAmount'].toString())
            : 0.0;
        isPaidInvoice = argData.invoiceStatus == 'Paid' ? true : false;
        addNoteEditingController.text = argData.note ?? '';
        discountAndChargeValue['totalAmount'] =
            (totalProductSubTotal + totalServiceSubTotal);
        update();
        if (dueDate != null && invoiceDate != null) {
          dueDateValue =
              '${(calculateDueInDays(invoiceDate, dueDate) ?? 0)} days';
        }
        isOpenMore = true;
        setAllDiscountValue();
        calculationProductSubTotal(calcFrom: 'Product');
        calculationServiceSubTotal(calcFrom: 'Service');
        if (chargesControllerList.isEmpty) {
          isAddCharges = false;
        }
        if (discountController.text.isEmpty &&
            flatAmountController.text.isEmpty) {
          isAddDiscount = false;
        }
        await pl.hide();
        update();
      } catch (e) {
        log('Set Invoice Data Error :- $e');
        await pl.hide();
        return Exception(e);
      }
    }
  }

  int? calculateDueInDays(DateTime? issueDate, DateTime? dueDate) {
    if (issueDate == null || dueDate == null) {
      return null;
    }

    return dueDate.difference(issueDate).inDays;
  }

  setDataFromEstimate(ProgressLoader pl) async {
    await pl.show();
    List<String> selectedPaymentInfoss = [];
    if (argData.paymentDetail?.bankTransfer?.isNotEmpty) {
      selectedPaymentInfoss.add('Bank Transfer');
    }
    if (argData.paymentDetail?.paypal?.isNotEmpty) {
      selectedPaymentInfoss.add('Paypal');
    }
    if (argData.paymentDetail?.cheque?.isNotEmpty) {
      selectedPaymentInfoss.add('Cheque');
    }
    if (argData.paymentDetail?.otherPayments?.isNotEmpty) {
      selectedPaymentInfoss.add('Other Method');
    }
    if (argData.isSelectedCashPaymentMethod == true) {
      selectedPaymentInfoss.add('Cash');
    }

    int totalReceivedPayment = 0;

    for (var element in argData.serviceItems!) {
      selectedServices.add(
        ServiceData(
          id: element.serviceId,
          title: element.service,
          selectedQuantity: int.parse(element.quantity!),
          sellingPrice: double.parse(element.price ?? '0'),
        ),
      );
    }

    for (var element in argData.productItems!) {
      selectedProducts.add(Product(
        id: element.productId,
        title: element.product,
        selectedQuantity: int.parse(element.quantity!),
        sellingPrice: double.parse(element.price?.toString() ?? '0'),
      ));
    }
    await setProduct();
    await setServices();
    invoiceStatus = argData.estimateStatus == 'Checked' ? 'Unpaid' : 'Paid';
    isSavedSignature = true;
    isclientSelected = true;
    clientNameController.text = argData.client?.name ?? '';
    invoiceDate = argData.issueDate ?? DateTime.now();
    invoiceNumberController.text = argData.estimateNumber ?? '';
    invoiceNumber = argData.estimateNumber ?? '';
    selectedClientId = argData.client?.id ?? '';
    discountAndChargeValue = argData.discountAndChargeValue ?? {};
    dueDate = argData.dueDate ?? DateTime.now();
    // photoEditingController.text = argData.attachmentImage!;
    selectedBankInfo = argData.paymentDetail?.bankTransfer! ?? [];
    selectedchecqe = argData.paymentDetail?.cheque! ?? [];
    selectedAnyOtherMethod = argData.paymentDetail?.otherPayments! ?? [];
    selectedPaymentInfo = selectedPaymentInfoss;
    selectedPaypalAc = argData.paymentDetail?.paypal! ?? [];
    totalServiceSubTotal = double.parse(argData.serviceSubTotal!);
    // signatureImportPath = argData.signatureImage;
    isSelectedPaymentMethodCash = argData.isSelectedCashPaymentMethod ?? false;
    totalProductSubTotal = double.parse(argData.productSubTotal!);
    totalBalanceDue = double.parse(totalReceivedPayment.toString());
    totalCharges = argData.discountAndChargeValue?['charges'] != null
        ? double.parse(argData.discountAndChargeValue!['charges'].toString())
        : 0.0;
    totalDiscount = argData.discountAndChargeValue?['discount'] != null
        ? double.parse(argData.discountAndChargeValue!['discount'].toString())
        : 0.0;
    totalTax = argData.discountAndChargeValue?['tax'] != null
        ? '${argData.discountAndChargeValue?['tax']}'
        : '0.0';
    grandTotal = argData.discountAndChargeValue?['grandTotalAmount'] != null
        ? double.parse(
            argData.discountAndChargeValue!['grandTotalAmount'].toString())
        : 0.0;
    invoiceDateController.text =
        DateFormat('yMMMMd').format(argData.issueDate ?? DateTime.now());
    isPaidInvoice = argData.estimateStatus == 'Checked' ? true : false;
    addNoteEditingController.text = argData.note ?? '';
    discountAndChargeValue['totalAmount'] =
        (totalProductSubTotal + totalServiceSubTotal);
    isOpenMore = true;
    setAllDiscountValue();
    calculationProductSubTotal(calcFrom: 'Product');
    calculationServiceSubTotal(calcFrom: 'Service');
    await pl.hide();
    update();
  }

  updateInvoiceData(BuildContext context, ProgressLoader pl) async {
    if (invoiceNumber == '') {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Enter Invoice Name',
          bgColor: AppColors.red);
    } else if (invoiceDateController.text.isEmpty || invoiceDate == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Enter invoice data',
          bgColor: AppColors.red);
    } else if (dueDateController.text.isEmpty || dueDate == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Enter due date',
          bgColor: AppColors.red);
    } else if (appController.selectedBusiness?.id == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Select business',
          bgColor: AppColors.red);
    } else if (clientNameController.text.isEmpty) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Enter client name',
          bgColor: AppColors.red);
    } else if (selectedClientId == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Select Valid Client',
          bgColor: AppColors.red);
    } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please Select product or service',
          bgColor: AppColors.red);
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
      await pl.show();
      List<AddInvoiceProduct> product = [];
      List<AddInvoiceService> service = [];
      List<ReceivedPayment> receivedPayment = [];
      allMethodsList.clear();

      for (var element in allReceivedPaymentList) {
        receivedPayment.add(ReceivedPayment(
            additionalNote: element['ReceivedPaymentNote'],
            amount: num.parse(element['receivedAmount'].toString()),
            date: element['receivedPaymentDateTime'],
            paymentMethod:
                element['receivedPaymentMethod'].toString().toLowerCase(),
            transactionId: element['ReceivedPaymentTranId']));
      }

      for (var element in selectedBankInfo) {
        selectedPaymentMethodIds.add(element.id ?? '');
      }

      for (var element in selectedAnyOtherMethod) {
        selectedPaymentMethodIds.add(element.id ?? '');
      }

      for (var element in selectedPaypalAc) {
        selectedPaymentMethodIds.add(element.id ?? '');
      }

      for (var element in selectedchecqe) {
        selectedPaymentMethodIds.add(element.id ?? '');
      }

      for (var i = 0; i < selectedServices.length; i++) {
        service.add(AddInvoiceService(
            service: selectedServices[i].id ?? '',
            price: selectedServices[i].basePrice?.toStringAsFixed(2) ?? '0',
            // priceWithDiscount: selectedServices[i].priceWithDiscount!,
            // price: (selectedServices[i].priceWithTax == 0)
            //     ? selectedServices[i].priceWithoutTax.toString()
            //     : selectedServices[i].priceWithTax.toString(),
            quantity: selectedServices[i].selectedQuantity.toString()));
      }
      for (var i = 0; i < selectedProducts.length; i++) {
        product.add(AddInvoiceProduct(
            basePrice: selectedProducts[i].basePrice?.toStringAsFixed(2) ?? '0',
            product: selectedProducts[i].id!,
            // priceWithDiscount: selectedProducts[i].priceWithDiscount,
            price: selectedProducts[i].sellingPrice?.toStringAsFixed(2) ?? '0',
            // price: selectedProducts[i].priceWithTax == 0
            //     ? selectedProducts[i].priceWithoutTax.toString()
            //     : selectedProducts[i].priceWithTax.toString(),
            quantity: selectedProducts[i].selectedQuantity.toString()));
      }

      BusinessClient? client;

      for (BusinessClient element in appController.businessClients) {
        if (element.id == selectedClientId) {
          client = element;
        }
      }
      for (var element in selectedBankInfo) {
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

      for (var element in selectedAnyOtherMethod) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          address: element.address,
          mode: element.mode,
          isSelected: element.isSelected,
        ));
      }

      for (var element in selectedPaypalAc) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          paypalId: element.paypalId,
          accountHolderName: element.accountHolderName,
        ));
      }

      for (var element in selectedchecqe) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          accountHolderName: element.accountHolderName,
          chequeId: element.chequeId,
          accountNumber: element.accountHolderName,
        ));
      }
      PdfModel pdfModel = PdfModel(
        templateId: receivedTemplateIdTemp ??
            int.parse(StorageService.getSelectedTemplateId().toString()),
        isQtyColumn: isCustomizeQty.value,
        alloverTaxList: selectedInvLvlTax,
        billType: 'Invoice',
        billfrom: appController.selectedBusiness ?? BusinessInfo(),
        billTo: client ?? BusinessClient(),
        items: selectedProducts,
        services: selectedServices,
        date: invoiceDate ?? DateTime.now(),
        dueDate: dueDate ?? DateTime.now().add(7.days),
        number: '$invoiceNumberPrefix ${invoiceNumber ?? "Mint Invoice"}',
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
        note: addNoteEditingController.text,

        paymentOptions: [],

        allPaymentMethods: allMethodsList,

        signatureImage: (signatureImportPath?.isNotEmpty ?? false)
            ? signatureImportPath.toString()
            : null,
        attachmentImage: (photoEditingController.text.isNotEmpty)
            ? photoEditingController.text.toString()
            : null,
      );

      File? file = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: true),
        pdfModel: pdfModel,
      );

      try {
        if (invoiceStatus != 'Draft') {
          if (StorageService.getBusinessId() == '') return;
          final res = await InvoiceRepository.updateInvoice(
              invoiceID: argData.id,
              businessDetail: appController.selectedBusiness?.id.toString(),
              client: selectedClientId?.toString(),
              discountAndChargeValue: discountAndChargeValue.isEmpty
                  ? null
                  : jsonEncode(processMap(discountAndChargeValue)),
              dueAmount: discountAndChargeValue.isEmpty
                  ? null
                  : discountAndChargeValue['totalBalanceAmount']
                      .toStringAsFixed(2),
              dueDate: dueDate?.toString(),
              invoiceNumber: invoiceNumber,
              issueDate: invoiceDate?.toString(),
              note: addNoteEditingController.text.isEmpty
                  ? null
                  : addNoteEditingController.text,
              partialPayments:
                  receivedPayment.isEmpty ? null : jsonEncode(receivedPayment),
              paymentDetail: selectedPaymentMethodIds.isEmpty
                  ? null
                  : jsonEncode(selectedPaymentMethodIds),
              productItems: jsonEncode(product),
              serviceItems: jsonEncode(service),
              subtotal:
                  /*(totalProductSubTotal == 0.0 || totalServiceSubTotal == 0.0)
                    ? null
                    :*/
                  (totalProductSubTotal + totalServiceSubTotal)
                      .toStringAsFixed(2),
              total: grandTotal?.toStringAsFixed(2) ?? 0.toString(),
              productSubTotal: totalProductSubTotal == 0.0
                  ? null
                  : totalProductSubTotal.toStringAsFixed(2),
              serviceSubTotal: totalServiceSubTotal == 0.0
                  ? null
                  : totalServiceSubTotal.toStringAsFixed(2),
              isSelectedCashPaymentMethod: isSelectedPaymentMethodCash,
              invoiceStatus: isPaidInvoice == true ? 'Paid' : 'Unpaid',
              signatureImage: selectedSignature,
              attachmentImage: photoEditingController.text.isEmpty
                  ? null
                  : photoEditingController.text,
              invoiceUrl: file?.path);
          log(res?.toString() ?? '');
          await appController.getAllBusinessInvoices();
          final invoice =
              await InvoiceRepository.getInvoicesById(invoiceId: argData.id);
          await pl.hide();
          appController.update();
          homePageController.update();
          Get.back();
          // showSnackBar(
          //     title: 'Invoice',
          //     message: res?.data['message'] ?? 'Invoice update successfully!');
          Navigator.popUntil(context, (route) => route.isCurrent);
          await adService.showInterAds(() async {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => CommonPreviewUpdateDeleteView(
                  templateUrl: invoice?.data?.templateUrl ?? '',
                  invoiceUrl: invoice?.data?.invoiceUrl,
                  pageType: 'Invoice',
                  dueDate: invoice?.data?.dueDate ?? DateTime.now(),
                  typeNumber: invoice?.data?.invoiceNumber ?? '',
                  status: invoice?.data?.invoiceStatus ?? 'Unpaid',
                  clientName: invoice?.data?.client?.name ?? '',
                  totalAmount: invoice?.data?.total.toString(),
                  typesData: invoice?.data,
                  fromCreate: false,
                  docFile: file,
                ),
              ),
            );
          }, AdsLabel.invoiceIntrestitial);
        } else {
          Map<String, dynamic> draftData = {
            'business': appController.selectedBusiness?.id.toString(),
            if (selectedClientId != null) 'client': selectedClientId.toString(),
            if (discountAndChargeValue.isNotEmpty)
              'discountAndChargeValue':
                  jsonEncode(processMap(discountAndChargeValue)),
            if (discountAndChargeValue.isNotEmpty)
              if (discountAndChargeValue['totalBalanceAmount'] != null)
                'dueAmount': discountAndChargeValue['totalBalanceAmount']
                    .toStringAsFixed(2),
            if (dueDate != null) 'dueDate': dueDate.toString(),
            if (invoiceNumber != '') 'invoiceNumber': invoiceNumber,
            if (invoiceDate != null) 'issueDate': invoiceDate.toString(),
            if (addNoteEditingController.text.isNotEmpty)
              'note': addNoteEditingController.text,
            'partialPayments': jsonEncode(receivedPayment),
            if (selectedPaymentMethodIds.isNotEmpty)
              'paymentDetail': jsonEncode(selectedPaymentMethodIds),
            'productItems': jsonEncode(product),
            'serviceItems': jsonEncode(service),
            // if (totalProductSubTotal != 0.0 && totalServiceSubTotal != 0.0)
            'subtotal': (totalProductSubTotal + totalServiceSubTotal)
                .toStringAsFixed(2),
            if (discountAndChargeValue.isNotEmpty)
              if (discountAndChargeValue['grandTotalAmount'] != null)
                'total': discountAndChargeValue['grandTotalAmount']
                    .toStringAsFixed(2),
            'productSubTotal': totalProductSubTotal.toStringAsFixed(2),
            'serviceSubTotal': totalServiceSubTotal.toStringAsFixed(2),
            'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
            // if (signatureImportPath != null && signatureImportPath!.isNotEmpty)
            //   if (signatureImportPath!.startsWith('http') == false)
            'signatureImage': selectedSignature,
            // await MultipartFile.fromFile(signatureImportPath!),
            if (photoEditingController.text.isNotEmpty)
              if (photoEditingController.text.startsWith('http') == false)
                'attachmentImage':
                    await MultipartFile.fromFile(photoEditingController.text),
            'invoiceStatus': isPaidInvoice == true ? 'Paid' : 'Unpaid',
          };

          await InvoiceRepository.updateDraftInvoice(
            invoiceId: argData.id,
            data: draftData,
          );
          await appController.getAllBusinessInvoices();
          appController.update();
          homePageController.update();
          await pl.hide();
          Get.back();
          Get.back();
          showSnackBar(
              title: 'Invoice', message: 'Invoice update successfully!');
        }
      } on DioException catch (e) {
        await pl.hide();
        showSnackBar(
          title: 'Invoice',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  previewInvoiceData(ProgressLoader pl) async {
    if (invoiceNumber != null &&
        clientNameController.text.isEmpty &&
        (selectedProducts.isEmpty && selectedServices.isEmpty) &&
        photoEditingController.text.isEmpty &&
        signatureImportPath == null &&
        selectedClientId == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please fill Any One feild to show preview',
          bgColor: AppColors.red);
      // Get.snackbar('Invoice', 'Please fill Any One feild to show preview');
    } else {
      await pl.show();
      selectedPaymentMethodIds.clear();
      List<AddInvoiceProduct> product = [];
      List<AddInvoiceService> service = [];
      List<ReceivedPayment> receivedPayment = [];

      for (var element in allReceivedPaymentList) {
        receivedPayment.add(ReceivedPayment(
            additionalNote: element['ReceivedPaymentNote'],
            amount: num.parse(element['receivedAmount'].toString()),
            date: element['receivedPaymentDateTime'],
            paymentMethod:
                element['receivedPaymentMethod'].toString().toLowerCase(),
            transactionId: element['ReceivedPaymentTranId']));
      }

      for (var element in selectedBankInfo) {
        selectedPaymentMethodIds.add(element.id ?? '');
      }

      for (var element in selectedAnyOtherMethod) {
        selectedPaymentMethodIds.add(element.id ?? '');
      }

      for (var element in selectedPaypalAc) {
        selectedPaymentMethodIds.add(element.id ?? '');
      }

      for (var element in selectedchecqe) {
        selectedPaymentMethodIds.add(element.id ?? '');
      }

      for (var i = 0; i < selectedServices.length; i++) {
        service.add(AddInvoiceService(
            service: selectedServices[i].id ?? '',
            price: selectedServices[i].sellingPrice?.toString() ?? '0',
            // priceWithDiscount: selectedServices[i].priceWithDiscount,
            // price: (selectedServices[i].priceWithTax == null)
            //     ? selectedServices[i].priceWithoutTax.toString()
            //     : selectedServices[i].priceWithTax.toString(),
            quantity: selectedServices[i].selectedQuantity.toString()));
      }
      for (var i = 0; i < selectedProducts.length; i++) {
        product.add(AddInvoiceProduct(
            product: selectedProducts[i].id ?? '',
            // priceWithDiscount: selectedProducts[i].priceWithDiscount,
            price: selectedProducts[i].sellingPrice?.toString() ?? '0',
            // price: selectedProducts[i].priceWithTax == null
            //     ? selectedProducts[i].priceWithoutTax.toString()
            //     : selectedProducts[i].priceWithTax.toString(),
            quantity: selectedProducts[i].selectedQuantity.toString()));
      }
      onSavedDiscountAndChargesData();
      try {
        Map<String, dynamic> draftData = {
          'business': appController.selectedBusiness?.id.toString(),
          if (selectedClientId != null) 'client': selectedClientId.toString(),
          if (discountAndChargeValue.isNotEmpty)
            'discountAndChargeValue':
                jsonEncode(processMap(discountAndChargeValue)),
          if (discountAndChargeValue.isNotEmpty)
            if (discountAndChargeValue['totalBalanceAmount'] != null)
              'dueAmount': discountAndChargeValue['totalBalanceAmount']
                  .toStringAsFixed(2),
          if (dueDate != null) 'dueDate': dueDate.toString(),
          // if (invoiceNumber != '')
          'invoiceNumber': '$invoiceNumberPrefix ${invoiceNumber ?? ''}',
          if (invoiceDate != null) 'issueDate': invoiceDate.toString(),
          if (addNoteEditingController.text.isNotEmpty)
            'note': addNoteEditingController.text,
          'partialPayments': jsonEncode(receivedPayment),
          if (selectedPaymentMethodIds.isNotEmpty)
            'paymentDetail': jsonEncode(selectedPaymentMethodIds),
          'productItems': jsonEncode(product),
          'serviceItems': jsonEncode(service),
          // if (totalProductSubTotal != 0.0 && totalServiceSubTotal != 0.0)
          'subtotal':
              (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
          if (discountAndChargeValue.isNotEmpty)
            if (discountAndChargeValue['grandTotalAmount'] != null)
              'total':
                  discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2),
          'productSubTotal': totalProductSubTotal.toStringAsFixed(2),
          'serviceSubTotal': totalServiceSubTotal.toStringAsFixed(2),
          'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
          // if (signatureImportPath != null && signatureImportPath!.isNotEmpty)
          //   if (signatureImportPath!.startsWith('http') == false)
          'signatureImage': selectedSignature,
          // await MultipartFile.fromFile(signatureImportPath!),
          if (photoEditingController.text.isNotEmpty)
            if (photoEditingController.text.startsWith('http') == false)
              'attachmentImage':
                  await MultipartFile.fromFile(photoEditingController.text),
          'invoiceStatus': isPaidInvoice == true ? 'Paid' : 'Unpaid',
        };
        final res = await CommonRepository.invoicePreview(
          data: draftData,
          apiEndPoint: ApiEndpoint.invoicePreview,
        );
        await pl.hide();
        if (res?.data['imageUrl1'] != null) {
          await adService.showInterAds(() async {
            await Get.toNamed(Routes.PREVIEW_PAGE,
                arguments: res?.data['imageUrl1']);
          }, AdsLabel.previewIntrestitial);
        } else {
          showSnackBar(
              title: 'Invoice',
              message: res?.data['message'] ?? 'Preview page not found',
              bgColor: AppColors.red);
          // Get.snackbar(
          //     'Invoice', res.data['message'] ?? 'Preview page not found');
        }
      } on DioException catch (e) {
        await pl.hide();
        showSnackBar(
            title: 'Invoice',
            message: e.response?.data['message'] ?? 'Something went wrong.',
            bgColor: AppColors.red);
        // Get.snackbar('Invoice', e.response?.data['message']);
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  previewInvoiceData2(ProgressLoader pl, BuildContext context) async {
    if (invoiceNumber != null &&
        clientNameController.text.isEmpty &&
        (selectedProducts.isEmpty && selectedServices.isEmpty) &&
        photoEditingController.text.isEmpty &&
        signatureImportPath == null &&
        selectedClientId == null) {
      showSnackBar(
          title: 'Invoice',
          message: 'Please fill Any One feild to show preview',
          bgColor: AppColors.red);
      // Get.snackbar('Invoice', 'Please fill Any One feild to show preview');
    } else {
      await pl.show();
      allMethodsList.clear();
      onSavedDiscountAndChargesData();
      List<ProductItem> product = [];
      List<ServiceItem> service = [];
      List<PartialPayment> receivedPayment = [];

      for (var element in allReceivedPaymentList) {
        receivedPayment.add(PartialPayment(
            additionalNote: element['ReceivedPaymentNote'],
            amount: num.parse(element['receivedAmount'].toString()),
            date: element['receivedPaymentDateTime'],
            paymentMethod:
                element['receivedPaymentMethod'].toString().toLowerCase(),
            transactionId: element['ReceivedPaymentTranId']));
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

      for (var i = 0; i < selectedServices.length; i++) {
        service.add(ServiceItem(
            service: selectedServices[i].id ?? '',
            price: selectedServices[i].basePrice?.toStringAsFixed(2) ?? '0',
            quantity: selectedServices[i].selectedQuantity.toString()));
      }
      for (var i = 0; i < selectedProducts.length; i++) {
        product.add(ProductItem(
            product: selectedProducts[i].id ?? '',
            price: selectedProducts[i].sellingPrice?.toStringAsFixed(2) ?? '0',
            basePrice: selectedProducts[i].basePrice?.toStringAsFixed(2) ?? '0',
            quantity: selectedProducts[i].selectedQuantity.toString()));
      }

      BusinessClient? client;

      for (BusinessClient element in appController.businessClients) {
        if (element.id == selectedClientId) {
          client = element;
        }
      }

      for (var element in selectedBankInfo) {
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

      for (var element in selectedAnyOtherMethod) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          address: element.address,
          mode: element.mode,
          isSelected: element.isSelected,
        ));
      }

      for (var element in selectedPaypalAc) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          paypalId: element.paypalId,
          accountHolderName: element.accountHolderName,
        ));
      }

      for (var element in selectedchecqe) {
        allMethodsList.add(AllPaymentMethods(
          id: element.id,
          isSelected: element.isSelected,
          accountHolderName: element.accountHolderName,
          chequeId: element.chequeId,
          accountNumber: element.accountHolderName,
        ));
      }

      PdfModel pdfModel = PdfModel(
        templateId: receivedTemplateIdTemp ??
            int.parse(StorageService.getSelectedTemplateId().toString()),
        isQtyColumn: isCustomizeQty.value,
        alloverTaxList: selectedInvLvlTax,
        billType: 'Invoice',
        billfrom: appController.selectedBusiness ?? BusinessInfo(),
        billTo: client ?? BusinessClient(),
        items: selectedProducts,
        services: selectedServices,
        date: invoiceDate ?? DateTime.now(),
        dueDate: dueDate ?? DateTime.now().add(7.days),
        number:
            '$invoiceNumberPrefix ${invoiceNumber ?? "_MINT_${appController.businessInvoiceList.length + 1}"}',
        taxType: 'On Total',
        discountType: 'On Total',
        discountSubType:
            discountController.text.isEmpty ? 'Flat' : 'percentage',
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
        note: addNoteEditingController.text,

        paymentOptions: [],

        allPaymentMethods: allMethodsList,

        signatureImage: (signatureImportPath?.isNotEmpty ?? false)
            ? signatureImportPath.toString()
            : null,
        attachmentImage: (photoEditingController.text.isNotEmpty)
            ? photoEditingController.text.toString()
            : null,
      );
      DateTime startTime = DateTime.now();
      log('API Call Start Time: $startTime');
      File? file = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: true),
        pdfModel: pdfModel,
      );
      await pl.hide();
      Get.to(
        () => PreviewPageView(
          docFile: file,
        ),
      );
    }
  }

  makeInvoicePaidUnPaid() {
    if (isPaidInvoice) {
      isPaidInvoice = false;
    } else {
      isPaidInvoice = true;
      // markPaidBottomSheet();
    }
    update();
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
    isPaidInvoice = true;
    Get.back();
    update();
  }

  saveDraftInvoice(ProgressLoader pl) async {
    try {
      onSavedDiscountAndChargesData();
      await pl.show();
      List<AddInvoiceProduct> product = [];
      List<AddInvoiceService> service = [];
      List<ReceivedPayment> receivedPayment = [];
      selectedPaymentMethodIds.clear();

      for (var element in allReceivedPaymentList) {
        receivedPayment.add(ReceivedPayment(
            additionalNote: element['ReceivedPaymentNote'],
            amount: num.parse(element['receivedAmount'].toString()),
            date: element['receivedPaymentDateTime'],
            paymentMethod:
                element['receivedPaymentMethod'].toString().toLowerCase(),
            transactionId: element['ReceivedPaymentTranId']));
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

      for (var i = 0; i < selectedServices.length; i++) {
        service.add(AddInvoiceService(
            service: selectedServices[i].id!,
            price: selectedServices[i].sellingPrice?.toString() ?? '0',
            // priceWithDiscount: selectedServices[i].priceWithDiscount,
            // price: selectedServices[i].priceWithTax == 0
            //     ? selectedServices[i].priceWithoutTax.toString()
            //     : selectedServices[i].priceWithTax.toString(),
            quantity: selectedServices[i].selectedQuantity.toString()));
      }

      for (var i = 0; i < selectedProducts.length; i++) {
        product.add(AddInvoiceProduct(
            product: selectedProducts[i].id!,
            // priceWithDiscount: selectedProducts[i].priceWithDiscount,
            price: selectedProducts[i].sellingPrice?.toString() ?? '0',
            // price: selectedProducts[i].priceWithTax == 0
            //     ? selectedProducts[i].priceWithoutTax.toString()
            //     : selectedProducts[i].priceWithTax.toString(),
            quantity: selectedProducts[i].selectedQuantity.toString()));
      }

      Map<String, dynamic> draftData = {
        'business': appController.selectedBusiness?.id.toString(),
        if (selectedClientId != null) 'client': selectedClientId.toString(),
        if (discountAndChargeValue.isNotEmpty)
          'discountAndChargeValue':
              jsonEncode(processMap(discountAndChargeValue)),
        if (discountAndChargeValue.isNotEmpty)
          'dueAmount':
              discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2),
        if (dueDate != null) 'dueDate': dueDate.toString(),
        if (invoiceNumber != null && invoiceNumber != '')
          'invoiceNumber': '$invoiceNumber',
        if ((invoiceNumber != null && invoiceNumber != '') &&
            invoiceNumberPrefix.isNotEmpty)
          'prefix': invoiceNumberPrefix,
        if (invoiceDate != null) 'issueDate': invoiceDate.toString(),
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
        if (receivedPayment.isNotEmpty)
          'partialPayments': jsonEncode(receivedPayment),
        if (selectedPaymentMethodIds.isNotEmpty)
          'paymentDetail': jsonEncode(selectedPaymentMethodIds),
        'productItems': jsonEncode(product),
        'serviceItems': jsonEncode(service),
        /*if (totalProductSubTotal != 0.0 && totalServiceSubTotal != 0.0)*/
        'subtotal':
            (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
        // if (discountAndChargeValue.isNotEmpty)
        'total': (discountAndChargeValue.isNotEmpty)
            ? discountAndChargeValue['grandTotalAmount'].toStringAsFixed(2)
            : (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
        'productSubTotal': totalProductSubTotal.toStringAsFixed(2),
        'serviceSubTotal': totalServiceSubTotal.toStringAsFixed(2),
        'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
        // if (signatureImportPath != null)
        //   if (signatureImportPath!.startsWith('http') == false)
        'signatureImage':
            selectedSignature.isNotEmpty ? selectedSignature : null,
        // await MultipartFile.fromFile(signatureImportPath!),
        if (photoEditingController.text.isNotEmpty)
          if (photoEditingController.text.startsWith('http') == false)
            'attachmentImage':
                await MultipartFile.fromFile(photoEditingController.text),
        'invoiceStatus': 'Draft',
      };

      Response? res =
          await InvoiceRepository.createDraftInvoice(data: draftData);
      await appController.getAllBusinessInvoices();
      appController.update();
      homePageController.update();
      await pl.hide();
      Get.back();
      Get.back();
      showSnackBar(
        title: 'Invoice',
        message: res?.data['message'] ?? 'Draft saved successfully!',
      );
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
          title: 'Invoice',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  updateDraftInvoice(ProgressLoader pl) async {
    try {
      await pl.show();
      List<AddInvoiceProduct> product = [];
      List<AddInvoiceService> service = [];
      List<ReceivedPayment> receivedPayment = [];
      selectedPaymentMethodIds.clear();

      for (var element in allReceivedPaymentList) {
        receivedPayment.add(
          ReceivedPayment(
            additionalNote: element['ReceivedPaymentNote'],
            amount: int.parse(element['receivedAmount'].toString()),
            date: element['receivedPaymentDateTime'],
            paymentMethod:
                element['receivedPaymentMethod'].toString().toLowerCase(),
            transactionId: element['ReceivedPaymentTranId'],
          ),
        );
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

      for (var i = 0; i < selectedServices.length; i++) {
        service.add(AddInvoiceService(
            service: selectedServices[i].id!,
            price: selectedServices[i].sellingPrice?.toString() ?? '0',
            // priceWithDiscount: selectedServices[i].priceWithDiscount,
            // price: selectedServices[i].priceWithTax == 0
            //     ? selectedServices[i].priceWithoutTax.toString()
            //     : selectedServices[i].priceWithTax.toString(),
            quantity: selectedServices[i].selectedQuantity.toString()));
      }

      for (var i = 0; i < selectedProducts.length; i++) {
        product.add(AddInvoiceProduct(
            product: selectedProducts[i].id!,
            // priceWithDiscount: selectedProducts[i].priceWithDiscount,
            price: selectedProducts[i].sellingPrice?.toString() ?? '0',
            // price: selectedProducts[i].priceWithTax == 0
            //     ? selectedProducts[i].priceWithoutTax.toString()
            //     : selectedProducts[i].priceWithTax.toString(),
            quantity: selectedProducts[i].selectedQuantity.toString()));
      }

      Map<String, dynamic> draftData = {
        'business': appController.selectedBusiness?.id.toString(),
        if (selectedClientId.toString().isNotEmpty)
          'client': selectedClientId.toString(),
        if (discountAndChargeValue.isNotEmpty)
          'discountAndChargeValue':
              jsonEncode(processMap(discountAndChargeValue)),
        if (discountAndChargeValue.isNotEmpty)
          if (discountAndChargeValue['totalBalanceAmount'] != null)
            'dueAmount':
                discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2),
        if (dueDate != null) 'dueDate': dueDate.toString(),
        if (invoiceNumber != '') 'invoiceNumber': invoiceNumber,
        if (invoiceDate != null) 'issueDate': invoiceDate.toString(),
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
        'partialPayments': jsonEncode(receivedPayment),
        if (selectedPaymentMethodIds.isNotEmpty)
          'paymentDetail': jsonEncode(selectedPaymentMethodIds),
        'productItems': jsonEncode(product),
        'serviceItems': jsonEncode(service),
        /*if (totalProductSubTotal != 0.0 && totalServiceSubTotal != 0.0)*/
        'subtotal':
            (totalProductSubTotal + totalServiceSubTotal).toStringAsFixed(2),
        if (discountAndChargeValue.isNotEmpty)
          if (discountAndChargeValue['grandTotalAmount'] != null)
            'total': discountAndChargeValue['grandTotalAmount'].toString(),
        'productSubTotal': totalProductSubTotal.toString(),
        'serviceSubTotal': totalServiceSubTotal.toString(),
        'isSelectedCashPaymentMethod': isSelectedPaymentMethodCash,
        // if (signatureImportPath != null && signatureImportPath!.isNotEmpty)
        //   if (signatureImportPath!.startsWith('http') == false)
        'signatureImage':
            selectedSignature.isNotEmpty ? selectedSignature : null,
        // await MultipartFile.fromFile(signatureImportPath!),
        if (photoEditingController.text.isNotEmpty)
          if (photoEditingController.text.startsWith('http') == false)
            'attachmentImage':
                await MultipartFile.fromFile(photoEditingController.text),
        'invoiceStatus': 'Draft',
      };

      log('* * * $draftData');

      await InvoiceRepository.updateDraftInvoice(
        invoiceId: argData.id,
        data: draftData,
      );
      await appController.getAllBusinessInvoices();
      appController.update();
      homePageController.update();
      await pl.hide();
      Get.back();
      Get.back();
      showSnackBar(title: 'Invoice', message: 'Invoice saved successfully!');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Invoice',
        message: e.response?.data['message'],
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  showClientDialog(/*BuildContext context*/) async {
    /// == == NEEL == ==
    await Get.bottomSheet(
      const CommonClientSelectionSheet(page: 'Invoice'),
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
    //         page: 'Invoice',
    //       )),
    // );
  }

  showDraftBottomsheet(ProgressLoader pl, BuildContext context) {
    if (invoiceStatus == null || convertFromEstimate == true) {
      if (invoiceNumber == null &&
          (selectedProducts.isEmpty && selectedServices.isEmpty) &&
          photoEditingController.text.isEmpty &&
          signatureImportPath == null &&
          selectedClientId == null) {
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
                    ? convertFromEstimate == true
                        ? await adService.showInterAds(() async {
                            await saveDraftInvoice(pl);
                          }, AdsLabel.invoiceIntrestitial)
                        : await adService.showInterAds(() async {
                            await updateDraftInvoice(pl);
                          }, AdsLabel.invoiceIntrestitial)
                    : await adService.showInterAds(() async {
                        await saveDraftInvoice(pl);
                      }, AdsLabel.invoiceIntrestitial);
              },
            ),
          ),
        );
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
              page: 'Invoice',
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  removePhoto() {
    photoEditingController.clear();
    update();
  }

  removeSignature() {
    signatureImportPath = null;
    selectedSignature = '';
    update();
  }

  openProductQtySheet({required int index, required Product product}) {
    Get.bottomSheet(
      ProductQuantitySheet(
        index: index,
        page: 'Invoice',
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
        page: 'Invoice',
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

  void onClickRecivedPaymentDone() {
    /// ##### NEEL ##### ///

    if (receviedPaymentList.any((RecivedPaymentViewModel e) =>
        e.amount.text.isNotEmpty && double.parse(e.amount.text) == 0)) {
      showSnackBar(
          title: 'Received Payment',
          message: 'Amount can\'t be 0. Either remove or update.',
          bgColor: AppColors.red);
    } else if (receviedPaymentList.isNotEmpty &&
        (receviedPaymentList.last.selectedPaymentMethod ==
                'Select Payment Method' ||
            receviedPaymentList.last.selectedPaymentMethod == '') &&
        receviedPaymentList.last.amount.text.isNotEmpty) {
      receviedPaymentList.last.selectedPaymentIsMandatory = true;
      showSnackBar(
          title: 'Received Payment',
          message: 'Please select payment method.',
          bgColor: AppColors.red);
    } else if (receviedPaymentList.isNotEmpty &&
        (receviedPaymentList.last.selectedPaymentDate == 'Select Date' ||
            receviedPaymentList.last.selectedPaymentDate == '') &&
        receviedPaymentList.last.amount.text.isNotEmpty) {
      receviedPaymentList.last.selectedDateIsMandatory = true;
      showSnackBar(
          title: 'Received Payment',
          message: 'Please select payment date.',
          bgColor: AppColors.red);
    } else {
      allReceivedPaymentList.clear();
      totalBalanceDue = 0.0;
      for (RecivedPaymentViewModel element in receviedPaymentList) {
        if (element.amount.text.isNotEmpty) {
          allReceivedPaymentList.add({
            'receivedPaymentDate': element.selectedPaymentDate,
            'receivedAmount': element.amount.text,
            'receivedPaymentMethod': element.selectedPaymentMethod,
            'ReceivedPaymentTranId': element.transactionId.text,
            'ReceivedPaymentNote': element.notes.text,
            'receivedPaymentDateTime': element.receivedPaymentDate,
          });
          if (totalBalanceDue == 0.0) {
            totalBalanceDue = double.parse(element.amount.text);
          } else {
            totalBalanceDue += double.parse(element.amount.text);
          }
        }
      }
      totalBalanceAmount = grandTotal - totalBalanceDue;
      discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;
      appController.closeKeyboard();
      update();
      Get.back();
    }

    /// ##### ORIGINAL ##### ///
    /*allReceivedPaymentList.clear();
    totalBalanceDue = 0.0;
    for (var element in receviedPaymentList) {
      if (element.amount.text.isEmpty) {
        element.amountIsMandatory = true;
        showSnackBar(
            title: 'Received Payment',
            message: 'Please enter received amount.',
            bgColor: AppColors.red);
      } else if (element.selectedPaymentMethod == 'Select Payment Method' ||
          element.selectedPaymentMethod == '') {
        element.selectedPaymentIsMandatory = true;

        showSnackBar(
            title: 'Received Payment',
            message: 'Please select payment method.',
            bgColor: AppColors.red);
      } else if (element.selectedPaymentDate == 'Select Date' ||
          element.selectedPaymentDate == '') {
        element.selectedDateIsMandatory = true;
        showSnackBar(
            title: 'Received Payment',
            message: 'Please select payment date.',
            bgColor: AppColors.red);
      } else {
        allReceivedPaymentList.add({
          'receivedPaymentDate': element.selectedPaymentDate,
          'receivedAmount': element.amount.text,
          'receivedPaymentMethod': element.selectedPaymentMethod,
          'ReceivedPaymentTranId': element.transactionId.text,
          'ReceivedPaymentNote': element.notes.text,
          'receivedPaymentDateTime': element.receivedPaymentDate,
        });
        if (totalBalanceDue == 0.0) {
          totalBalanceDue = double.parse(element.amount.text);
          totalBalanceAmount = grandTotal - totalBalanceDue;
        } else {
          totalBalanceDue += double.parse(element.amount.text);
          totalBalanceAmount = grandTotal - totalBalanceDue;
        }

        discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;

        log('allReceivedPaymentList :- $allReceivedPaymentList');

        appController.closeKeyboard();
      }
    }
    update();
    Get.back();*/
  }

  onRemoveReceviedPayment() {
    /// ##### NEEL #####

    allReceivedPaymentList.clear();
    totalBalanceDue = 0.0;
    for (var element in receviedPaymentList) {
      if (double.parse(
              element.amount.text.isEmpty ? '0' : element.amount.text) !=
          0) {
        allReceivedPaymentList.add({
          'receivedPaymentDate': element.selectedPaymentDate,
          'receivedAmount': element.amount.text,
          'receivedPaymentMethod': element.selectedPaymentMethod,
          'ReceivedPaymentTranId': element.transactionId.text,
          'ReceivedPaymentNote': element.notes.text,
          'receivedPaymentDateTime': element.receivedPaymentDate,
        });
        if (totalBalanceDue == 0.0) {
          totalBalanceDue = double.parse(element.amount.text.isEmpty
              ? '0'
              : element.amount.text.toString());
        } else {
          totalBalanceDue += double.parse(element.amount.text);
        }
      }
    }
    totalBalanceAmount = grandTotal - totalBalanceDue;
    discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;
    update();

    /// ##### ORIGINAL #####
    /*allReceivedPaymentList.clear();
    totalBalanceDue = 0.0;
    for (var element in receviedPaymentList) {
      if (double.parse(
              element.amount.text.isEmpty ? '0' : element.amount.text) !=
          0) {
        allReceivedPaymentList.add({
          'receivedPaymentDate': element.selectedPaymentDate,
          'receivedAmount': element.amount.text,
          'receivedPaymentMethod': element.selectedPaymentMethod,
          'ReceivedPaymentTranId': element.transactionId.text,
          'ReceivedPaymentNote': element.notes.text,
          'receivedPaymentDateTime': element.receivedPaymentDate,
        });
        if (totalBalanceDue == 0.0) {
          totalBalanceDue = double.parse(element.amount.text.isEmpty
              ? '0'
              : element.amount.text.toString());
          totalBalanceAmount = grandTotal - totalBalanceDue;
        } else {
          totalBalanceDue += double.parse(element.amount.text);
          totalBalanceAmount = grandTotal - totalBalanceDue;
        }

        discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;
      }
    }
    update();*/
  }

  setReceivePaymentData() {
    log('allReceivedPaymentList :- $allReceivedPaymentList');
    receviedPaymentList.clear();
    if (allReceivedPaymentList.isEmpty) {
      receviedPaymentList.add(RecivedPaymentViewModel(
        amount: TextEditingController(),
        selectedPaymentMethod: 'Select Payment Method',
        selectedPaymentDate: DateFormat('dd/MM/yyyy').format(DateTime.now()),
        transactionId: TextEditingController(),
        notes: TextEditingController(),
        receivedPaymentDate: DateTime.now(),
      ));
    } else {
      for (var element in allReceivedPaymentList) {
        receviedPaymentList.add(
          RecivedPaymentViewModel(
            amount: TextEditingController(
                text: element['receivedAmount'].toString()),
            selectedPaymentMethod: element['receivedPaymentMethod'].toString(),
            selectedPaymentDate: element['receivedPaymentDate'].toString(),
            transactionId: TextEditingController(
                text: element['ReceivedPaymentTranId'].toString()),
            notes: TextEditingController(
                text: element['ReceivedPaymentNote'].toString()),
            receivedPaymentDate: element['receivedPaymentDateTime'],
          ),
        );
      }
    }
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

  void checkAlreadyPaidAmount() {
    double totalPaid = 0;

    // Calculate total paid amount from received payments
    for (var element in receviedPaymentList) {
      totalPaid += double.tryParse(element.amount.text.toString()) ?? 0.0;
      log('totalPaid :- $totalPaid');
    }

    // Calculate the total amount to be paid
    double totalBill = (totalProductSubTotal +
        totalServiceSubTotal -
        totalDiscount +
        (double.tryParse(totalTax) ?? 0.0) +
        totalCharges);

    log('Total Bill: $totalBill');

    // If total paid exceeds the total bill, adjust the last payment
    if (totalPaid > totalBill) {
      double lastPaymentAmount =
          double.tryParse(receviedPaymentList.last.amount.text.toString()) ??
              0.0;
      double adjustment = totalPaid - totalBill;

      // Adjust the last payment field to avoid exceeding total bill
      receviedPaymentList.last.amount.text =
          (lastPaymentAmount - adjustment).toStringAsFixed(2);
      log('Adjusted Last Payment: ${receviedPaymentList.last.amount.text}');
    }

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
