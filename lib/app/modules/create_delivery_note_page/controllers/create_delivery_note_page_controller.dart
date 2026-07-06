import 'dart:convert';

import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../data/models/pdf_model.dart';
import '../../../utils/firebase_events.dart';
import '../../../../exports.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../data/models/request/add_invoice_request)model.dart';
import '../../../data/repositories/delivery_note_repository.dart';
import '../../../data/repositories/invoice_repository.dart';
import '../../../theme/common_widget/common_client_dialoge.dart';
import '../../../theme/common_widget/common_draft_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../preview_page/views/preview_page_view.dart';
import '../../product_list_page/views/batch/create_batch_view.dart';
import '../../product_list_page/views/batch_bottomsheet.dart';
import '../../product_list_page/views/product_quantity_sheet.dart';
import '../views/create_delivery_note_page_view.dart';

class CreateDeliveryNotePageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController deliveryNoteNoController = TextEditingController();
  TextEditingController deliveryDateController = TextEditingController(
      text: DateFormat('yMMMMd').format(DateTime.now().add(7.days)));
  TextEditingController issueDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));
  TextEditingController prefixController = TextEditingController(text: 'DLY ');
  TextEditingController deliveryNumberController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController gstNumberController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController businessNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController industryController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController clientNameController = TextEditingController();
  TextEditingController invoiceNameController = TextEditingController();
  TextEditingController photoEditingController = TextEditingController();
  TextEditingController addNoteEditingController = TextEditingController();

  final deliveryArgue = Get.arguments[0];
  bool? convertFromInvoice = Get.arguments[1];

  List<String> dropDownList = [
    'None',
    'Mail',
    'Courier',
    'Store Pick',
    'Freight Transport'
  ];
  bool _isDropDown = false;
  List<ProductItem> productList = [];
  bool isSelectInvoice = false;
  bool isTapInvoices = false;

  final _isClientListShow = false.obs;

  bool get isClientListShow => _isClientListShow.value;

  set isClientListShow(bool value) => _isClientListShow.value = value;

  final _selectedCountry = 'IN'.obs;

  String get selectedCountry => _selectedCountry.value;

  set selectedCountry(String value) => _selectedCountry.value = value;

  final _phoneCode = '91'.obs;

  String get phoneCode => _phoneCode.value;

  set phoneCode(String value) => _phoneCode.value = value;

  bool itemPricesDelivery = false;
  bool itemFromDelivery = false;

  bool get isDropDown => _isDropDown;

  String _selectdDropValue = '';

  String get selectdDropValue => _selectdDropValue;

  set selectdDropValueData(String value) => _selectdDropValue = value;

  final _deliveryeDate = Rx<DateTime?>(DateTime.now().add(7.days));

  DateTime? get deliveryeDate => _deliveryeDate.value;

  set deliveryeDate(DateTime? value) => _deliveryeDate.value = value;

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

  final _issueDate = Rx<DateTime?>(DateTime.now());

  DateTime? get issueDate => _issueDate.value;

  set issueDate(DateTime? value) => _issueDate.value = value;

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

  final _deliveryNumberPrefix = 'DLY '.obs;

  String get deliveryNumberPrefix => _deliveryNumberPrefix.value;

  set deliveryNumberPrefix(String value) => _deliveryNumberPrefix.value = value;

  final _deliveryNumber = ''.obs;

  String get deliveryNumber => _deliveryNumber.value;

  set deliveryNumber(String value) => _deliveryNumber.value = value;

  final _orderNumber = ''.obs;

  String get orderNumber => _orderNumber.value;

  set orderNumber(String value) => _orderNumber.value = value;

  final _businessLogoPath = ''.obs;

  get businessLogoPath => _businessLogoPath.value;

  set businessLogoPath(value) => _businessLogoPath.value = value;

  final _isclientSelected = false.obs;

  bool get isclientSelected => _isclientSelected.value;

  set isclientSelected(bool value) => _isclientSelected.value = value;

  final _selectedClientId = Rx<String?>(null);

  get selectedClientId => _selectedClientId.value;

  set selectedClientId(value) => _selectedClientId.value = value;

  final _isInvoiceSelected = false.obs;

  bool get isInvoiceSelected => _isInvoiceSelected.value;

  set isInvoiceSelected(bool value) => _isInvoiceSelected.value = value;

  final _selectedInvoiceId = Rx<String?>(null);

  get selectedInvoiceId => _selectedInvoiceId.value;

  set selectedInvoiceId(value) => _selectedInvoiceId.value = value;

  final _selectedProducts = <Product>[].obs;

  List<Product> get selectedProducts => _selectedProducts;

  set selectedProducts(List<Product> value) => _selectedProducts.value = value;

  final _filteredClients = <BusinessClient>[].obs;

  List<BusinessClient> get filteredClients => _filteredClients.value;

  set filteredClients(List<BusinessClient> value) =>
      _filteredClients.value = value;

  final _filteredInvoices = <InvoiceData>[].obs;

  List<InvoiceData> get filteredInvoices => _filteredInvoices.value;

  set filteredInvoices(List<InvoiceData> value) =>
      _filteredInvoices.value = value;

  final _totalProductSubTotal = 0.0.obs;

  double get totalProductSubTotal => _totalProductSubTotal.value;

  set totalProductSubTotal(double value) => _totalProductSubTotal.value = value;

  final _grandTotal = 0.0.obs;

  get grandTotal => _grandTotal.value;

  set grandTotal(value) => _grandTotal.value = value;

  final _totalBalanceDue = 0.0.obs;

  get totalBalanceDue => _totalBalanceDue.value;

  set totalBalanceDue(value) => _totalBalanceDue.value = value;

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  final _isPaidInvoice = false.obs;

  bool get isPaidInvoice => _isPaidInvoice.value;

  set isPaidInvoice(bool value) => _isPaidInvoice.value = value;

  final _discountAndChargeValue = <String, dynamic>{}.obs;

  Map<String, dynamic> get discountAndChargeValue =>
      _discountAndChargeValue.value;

  set discountAndChargeValue(Map<String, dynamic> value) =>
      _discountAndChargeValue.value = value;

  final _selectedBankInfo = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get selectedBankInfo => _selectedBankInfo.value;

  set selectedBankInfo(List<Map<String, dynamic>> value) =>
      _selectedBankInfo.value = value;

  final _selectedPaypalAc = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get selectedPaypalAc => _selectedPaypalAc.value;

  set selectedPaypalAc(List<Map<String, dynamic>> value) =>
      _selectedPaypalAc.value = value;

  final _selectedchecqe = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get selectedchecqe => _selectedchecqe.value;

  set selectedchecqe(List<Map<String, dynamic>> value) =>
      _selectedchecqe.value = value;

  final _selectedAnyOtherMethod = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get selectedAnyOtherMethod =>
      _selectedAnyOtherMethod.value;

  set selectedAnyOtherMethod(List<Map<String, dynamic>> value) =>
      _selectedAnyOtherMethod.value = value;

  final _isPaymentInfo = false.obs;

  bool get isPaymentInfo => _isPaymentInfo.value;

  set isPaymentInfo(bool value) => _isPaymentInfo.value = value;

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

  final _totalBalanceAmount = 0.0.obs;

  get totalBalanceAmount => _totalBalanceAmount.value;

  set totalBalanceAmount(value) => _totalBalanceAmount.value = value;

  final _totalServiceSubTotal = 0.0.obs;

  get totalServiceSubTotal => _totalServiceSubTotal.value;

  set totalServiceSubTotal(value) => _totalServiceSubTotal.value = value;

  final _isDeliveryNoteUpdate = false.obs;

  bool get isDeliveryNoteUpdate => _isDeliveryNoteUpdate.value;

  set isDeliveryNoteUpdate(bool value) => _isDeliveryNoteUpdate.value = value;

  final _deliveryNoteStatus = Rx<String?>(null);

  get deliveryNoteStatus => _deliveryNoteStatus.value;

  set deliveryNoteStatus(value) => _deliveryNoteStatus.value = value;

  HomePageController homePageController = Get.find();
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

  toggleDropDown() {
    _isDropDown = !_isDropDown;
    update();
  }

  onDropSelect(String value) {
    _selectdDropValue = value;
    update();
  }

  void editDeliveryNumber() {
    Get.bottomSheet(
      const EditDeliveryNumberBottomPageView(),
      isScrollControlled: true,
    );
  }

  Future<DateTime?> pickDate(
      {DateTime? initialDate, bool isDeliveryDate = false}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate:
          (isDeliveryDate) ? deliveryeDate : initialDate ?? DateTime.now(),
      firstDate:
          (isDeliveryDate) ? (issueDate ?? DateTime.now()) : DateTime(2000),
      lastDate: DateTime.now().add(3650.days),
    );
  }

  Future<void> pickIssueDate() async {
    issueDate = await pickDate(initialDate: issueDate);
    if (issueDate != null) {
      issueDateController.text = DateFormat('yMMMMd').format(issueDate!);
      deliveryeDate = issueDate!.add(7.days);
      deliveryDateController.text = DateFormat('yMMMMd').format(deliveryeDate!);
    } else {
      issueDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }
  }

  Future<void> pickDeliveryDate() async {
    deliveryeDate =
        await pickDate(initialDate: deliveryeDate, isDeliveryDate: true);
    if (deliveryeDate != null) {
      deliveryDateController.text = DateFormat('yMMMMd').format(deliveryeDate!);
    } /*else {
      deliveryDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }*/
  }

  void removeissueDate() {
    issueDate = null;
    issueDateController.text = '';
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

  // void createClient(ProgressLoader pl) async {
  //   if (clientNameController.text.isEmpty) {
  //     showSnackBar(
  //         title: 'Debit Note',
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
  //       final res = await ClientsRepository.createClient(clientList: [
  //         ClientRequestModel(
  //           address: Address(
  //             street: (streetAddressController.text.isEmpty)
  //                 ? null
  //                 : streetAddressController.text,
  //             city: cityController.text.isEmpty ? null : cityController.text,
  //             state: stateController.text.isEmpty ? null : stateController.text,
  //             postalCode: postalCodeController.text.isEmpty
  //                 ? null
  //                 : postalCodeController.text,
  //             country: countryController.text.isEmpty
  //                 ? null
  //                 : countryController.text,
  //             geo: Geo(
  //               lat: '${position?.latitude}',
  //               long: '${position?.longitude}',
  //             ),
  //           ),
  //           business: appController.selectedBusiness?.id,
  //           email: emailController.text.isEmpty ? null : emailController.text,
  //           name: clientNameController.text,
  //           mobileNumber: phoneNumberController.text.isEmpty
  //               ? null
  //               : phoneNumberController.text,
  //         )
  //       ], businessId: appController.selectedBusiness?.id ?? '');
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
  //     } catch (e) {
  //       await pl.hide();
  //       log(e.toString());
  //     }
  //   }
  // }

  void onSavePressed() {
    deliveryNumber = deliveryNoteNoController.text;
    orderNumber = deliveryNumberController.text;
    Get.back();
  }

  /// OFFLINE PDF GENERATE FUNCTION
  // onPressedSaveDeliveryNote(BuildContext context, ProgressLoader pl) async {
  //   /*if (deliveryNumber == '') {
  //     Get.snackbar('Delivery', 'Please enter delivery note number');
  //   } else
  //     if (issueDate == null) {
  //     Get.snackbar('Delivery', 'Please enter issue date');
  //   }
  //     else if (orderNumber == '') {
  //     Get.snackbar('Delivery', 'Please enter delivery order number');
  //   }
  //     else if (selectdDropValue == 'None') {
  //     Get.snackbar('Delivery', 'Please select delivery type');
  //   } else*/
  //   if (clientNameController.text.isEmpty) {
  //     Get.snackbar('Delivery', 'Please select a client');
  //   } else if (selectedClientId == null) {
  //     Get.snackbar('Delivery', 'Please select valid client');
  //   } else if (selectedProducts.isEmpty && productList.isEmpty) {
  //     Get.snackbar('Delivery', 'Please Select product');
  //   } /* else if (photoEditingController.text.isEmpty) {
  //     Get.snackbar('Delivery', 'Please Select attach image');
  //   } else if (selectdDropValue == 'None') {
  //     Get.snackbar('Delivery', 'Please Select Delivery Type');
  //   } else if (addNoteEditingController.text.isEmpty) {
  //     Get.snackbar('Delivery', 'Please Enter Note');
  //   } */
  //   else {
  //     await pl.show();
  //     List<AddInvoiceProduct> product = [];
  //
  //     if (isSelectInvoice) {
  //       for (var i = 0; i < productList.length; i++) {
  //         product.add(AddInvoiceProduct(
  //             product: productList[i].productId,
  //             price: productList[i].price,
  //             quantity: productList[i].quantity.toString()));
  //       }
  //     } else {
  //       for (var i = 0; i < selectedProducts.length; i++) {
  //         product.add(AddInvoiceProduct(
  //             product: selectedProducts[i].id!,
  //             price: selectedProducts[i].priceWithTax == 0
  //                 ? selectedProducts[i].priceWithoutTax.toString()
  //                 : selectedProducts[i].priceWithTax.toString(),
  //             quantity: selectedProducts[i].selectedQuantity.toString()));
  //       }
  //     }
  //     BusinessClient? client;
  //
  //     for (BusinessClient element in appController.businessClients) {
  //       if (element.id == selectedClientId) {
  //         client = element;
  //       }
  //     }
  //
  //     await appController.generate(
  //       arguments: TemplateArgument(isPreview: false, isInvoice: false),
  //       pdfModel: PdfModel(
  //         billType: 'Delivery Note',
  //         billfrom: appController.selectedBusiness ?? BusinessInfo(),
  //         billTo: client ?? BusinessClient(),
  //         items: selectedProducts,
  //         date: issueDate!,
  //         dueDate: deliveryeDate!,
  //         number: deliveryNumber.isNotEmpty ? deliveryNumber : 'Mint Invoice',
  //         taxType: 'On Total',
  //         discountType: 'On Total',
  //         subTotalAmount: totalProductSubTotal + totalServiceSubTotal,
  //         totalAmount: totalProductSubTotal,
  //         totalChargeAmount: discountAndChargeValue["charges"] ?? 0,
  //         isOpen: true,
  //         discountSubType: '',
  //         discountAmount: 0,
  //         totalTax: 0,
  //         amountDue: 0,
  //         taxRate: 0,
  //         hideItemPrice: itemPricesDelivery,
  //         hideItem: itemFromDelivery,
  //         note: addNoteEditingController.text,
  //       ),
  //     );
  //   }
  // }

  ///online pdf create
  // onPressedSaveDeliveryNote(BuildContext context, ProgressLoader pl) async {
  //   /*if (deliveryNumber == '') {
  //     Get.snackbar('Delivery', 'Please enter delivery note number');
  //   } else
  //     if (issueDate == null) {
  //     Get.snackbar('Delivery', 'Please enter issue date');
  //   }
  //     else if (orderNumber == '') {
  //     Get.snackbar('Delivery', 'Please enter delivery order number');
  //   }
  //     else if (selectdDropValue == 'None') {
  //     Get.snackbar('Delivery', 'Please select delivery type');
  //   } else*/
  //   if (clientNameController.text.isEmpty) {
  //     showSnackBar(
  //         title: 'Delivery',
  //         message: 'Please select a client',
  //         bgColor: AppColors.red);
  //   } else if (selectedClientId == null) {
  //     showSnackBar(
  //         title: 'Delivery',
  //         message: 'Please select valid client',
  //         bgColor: AppColors.red);
  //   } else if (selectedProducts.isEmpty && productList.isEmpty) {
  //     showSnackBar(
  //         title: 'Delivery',
  //         message: 'Please Select product',
  //         bgColor: AppColors.red);
  //   }
  //   /* else if (photoEditingController.text.isEmpty) {
  //     Get.snackbar('Delivery', 'Please Select attach image');
  //   } else if (selectdDropValue == 'None') {
  //     Get.snackbar('Delivery', 'Please Select Delivery Type');
  //   } else if (addNoteEditingController.text.isEmpty) {
  //     Get.snackbar('Delivery', 'Please Enter Note');
  //   } */
  //   else {
  //     await pl.show();
  //     List<AddInvoiceProduct> product = [];
  //
  //     if (isSelectInvoice) {
  //       for (var i = 0; i < productList.length; i++) {
  //         product.add(AddInvoiceProduct(
  //             priceWithDiscount: productList[i].priceWithDiscount,
  //             product: productList[i].productId,
  //             price: productList[i].price,
  //             quantity: productList[i].quantity.toString()));
  //       }
  //     } else {
  //       for (var i = 0; i < selectedProducts.length; i++) {
  //         product.add(AddInvoiceProduct(
  //             // priceWithDiscount: selectedProducts[i].priceWithDiscount,
  //             product: selectedProducts[i].id!,
  //             price:
  //                 selectedProducts[i].sellingPrice?.toStringAsFixed(2) ?? '0',
  //             // price: selectedProducts[i].priceWithTax == 0
  //             //     ? selectedProducts[i].priceWithoutTax.toString()
  //             //     : selectedProducts[i].priceWithTax.toString(),
  //             quantity: selectedProducts[i].selectedQuantity.toString()));
  //       }
  //     }
  //
  //     try {
  //       if (StorageService.getBusinessId() == '') return;
  //       final res = await DeliveryNoteRepository.createDeliveryNote(
  //         businessDetail: appController.selectedBusiness?.id.toString(),
  //         invoiceName: (isSelectInvoice) ? selectedInvoiceId : null,
  //         client: selectedClientId?.toString(),
  //         issueDate: issueDate?.toString(),
  //         note: addNoteEditingController.text.isEmpty
  //             ? null
  //             : addNoteEditingController.text,
  //         productItems: product.isEmpty ? null : jsonEncode(product),
  //         deliveryDate: deliveryeDate?.toString(),
  //         deliveryNumber: deliveryNumber.isEmpty ? null : deliveryNumber,
  //         deliveryType: selectdDropValue == 'None' ? null : selectdDropValue,
  //         orderNumber: orderNumber.isEmpty ? null : orderNumber,
  //         total: totalProductSubTotal == 0.0
  //             ? null
  //             : totalProductSubTotal.toStringAsFixed(2),
  //         deliveryStatus: 'Not Delivered',
  //         hideItemPrice: itemPricesDelivery,
  //         hideItems: itemFromDelivery,
  //         // deliveryStatus: deliveryNoteStatus,
  //         attachmentImage: photoEditingController.text.isEmpty
  //             ? null
  //             : photoEditingController.text,
  //       );
  //       await homePageController.getAllBusinessDeliveryNote();
  //
  //       if (homePageController.selectedDashboardTab == DashboardTab.dashboard) {
  //         homePageController.getAllDashboardData(canUpdateController: true);
  //       }
  //
  //       /// == == == == == NEEL * NAVIGATE TO PREVIEW SCREEN AFTER CREATE == == == == ==
  //       final deliveryNote = await DeliveryNoteRepository.getDeliveryNoteById(
  //           deliveId: res.data['data']['_id']);
  //       await pl.hide();
  //       homePageController.update();
  //       showSnackBar(
  //         title: 'Delivery Note',
  //         message: res.data['message'] ?? 'Delivery note create successfully!',
  //       );
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => CommonPreviewUpdateDeleteView(
  //             templateUrl: deliveryNote.data?.templateUrl ?? '',
  //             pageType: 'Delivery',
  //             dueDate: deliveryNote.data?.deliveryDate ?? DateTime.now(),
  //             typeNumber: deliveryNote.data?.deliveryNumber ?? '',
  //             status: deliveryNote.data?.deliveryStatus ?? 'Not Delivered',
  //             clientName: deliveryNote.data?.client?.name ?? '',
  //             totalAmount: deliveryNote.data?.total.toString(),
  //             typesData: deliveryNote.data,
  //             fromCreate: true,
  //           ),
  //         ),
  //       );
  //
  //       /// == == == == == ORIGINAL == == == == ==
  //       // if (res.data['templateUrl'] != null) {
  //       //   await FileStoreLocalStorageUtils.openDownloadedFile(
  //       //       context, res.data['templateUrl'], pl);
  //       // }
  //       // await pl.hide();
  //       // Get.back();
  //       // appController.update();
  //       // homePageController.update();
  //       // Get.snackbar('Delivey Note',
  //       //     res.data['message'] ?? 'Delivery note create successfully!');
  //     } on DioException catch (e) {
  //       await pl.hide();
  //       log('CREATE DELIVERY NOTE == DIO EXCEPTION == ${e.response}');
  //       showSnackBar(
  //         title: 'Delivery Note',
  //         message: e.response?.data['message'] ?? 'Something went wrong.',
  //         bgColor: AppColors.red,
  //       );
  //     } catch (e) {
  //       await pl.hide();
  //       log('CREATE DELIVERY NOTE == ERROR == $e');
  //     }
  //   }
  // }

  ///offline pdf create
  onPressedSaveDeliveryNote(BuildContext context, ProgressLoader pl) async {
    /*if (deliveryNumber == '') {
      Get.snackbar('Delivery', 'Please enter delivery note number');
    } else
      if (issueDate == null) {
      Get.snackbar('Delivery', 'Please enter issue date');
    }
      else if (orderNumber == '') {
      Get.snackbar('Delivery', 'Please enter delivery order number');
    }
      else if (selectdDropValue == 'None') {
      Get.snackbar('Delivery', 'Please select delivery type');
    } else*/
    if (clientNameController.text.isEmpty) {
      Get.snackbar('Delivery', 'Please select a client');
    } else if (selectedClientId == null) {
      Get.snackbar('Delivery', 'Please select valid client');
    } else if (selectedProducts.isEmpty && productList.isEmpty) {
      Get.snackbar('Delivery', 'Please Select product');
    }
    /* else if (photoEditingController.text.isEmpty) {
      Get.snackbar('Delivery', 'Please Select attach image');
    } else if (selectdDropValue == 'None') {
      Get.snackbar('Delivery', 'Please Select Delivery Type');
    } else if (addNoteEditingController.text.isEmpty) {
      Get.snackbar('Delivery', 'Please Enter Note');
    } */
    else {
      await pl.show();
      List<AddInvoiceProduct> product = [];
      List<Product> selectedInvoiceProduct = [];

      if (isSelectInvoice) {
        for (var i = 0; i < productList.length; i++) {
          product.add(AddInvoiceProduct(
              product: productList[i].productId,
              price: productList[i].price,
              quantity: productList[i].quantity.toString()));
          selectedInvoiceProduct.add(
            Product(
              basePrice: double.parse(productList[i].basePrice.toString()),
              id: productList[i].productId,
              title: productList[i].product,
              selectedQuantity: int.parse(productList[i].quantity ?? '0'),
              discount: productList[i].discount,
              taxes: productList[i].taxes,
              sellingPrice: double.parse(productList[i].price ?? '0'),
              // sellingPrice: double.parse(productList[i].price ?? '0'),
            ),
          );
        }
      } else {
        for (var i = 0; i < selectedProducts.length; i++) {
          product.add(AddInvoiceProduct(
              product: selectedProducts[i].id!,
              price: selectedProducts[i].basePrice.toString(),
              quantity: selectedProducts[i].selectedQuantity.toString()));
        }
      }

      BusinessClient? client;

      for (BusinessClient element in appController.businessClients) {
        if (element.id == selectedClientId) {
          client = element;
        }
      }

      File? deliveryNoteFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateIdTemp ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          billType: 'Delivery Note',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          billTo: client ?? BusinessClient(),
          items: isSelectInvoice == true
              ? selectedInvoiceProduct
              : selectedProducts,
          date: issueDate ?? DateTime.now(),
          dueDate: deliveryeDate ?? DateTime.now().add(7.days),
          number: deliveryNumber.isNotEmpty
              ? deliveryNumber
              : 'DLN_MINT_${appController.businessDeliveryList.length + 1}',
          taxType: 'On Total',
          discountType: 'On Total',
          subTotalAmount: totalProductSubTotal + totalServiceSubTotal,
          totalAmount: totalProductSubTotal,
          totalChargeAmount: discountAndChargeValue['charges'] ?? 0,
          isOpen: true,
          discountSubType: '',
          discountAmount: 0,
          totalTax: 0,
          amountDue: 0,
          taxRate: 0,
          hideItemPrice: itemPricesDelivery,
          hideItem: itemFromDelivery,
          note: addNoteEditingController.text,
          attachmentImage: (photoEditingController.text.isNotEmpty)
              ? photoEditingController.text.toString()
              : null,
        ),
      );

      try {
        if (StorageService.getBusinessId() == '') return;

        final res = await DeliveryNoteRepository.createDeliveryNote(
          deliveryUrl: deliveryNoteFile?.path,
          businessDetail: appController.selectedBusiness?.id.toString(),
          invoiceName: (isSelectInvoice) ? selectedInvoiceId : null,
          client: selectedClientId?.toString(),
          issueDate: issueDate?.toString(),
          note: addNoteEditingController.text.isEmpty
              ? null
              : addNoteEditingController.text,
          productItems: product.isEmpty ? null : jsonEncode(product),
          deliveryDate: deliveryeDate?.toString(),
          deliveryNumber: deliveryNumber.isEmpty ? null : deliveryNumber,
          deliveryType: selectdDropValue == 'None' ? null : selectdDropValue,
          orderNumber: orderNumber.isEmpty ? null : orderNumber,
          total: totalProductSubTotal == 0.0
              ? null
              : totalProductSubTotal.toStringAsFixed(2),
          deliveryStatus: 'Not Delivered',
          hideItemPrice: itemPricesDelivery,
          hideItems: itemFromDelivery,
          // deliveryStatus: deliveryNoteStatus,
          attachmentImage: photoEditingController.text.isEmpty
              ? null
              : photoEditingController.text,
        );
        await homePageController.getAllBusinessDeliveryNote();

        final deliveryNote = await DeliveryNoteRepository.getDeliveryNoteById(
            deliveId: res?.data['data']['_id']);
        await pl.hide();
        homePageController.update();
        showSnackBar(
          title: 'Delivery Note',
          message: res?.data['message'] ?? 'Delivery note create successfully!',
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => CommonPreviewUpdateDeleteView(
              templateUrl: deliveryNote?.data?.templateUrl ?? '',
              invoiceUrl: deliveryNote?.data?.deliveryNoteUrl,
              pageType: 'Delivery',
              dueDate: deliveryNote?.data?.deliveryDate ?? DateTime.now(),
              typeNumber: deliveryNote?.data?.deliveryNumber ?? '',
              status: deliveryNote?.data?.deliveryStatus ?? 'Not Delivered',
              clientName: deliveryNote?.data?.client?.name ?? '',
              totalAmount: deliveryNote?.data?.total.toString(),
              typesData: deliveryNote?.data,
              fromCreate: true,
              docFile: deliveryNoteFile,
            ),
          ),
        );
      } on DioException catch (e) {
        await pl.hide();
        log('CREATE DELIVERY NOTE == DIO EXCEPTION == ${e.response}');
        showSnackBar(
          title: 'Delivery Note',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      } catch (e) {
        await pl.hide();
        log('CREATE DELIVERY NOTE == ERROR == $e');
      }
    }
  }

  ///offline pdf update

  void onPressedupdateDeliveryNote(ProgressLoader pl, BuildContext context,
      {String? deliveryStatus}) async {
    /*if (deliveryNumber == '') {
      Get.snackbar('Delivery', 'Please enter delivery note number');
    } else if (issueDate == null) {
      Get.snackbar('Delivery', 'Please enter issue date');
    } else if (orderNumber == '') {
      Get.snackbar('Delivery', 'Please enter delivery order number');
    } else if (selectdDropValue == 'None') {
      Get.snackbar('Delivery', 'Please select delivery type');
    } else*/
    if (clientNameController.text.isEmpty) {
      showSnackBar(
          title: 'Delivery',
          message: 'Please select a client',
          bgColor: AppColors.red);
    } else if (selectedClientId == null) {
      showSnackBar(
          title: 'Delivery',
          message: 'Please select valid client',
          bgColor: AppColors.red);
    } else if (selectedProducts.isEmpty && productList.isEmpty) {
      showSnackBar(
          title: 'Delivery',
          message: 'Please Select product',
          bgColor: AppColors.red);
    }
    /* else if (photoEditingController.text.isEmpty) {
      Get.snackbar('Delivery', 'Please Select attach image');
    } else if (selectdDropValue == 'None') {
      Get.snackbar('Delivery', 'Please Select Delivery Type');
    } else if (addNoteEditingController.text.isEmpty) {
      Get.snackbar('Delivery', 'Please Enter Note');
    } */
    else {
      await pl.show();
      List<AddInvoiceProduct> product = [];
      List<Product> selectedInvoiceProduct = [];

      if (isSelectInvoice) {
        for (var i = 0; i < productList.length; i++) {
          product.add(AddInvoiceProduct(
              product: productList[i].productId,
              price: productList[i].price,
              quantity: productList[i].quantity.toString()));
          selectedInvoiceProduct.add(
            Product(
              id: productList[i].productId,
              title: productList[i].product,
              selectedQuantity: int.parse(productList[i].quantity ?? '0'),
              sellingPrice: double.parse(productList[i].price ?? '0'),
              basePrice: double.parse(productList[i].basePrice ?? '0'),
              discount: productList[i].discount,
              taxes: productList[i].taxes,
            ),
          );
        }
      } else {
        for (var i = 0; i < selectedProducts.length; i++) {
          product.add(AddInvoiceProduct(
              product: selectedProducts[i].id!,
              price: selectedProducts[i].basePrice.toString(),
              quantity: selectedProducts[i].selectedQuantity.toString()));
        }
      }

      BusinessClient? client;

      for (BusinessClient element in appController.businessClients) {
        if (element.id == selectedClientId) {
          client = element;
        }
      }

      File? deliveryNoteFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateIdTemp ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          billType: 'Delivery Note',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          billTo: client ?? BusinessClient(),
          items: isSelectInvoice == true
              ? selectedInvoiceProduct
              : selectedProducts,
          date: issueDate ?? DateTime.now(),
          dueDate: deliveryeDate ?? DateTime.now().add(7.days),
          number: deliveryNumber.isNotEmpty ? deliveryNumber : 'Mint Invoice',
          taxType: 'On Total',
          discountType: 'On Total',
          subTotalAmount: totalProductSubTotal + totalServiceSubTotal,
          totalAmount: totalProductSubTotal,
          totalChargeAmount: discountAndChargeValue['charges'] ?? 0,
          isOpen: true,
          discountSubType: '',
          discountAmount: 0,
          totalTax: 0,
          amountDue: 0,
          taxRate: 0,
          hideItemPrice: itemPricesDelivery,
          hideItem: itemFromDelivery,
          note: addNoteEditingController.text,
          attachmentImage: (photoEditingController.text.isNotEmpty)
              ? photoEditingController.text.toString()
              : null,
        ),
      );

      try {
        if (StorageService.getBusinessId() == '') return;

        if (deliveryNoteStatus != 'Draft') {
          Response? res = await DeliveryNoteRepository.updateDeliveryNote(
            deliveryUrl: deliveryNoteFile?.path,
            businessDetail: StorageService.getBusinessId(),
            deliveryNoteId: deliveryArgue.id,
            client: selectedClientId?.toString(),
            issueDate: issueDate?.toString(),
            note: addNoteEditingController.text.isEmpty
                ? null
                : addNoteEditingController.text,
            productItems: product.isEmpty ? null : jsonEncode(product),
            deliveryDate: deliveryeDate?.toString(),
            invoiceNumber: selectedInvoiceId.toString().isNotEmpty
                ? selectedInvoiceId
                : null,
            deliveryNumber: deliveryNumber.isEmpty ? null : deliveryNumber,
            deliveryType: selectdDropValue == 'None' ? null : selectdDropValue,
            orderNumber: orderNumber.isEmpty ? null : orderNumber,
            deliveryStatus: deliveryStatus!.isEmpty ? null : deliveryStatus,
            total: totalProductSubTotal == 0.0
                ? null
                : totalProductSubTotal.toStringAsFixed(2),
            /*attachmentImage: photoEditingController.text.isEmpty
                ? null
                : photoEditingController.text,*/
            attachmentImage: photoEditingController.text.isEmpty
                ? ''
                : photoEditingController.text,
            hideItemPrice: itemPricesDelivery,
            hideItems: itemFromDelivery,
          );
          await homePageController.getAllBusinessDeliveryNote();

          final deliveryNote = await DeliveryNoteRepository.getDeliveryNoteById(
              deliveId: deliveryArgue.id);
          await pl.hide();
          Get.back();
          homePageController.update();
          showSnackBar(
            title: 'Delivery Note',
            message:
                res?.data['message'] ?? 'Delivery Note update successfully!',
          );
          Navigator.popUntil(context, (route) => route.isCurrent);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => CommonPreviewUpdateDeleteView(
                templateUrl: deliveryNote?.data?.templateUrl ?? '',
                invoiceUrl: deliveryNote?.data?.deliveryNoteUrl,
                pageType: 'Delivery',
                dueDate: deliveryNote?.data?.deliveryDate ?? DateTime.now(),
                typeNumber: deliveryNote?.data?.deliveryNumber ?? '',
                status: deliveryNote?.data?.deliveryStatus ?? 'Not Delivered',
                clientName: deliveryNote?.data?.client?.name ?? '',
                totalAmount: deliveryNote?.data?.total.toString(),
                typesData: deliveryNote?.data,
                fromCreate: false,
              ),
            ),
          );
        } else {
          Map<String, dynamic> draftData = {
            'business': appController.selectedBusiness?.id.toString(),
            if (selectedClientId.toString().isNotEmpty)
              'client': selectedClientId.toString(),
            if (issueDate != null) 'issue_date': issueDate.toString(),
            if (addNoteEditingController.text.isNotEmpty)
              if (product.isNotEmpty) 'productItems': jsonEncode(product),
            if (deliveryeDate != null) 'deliveryDate': deliveryeDate.toString(),
            if (deliveryNumber != '') 'delivery_number': deliveryNumber,
            if (selectdDropValue != '') 'delivery_type': selectdDropValue,
            if (orderNumber != '') 'order_number': orderNumber,
            if (totalProductSubTotal != 0.0)
              'total': totalProductSubTotal.toStringAsFixed(2),
            if (photoEditingController.text.isNotEmpty)
              if (photoEditingController.text.startsWith('http') == false)
                'thumbnail':
                    await MultipartFile.fromFile(photoEditingController.text),
            'deliveryStatus': 'Not Delivered',
            if (addNoteEditingController.text.isNotEmpty)
              'note': addNoteEditingController.text,
          };

          Response? res = await DeliveryNoteRepository.updateDraftDeliveryNote(
            deliveryNoteId: deliveryArgue.id,
            data: draftData,
          );
          await homePageController.getAllBusinessDeliveryNote();
          appController.update();
          homePageController.update();
          await pl.hide();
          // Get.back();
          Get.back();
          showSnackBar(
            title: 'Delivery Note',
            message:
                res?.data['message'] ?? 'Delivery Note update successfully!',
          );
        }
      } on DioException catch (e) {
        await pl.hide();
        log('CREATE DELIVERY NOTE == DIO EXCEPTION == ${e.response}');
        if (e.response?.statusCode == 403) {
          showGuestAlertDailoge();
        } else {
          showSnackBar(
            title: 'Delivery Note',
            message: e.response?.data['message'] ?? 'Something went wrong.',
            bgColor: AppColors.red,
          );
        }
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  ///offline pdf preview
  previewDraftDeliveryNote(ProgressLoader pl) async {
    await pl.show();
    List<Product> product = [];
    List<Product> selectedInvoiceProduct = [];

    if (isSelectInvoice) {
      for (var i = 0; i < productList.length; i++) {
        product.add(Product(
          basePrice: double.parse(productList[i].basePrice.toString()),
          id: productList[i].productId,
          title: productList[i].product,
          selectedQuantity: int.parse(productList[i].quantity ?? '0'),
          discount: productList[i].discount,
          taxes: productList[i].taxes,
          sellingPrice: double.parse(productList[i].price ?? '0'),
        ));
        selectedInvoiceProduct.add(
          Product(
            basePrice: double.parse(productList[i].basePrice.toString()),
            id: productList[i].productId,
            title: productList[i].product,
            selectedQuantity: int.parse(productList[i].quantity ?? '0'),
            discount: productList[i].discount,
            taxes: productList[i].taxes,
            sellingPrice: double.parse(productList[i].price ?? '0'),
            // sellingPrice: double.parse(productList[i].price ?? '0'),
          ),
        );
      }
    } else {
      for (var i = 0; i < selectedProducts.length; i++) {
        product.add(Product(
          basePrice: double.parse(selectedProducts[i].basePrice.toString()),
          id: selectedProducts[i].id,
          title: selectedProducts[i].title,
          selectedQuantity:
              int.parse(selectedProducts[i].quantity?.toString() ?? '0'),
          discount: selectedProducts[i].discount,
          taxes: selectedProducts[i].taxes,
          sellingPrice:
              double.parse(selectedProducts[i].sellingPrice?.toString() ?? '0'),
        ));
      }
    }

    BusinessClient? client;

    for (BusinessClient element in appController.businessClients) {
      if (element.id == selectedClientId) {
        client = element;
      }
    }

    File? deliveryNoteFile = await appController.generate(
      arguments: TemplateArgument(isPreview: false, isInvoice: false),
      pdfModel: PdfModel(
        templateId: receivedTemplateIdTemp ??
            int.parse(StorageService.getSelectedTemplateId().toString()),
        isQtyColumn: isCustomizeQty.value,
        billType: 'Delivery Note',
        billfrom: appController.selectedBusiness ?? BusinessInfo(),
        billTo: client ?? BusinessClient(),
        items:
            isSelectInvoice == true ? selectedInvoiceProduct : selectedProducts,
        date: issueDate ?? DateTime.now(),
        dueDate: deliveryeDate ?? DateTime.now().add(7.days),
        number: deliveryNumber.isNotEmpty
            ? deliveryNumber
            : 'DLN_MINT_${appController.businessDeliveryList.length + 1}',
        taxType: 'On Total',
        discountType: 'On Total',
        subTotalAmount: totalProductSubTotal + totalServiceSubTotal,
        totalAmount: totalProductSubTotal,
        totalChargeAmount: discountAndChargeValue['charges'] ?? 0,
        isOpen: true,
        discountSubType: '',
        discountAmount: 0,
        totalTax: 0,
        amountDue: 0,
        taxRate: 0,
        hideItemPrice: itemPricesDelivery,
        hideItem: itemFromDelivery,
        note: addNoteEditingController.text,
        attachmentImage: (photoEditingController.text.isNotEmpty)
            ? photoEditingController.text.toString()
            : null,
      ),
    );
    await pl.hide();

    Get.to(() => PreviewPageView(
          docFile: deliveryNoteFile,
        ));
  }

  setAllDeliveryData(ProgressLoader pl) async {
    if (deliveryArgue != null) {
      await pl.show();
      deliveryNoteStatus = deliveryArgue?.deliveryStatus;
      isDeliveryNoteUpdate = true;

      for (var element in deliveryArgue.productItems) {
        selectedProducts.add(
          Product(
            id: element.productId,
            // priceWithDiscount: element.priceWithDiscount ?? '0',
            title: element.product,
            selectedQuantity: int.parse(element.quantity ?? '0'),
            sellingPrice: double.parse(element.price ?? '0'),
          ),
        );
      }

      await setProduct();

      deliveryeDate = deliveryArgue.deliveryDate ?? DateTime.now();
      deliveryDateController.text = deliveryeDate != null
          ? DateFormat('dd/MM/yyyy').format(deliveryeDate!)
          : '';

      deliveryNumber = deliveryArgue.deliveryNumber ?? '';
      deliveryNoteNoController.text =
          deliveryNumber.isNotEmpty ? deliveryNumber : '';

      issueDate = deliveryArgue.issueDate ?? DateTime.now();
      issueDateController.text =
          issueDate != null ? DateFormat('dd/MM/yyyy').format(issueDate!) : '';

      orderNumber = deliveryArgue.orderNumber ?? '';
      deliveryNumberController.text = orderNumber.isNotEmpty ? orderNumber : '';

      selectdDropValueData = deliveryArgue.deliveryType ?? 'None';

      selectedInvoiceId = deliveryArgue.invoiceName?.id! ?? '';
      invoiceNameController.text =
          deliveryArgue.invoiceName?.invoiceNumber! ?? '';
      isInvoiceSelected = true;

      selectedClientId = deliveryArgue!.client?.id ?? '';
      clientNameController.text = deliveryArgue!.client?.name ?? '';
      isclientSelected = true;

      totalProductSubTotal =
          deliveryArgue.total != '' ? double.parse(deliveryArgue.total) : 0.0;

      itemPricesDelivery = deliveryArgue.hideItemPrice ?? false;
      itemFromDelivery = deliveryArgue.hideItems ?? false;

      photoEditingController.text = deliveryArgue.thumbnail ?? '';

      addNoteEditingController.text = deliveryArgue.note ?? '';

      calculationProductSubTotal();

      await pl.hide();
      update();
    }
  }

  setDataFromInvoice(ProgressLoader pl) async {
    await pl.show();
    deliveryNoteStatus =
        deliveryArgue.invoiceStatus == 'Paid' ? 'Delivered' : 'Not Delivered';

    deliveryNumber = deliveryArgue.invoiceNumber ?? '';
    deliveryNoteNoController.text =
        deliveryNumber.isNotEmpty ? deliveryNumber : '';

    issueDate = deliveryArgue.issueDate ?? DateTime.now();
    issueDateController.text =
        issueDate != null ? DateFormat('d MMMM y').format(issueDate!) : '';

    selectedInvoiceId = deliveryArgue.id;
    invoiceNameController.text = deliveryArgue.invoiceNumber ?? '';
    isInvoiceSelected = true;

    clientNameController.text = deliveryArgue.client?.name ?? '';
    selectedClientId = deliveryArgue.client?.id ?? '';
    isclientSelected = true;

    for (var element in deliveryArgue.productItems!) {
      selectedProducts.add(
        Product(
          basePrice: double.parse(element.basePrice.toString()),
          id: element.productId,
          title: element.product,
          selectedQuantity: int.parse(element.quantity ?? '0'),
          discount: element.discount,
          taxes: element.taxes,
          sellingPrice: double.parse(element.price ?? '0'),
          // sellingPrice: double.parse(productList[i].price ?? '0'),
        ),
      );
    }

    totalProductSubTotal = deliveryArgue.productSubTotal != null
        ? double.parse(deliveryArgue.productSubTotal.toString())
        : 0.0;

    addNoteEditingController.text = deliveryArgue.note ?? '';

    await pl.hide();

    /// = = = = = ORIGINAL = = = = =
    // deliveryNoteStatus =
    //     deliveryArgue.invoiceStatus == 'Paid' ? 'Delivered' : 'Not Delivered';
    // deliveryNumber = deliveryArgue.invoiceNumber!;
    // deliveryNoteNoController.text = deliveryArgue.invoiceNumber!;
    // issueDate = deliveryArgue.issueDate;
    // issueDateController.text = DateFormat('d MMMM y')
    //     .format(deliveryArgue.issueDate ?? DateTime.now());
    // selectedInvoiceId = deliveryArgue.id;
    // invoiceNameController.text = deliveryArgue.invoiceNumber ?? '';
    // isInvoiceSelected = true;
    // clientNameController.text = deliveryArgue.client!.name ?? '';
    // selectedClientId = deliveryArgue.client!.id;
    // isclientSelected = true;
    // for (var element in deliveryArgue.productItems!) {
    //   selectedProducts.add(
    //     Product(
    //       id: element.productId,
    //       title: element.product,
    //       selectedQuantity: int.parse(element.quantity ?? '0'),
    //       priceWithTax: double.parse(element.price ?? '0'),
    //     ),
    //   );
    // }
    // totalProductSubTotal = deliveryArgue.productSubTotal != null
    //     ? double.parse(deliveryArgue.productSubTotal.toString())
    //     : 0.0;
    // addNoteEditingController.text = deliveryArgue.note ?? '';
  }

  removeSelectedProduct(Product product) {
    selectedProducts.remove(product);
    calculationProductSubTotal();
    update();
  }

  final _invoiceData = <InvoiceData>[].obs;

  List<InvoiceData> get invoiceData => _invoiceData.value;

  set invoiceData(List<InvoiceData> value) => _invoiceData.value = value;

  final _searchedInvoice = <InvoiceData>[].obs;

  List<InvoiceData> get searchedInvoice => _searchedInvoice.value;

  set searchedInvoice(List<InvoiceData> value) =>
      _searchedInvoice.value = value;

  searchInvoice(String searchText) {
    try {
      List<InvoiceData> results = [];
      if (searchText.isEmpty) {
        results = invoiceData;
      } else {
        results = invoiceData
            .where((ele) => ele.invoiceNumber!
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      searchedInvoice = results;
      update();
    } catch (e) {
      log('SEARCH CLIENT :: ERROR => $e');
    }
  }

  StreamController<InvoicesModel> streamController =
      StreamController<InvoicesModel>();

  Stream<InvoicesModel> get invoiceDataStream => streamController.stream;

  getAllInvoice() async {
    isTapInvoices = true;
    filteredInvoices.clear();
    invoiceData.clear();
    try {
      InvoicesModel? res = await InvoiceRepository.getAllInvoices(
        id: StorageService.getBusinessId(),
      );
      invoiceData = res?.data ?? [];
      filteredInvoices = invoiceData;
      log('filteredInvoices data is here: ${jsonEncode(filteredInvoices)}');
      // searchedInvoice = invoiceData;
      // streamController.sink.add(res);
      isTapInvoices = false;
      update();
    } on DioException catch (e) {
      isTapInvoices = false;
      update();
      log('GET ALL CLIENTS :: DIO EXCEPTION => $e');
    } catch (e) {
      isTapInvoices = false;
      update();
      log('GET ALL CLIENTS :: ERROR => $e');
    }
  }

  calculationProductSubTotal() {
    totalProductSubTotal = 0.0;
    num? price = 0.0;
    for (var element in selectedProducts) {
      // if (element.priceWithTax == 0.0) {
      //   price = element.priceWithoutTax ?? 0;
      // } else {
      //   price = element.priceWithTax ?? 0;
      // }
      totalProductSubTotal += element.selectedQuantity! *
          double.parse(element.sellingPrice?.toString() ?? '0');
    }
    update();
  }

  calculationSelectProductSubTotal() {
    totalProductSubTotal = 0.0;
    double price = 0.0;
    for (var element in productList) {
      price = double.parse('${element.price}');
      totalProductSubTotal += double.parse(element.quantity.toString()) * price;
    }
    update();
  }

  setProduct() async {
    await appController.getAllProductsOfCurrentBusiness('');
    log('selectedProducts :- $selectedProducts');
    if (selectedProducts.isEmpty) {
      for (var i = 0; i < appController.businessProducts.length; i++) {
        appController.businessProducts[i].selectedQuantity = 0;
      }

      for (var element in appController.collectionList) {
        log('element.services :- ${element.product}');
        if (element.product != null) {
          for (var products in element.product!) {
            products.selectedQuantity = 0;
          }
        }
      }
    } else {
      log('Set Product Data Else Part');
      for (var i = 0; i < appController.businessProducts.length; i++) {
        for (var j = 0; j < selectedProducts.length; j++) {
          if (appController.businessProducts[i].id == selectedProducts[j].id) {
            appController.businessProducts[i].selectedQuantity =
                selectedProducts[j].selectedQuantity;

            /// NEEL * =======
            selectedProducts[j].quantity =
                appController.businessProducts[i].quantity;

            selectedProducts[j] = appController.businessProducts[i];

            /// ==============
          }
        }
      }

      for (var element in appController.collectionList) {
        for (var selectedProduct in selectedProducts) {
          if (element.product != null) {
            for (var product in element.product!) {
              if (selectedProduct == product) {
                product.selectedQuantity = selectedProduct.selectedQuantity;
              }
            }
          }
        }
      }
    }
    update();
    appController.update();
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

  void filterInvoices() {
    final query = invoiceNameController.text.toLowerCase();
    filteredInvoices = appController.businessInvoiceList.where((invoice) {
      final nameLower = invoice.invoiceNumber?.toLowerCase() ?? '';
      final numberLower = (invoice.invoiceNumber == null)
          ? ''
          : invoice.invoiceNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();
    update();
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('create_delivery_note_screen', {});
    if (Get.arguments != null) {
      receivedTemplateIdTemp = Get.arguments[2];
    }
    // issueDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    // deliveryDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    selectdDropValueData = dropDownList.first;
    // issueDate = DateTime.now();
    // deliveryeDate = DateTime.now();
    filteredClients = appController.businessClients;
    clientNameController.addListener(filterClients);
    filteredInvoices = appController.businessInvoiceList;
    invoiceNameController.addListener(filterInvoices);
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  @override
  void onClose() {
    clientNameController.removeListener(filterClients);
    invoiceNameController.removeListener(filterInvoices);
    super.onClose();
  }

  ///online pdf update
//   void onPressedupdateDeliveryNote(ProgressLoader pl, BuildContext context,
//       {String? deliveryStatus}) async {
//     /*if (deliveryNumber == '') {
//       Get.snackbar('Delivery', 'Please enter delivery note number');
//     } else if (issueDate == null) {
//       Get.snackbar('Delivery', 'Please enter issue date');
//     } else if (orderNumber == '') {
//       Get.snackbar('Delivery', 'Please enter delivery order number');
//     } else if (selectdDropValue == 'None') {
//       Get.snackbar('Delivery', 'Please select delivery type');
//     } else*/
//     if (clientNameController.text.isEmpty) {
//       showSnackBar(
//           title: 'Delivery',
//           message: 'Please select a client',
//           bgColor: AppColors.red);
//     }
//     else if (selectedClientId == null) {
//       showSnackBar(
//           title: 'Delivery',
//           message: 'Please select valid client',
//           bgColor: AppColors.red);
//     } else if (selectedProducts.isEmpty && productList.isEmpty) {
//       showSnackBar(
//           title: 'Delivery',
//           message: 'Please Select product',
//           bgColor: AppColors.red);
//     }
//     /* else if (photoEditingController.text.isEmpty) {
//       Get.snackbar('Delivery', 'Please Select attach image');
//     } else if (selectdDropValue == 'None') {
//       Get.snackbar('Delivery', 'Please Select Delivery Type');
//     } else if (addNoteEditingController.text.isEmpty) {
//       Get.snackbar('Delivery', 'Please Enter Note');
//     } */
//     else {
//       await pl.show();
//       List<AddInvoiceProduct> product = [];
//
//       for (var i = 0; i < selectedProducts.length; i++) {
//         product.add(AddInvoiceProduct(
//             // priceWithDiscount: selectedProducts[i].priceWithDiscount,
//             product: selectedProducts[i].id ?? '',
//             price: selectedProducts[i].sellingPrice?.toString() ?? '0',
//             // price: selectedProducts[i].priceWithTax == 0
//             //     ? selectedProducts[i].priceWithoutTax.toString()
//             //     : selectedProducts[i].priceWithTax.toString(),
//             quantity: selectedProducts[i].selectedQuantity.toString()));
//       }
//
//       try {
//         if (StorageService.getBusinessId() == '') return;
//         if (deliveryNoteStatus != 'Draft') {
//           Response res = await DeliveryNoteRepository.updateDeliveryNote(
//             businessDetail: StorageService.getBusinessId(),
//             deliveryNoteId: deliveryArgue.id,
//             client: selectedClientId?.toString(),
//             issueDate: issueDate?.toString(),
//             note: addNoteEditingController.text.isEmpty
//                 ? null
//                 : addNoteEditingController.text,
//             productItems: product.isEmpty ? null : jsonEncode(product),
//             deliveryDate: deliveryeDate?.toString(),
//             invoiceNumber: selectedInvoiceId.toString().isNotEmpty
//                 ? selectedInvoiceId
//                 : null,
//             deliveryNumber: deliveryNumber.isEmpty ? null : deliveryNumber,
//             deliveryType: selectdDropValue == 'None' ? null : selectdDropValue,
//             orderNumber: orderNumber.isEmpty ? null : orderNumber,
//             deliveryStatus: deliveryStatus!.isEmpty ? null : deliveryStatus,
//             total: totalProductSubTotal == 0.0
//                 ? null
//                 : totalProductSubTotal.toStringAsFixed(2),
//             /*attachmentImage: photoEditingController.text.isEmpty
//                 ? null
//                 : photoEditingController.text,*/
//             attachmentImage: photoEditingController.text.isEmpty
//                 ? ''
//                 : photoEditingController.text,
//             hideItemPrice: itemPricesDelivery,
//             hideItems: itemFromDelivery,
//           );
//           await homePageController.getAllBusinessDeliveryNote();
//
//           final deliveryNote = await DeliveryNoteRepository.getDeliveryNoteById(
//               deliveId: deliveryArgue.id);
//           await pl.hide();
//           homePageController.update();
//           showSnackBar(
//             title: 'Delivery Note',
//             message:
//                 res.data['message'] ?? 'Delivery Note update successfully!',
//           );
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) => CommonPreviewUpdateDeleteView(
//                 templateUrl: deliveryNote.data?.templateUrl ?? '',
//                 pageType: 'Delivery',
//                 dueDate: deliveryNote.data?.deliveryDate ?? DateTime.now(),
//                 typeNumber: deliveryNote.data?.deliveryNumber ?? '',
//                 status: deliveryNote.data?.deliveryStatus ?? 'Not Delivered',
//                 clientName: deliveryNote.data?.client?.name ?? '',
//                 totalAmount: deliveryNote.data?.total.toString(),
//                 typesData: deliveryNote.data,
//                 fromCreate: false,
//               ),
//             ),
//           );
//         } else {
//           Map<String, dynamic> draftData = {
//             'business': appController.selectedBusiness?.id.toString(),
//             if (selectedClientId.toString().isNotEmpty)
//               'client': selectedClientId.toString(),
//             if (issueDate != null) 'issue_date': issueDate.toString(),
//             if (product.isNotEmpty) 'productItems': jsonEncode(product),
//             if (deliveryeDate != null) 'deliveryDate': deliveryeDate.toString(),
//             if (deliveryNumber != '') 'delivery_number': deliveryNumber,
//             if (selectdDropValue != '') 'delivery_type': selectdDropValue,
//             if (orderNumber != '') 'order_number': orderNumber,
//             if (totalProductSubTotal != 0.0)
//               'total': totalProductSubTotal.toStringAsFixed(2),
//             if (photoEditingController.text.isNotEmpty)
//               if (photoEditingController.text.startsWith('http') == false)
//                 'thumbnail':
//                     await MultipartFile.fromFile(photoEditingController.text),
//             'deliveryStatus': 'Not Delivered',
//             if (addNoteEditingController.text.isNotEmpty)
//               'note': addNoteEditingController.text,
//           };
//
//           Response res = await DeliveryNoteRepository.updateDraftDeliveryNote(
//             deliveryNoteId: deliveryArgue.id,
//             data: draftData,
//           );
//           await homePageController.getAllBusinessDeliveryNote();
//           appController.update();
//           homePageController.update();
//           await pl.hide();
//           // Get.back();
//           Get.back();
//           showSnackBar(
//             title: 'Delivery Note',
//             message:
//                 res.data['message'] ?? 'Delivery Note update successfully!',
//           );
//         }
//       } on DioException catch (e) {
//         await pl.hide();
//         showSnackBar(
//           title: 'Delivery Note',
//           message: e.response?.data['message'] ?? 'Something went wrong.',
//           bgColor: AppColors.red,
//         );
//       } catch (e) {
//         await pl.hide();
//         log('$e');
//       }
//     }
//   }

  saveDraftDeliveryNote(ProgressLoader pl) async {
    await pl.show();
    try {
      List<AddInvoiceProduct> product = [];

      if (selectedProducts.isEmpty) {
        for (var i = 0; i < productList.length; i++) {
          product.add(
            AddInvoiceProduct(
              priceWithDiscount: productList[i].priceWithDiscount,
              product: productList[i].productId ?? '',
              price: productList[i].price.toString(),
              quantity: productList[i].quantity.toString(),
            ),
          );
        }
      } else {
        for (var i = 0; i < selectedProducts.length; i++) {
          product.add(
            AddInvoiceProduct(
              // priceWithDiscount: selectedProducts[i].priceWithDiscount,
              product: selectedProducts[i].id ?? '',
              price: selectedProducts[i].sellingPrice?.toString() ?? '0',
              // price: selectedProducts[i].priceWithTax == null
              //     ? selectedProducts[i].priceWithoutTax.toString()
              //     : selectedProducts[i].priceWithTax.toString(),
              quantity: selectedProducts[i].selectedQuantity.toString(),
            ),
          );
        }
      }

      log(jsonEncode(product));
      Map<String, dynamic> draftData = {
        'business': appController.selectedBusiness?.id.toString(),
        if (selectedClientId != null) 'client': selectedClientId.toString(),
        if (issueDate != null) 'issue_date': issueDate.toString(),
        if (product.isNotEmpty) 'productItems': jsonEncode(product),
        if (deliveryeDate != null) 'deliveryDate': deliveryeDate.toString(),
        if (deliveryNumber != '') 'delivery_number': deliveryNumber,
        if (selectdDropValue != '') 'delivery_type': selectdDropValue,
        /*if (orderNumber != '')*/ 'order_number': orderNumber,
        if (totalProductSubTotal != 0.0)
          'total': totalProductSubTotal.toStringAsFixed(2),
        if (photoEditingController.text.isNotEmpty)
          if (convertFromInvoice == false)
            'thumbnail':
                await MultipartFile.fromFile(photoEditingController.text),
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
        'deliveryStatus': 'Draft',
      };
      Response? res =
          await DeliveryNoteRepository.createDraftDeliveryNote(data: draftData);
      await homePageController.getAllBusinessDeliveryNote();
      appController.update();
      homePageController.update();
      await pl.hide();
      Get.back();
      Get.back();
      showSnackBar(
        title: 'Delivery Note',
        message: res?.data['message'] ?? 'Draft saved successfully!',
      );
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE DRAFT DELIVERY NOTE == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Delivery Note',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE DRAFT DELIVERY NOTE == ERROR == $e');
    }
  }

  // previewDraftDeliveryNote(ProgressLoader pl) async {
  //   await pl.show();
  //   try {
  //     List<AddInvoiceProduct> product = [];
  //     if (isSelectInvoice) {
  //       for (var i = 0; i < productList.length; i++) {
  //         product.add(AddInvoiceProduct(
  //             priceWithDiscount: productList[i].priceWithDiscount,
  //             product: productList[i].productId,
  //             price: productList[i].price,
  //             quantity: productList[i].quantity.toString()));
  //       }
  //     } else {
  //       for (var i = 0; i < selectedProducts.length; i++) {
  //         product.add(AddInvoiceProduct(
  //             // priceWithDiscount: selectedProducts[i].priceWithDiscount,
  //             product: selectedProducts[i].id ?? '',
  //             price:
  //                 selectedProducts[i].sellingPrice?.toStringAsFixed(2) ?? '0',
  //             // price: selectedProducts[i].priceWithTax == 0
  //             //     ? selectedProducts[i].priceWithoutTax.toString()
  //             //     : selectedProducts[i].priceWithTax.toString(),
  //             quantity: selectedProducts[i].selectedQuantity.toString()));
  //       }
  //     }
  //
  //     Map<String, dynamic> draftData = {
  //       'business': appController.selectedBusiness?.id.toString(),
  //       if (selectedClientId != null) 'client': selectedClientId.toString(),
  //       if (issueDate != null) 'issue_date': issueDate.toString(),
  //       if (product.isNotEmpty) 'productItems': jsonEncode(product),
  //       if (deliveryeDate != null) 'deliveryDate': deliveryeDate.toString(),
  //       if (deliveryNumber != '') 'delivery_number': deliveryNumber,
  //       if (selectdDropValue != '') 'delivery_type': selectdDropValue,
  //       /*if (orderNumber != '')*/ 'order_number': orderNumber,
  //       if (totalProductSubTotal != 0.0)
  //         'total': totalProductSubTotal.toStringAsFixed(2),
  //       if (photoEditingController.text.isNotEmpty &&
  //           photoEditingController.text.startsWith('http') == false)
  //         if (convertFromInvoice == false)
  //           'thumbnail':
  //               await MultipartFile.fromFile(photoEditingController.text),
  //       if (addNoteEditingController.text.isNotEmpty)
  //         'note': addNoteEditingController.text,
  //       // 'deliveryStatus': 'Draft',
  //     };
  //     final res = await CommonRepository.invoicePreview(
  //       data: draftData,
  //       apiEndPoint: ApiEndpoint.deliveryNotesPreview,
  //     );
  //     await pl.hide();
  //     if (res.data['imageUrl1'] != null) {
  //       Get.toNamed(Routes.PREVIEW_PAGE, arguments: res.data['imageUrl1']);
  //     } else {
  //       showSnackBar(
  //         title: 'Delivery Note',
  //         message: res.data['message'] ?? 'Preview page not found',
  //         bgColor: AppColors.red,
  //       );
  //     }
  //     // pl.hide();
  //   } on DioException catch (e) {
  //     await pl.hide();
  //     showSnackBar(
  //       title: 'Delivery Note',
  //       message: e.response?.data['message'] ?? 'Something went wrong.',
  //       bgColor: AppColors.red,
  //     );
  //   } catch (e) {
  //     await pl.hide();
  //     log('$e');
  //   }
  // }

  updateDraftDeliveryNote(ProgressLoader pl) async {
    try {
      await pl.show();
      List<AddInvoiceProduct> product = [];
      for (var i = 0; i < selectedProducts.length; i++) {
        product.add(
          AddInvoiceProduct(
            product: selectedProducts[i].id!,
            // priceWithDiscount: selectedProducts[i].priceWithDiscount ?? '',
            price: selectedProducts[i].sellingPrice?.toString() ?? '0',
            // price: selectedProducts[i].priceWithTax == null
            //     ? selectedProducts[i].priceWithoutTax.toString()
            //     : selectedProducts[i].priceWithTax.toString(),
            quantity: selectedProducts[i].selectedQuantity.toString(),
          ),
        );
      }

      Map<String, dynamic> draftData = {
        'business': appController.selectedBusiness?.id.toString(),
        if (selectedClientId.toString().isNotEmpty)
          'client': selectedClientId ?? '',
        if (issueDate != null) 'issue_date': issueDate.toString(),
        /*if (product.isNotEmpty)*/ 'productItems': jsonEncode(product),
        if (deliveryeDate != null) 'deliveryDate': deliveryeDate.toString(),
        /*if (deliveryNumber != '')*/ 'delivery_number': deliveryNumber,
        if (selectdDropValue != '') 'delivery_type': selectdDropValue,
        if (orderNumber != '') 'order_number': orderNumber,
        if (totalProductSubTotal != 0.0)
          'total': totalProductSubTotal.toStringAsFixed(2),
        if (photoEditingController.text.isNotEmpty)
          if (photoEditingController.text.startsWith('http') == false)
            'thumbnail':
                await MultipartFile.fromFile(photoEditingController.text),
        'deliveryStatus': 'Draft',
        'note': addNoteEditingController.text,
      };

      await DeliveryNoteRepository.updateDraftDeliveryNote(
        deliveryNoteId: deliveryArgue.id,
        data: draftData,
      );
      await homePageController.getAllBusinessDeliveryNote();
      appController.update();
      homePageController.update();
      await pl.hide();
      Get.back();
      Get.back();
      showSnackBar(
          title: 'Delivery Note', message: 'Delivery Note saved successfully!');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Delivery Note',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  showDraftBottomsheet(ProgressLoader pl, BuildContext context) async {
    if (deliveryNoteStatus == null || convertFromInvoice == true) {
      if (deliveryNumber == '' &&
          orderNumber == '' &&
          selectdDropValue == 'None' &&
          clientNameController.text.isEmpty &&
          selectedProducts.isEmpty &&
          photoEditingController.text.isEmpty) {
        await adService.showInterAds(() {
          Get.back();
        }, AdsLabel.deliveryNoteIntrestitial);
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
                deliveryArgue != null
                    ? convertFromInvoice == true
                        ? await adService.showInterAds(() async {
                            await saveDraftDeliveryNote(pl);
                          }, AdsLabel.deliveryNoteIntrestitial)
                        : await adService.showInterAds(() async {
                            await updateDraftDeliveryNote(pl);
                          }, AdsLabel.deliveryNoteIntrestitial)
                    : await adService.showInterAds(() async {
                        await saveDraftDeliveryNote(pl);
                      }, AdsLabel.deliveryNoteIntrestitial);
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
        //         'Save Delivery Note as draft ?',
        //         style: TextStyles.semiBold(18.sp),
        //       ),
        //     ],
        //   ),
        //   actions: [
        //     TextButton(
        //       onPressed: () async {
        //         deliveryArgue != null
        //             ? convertFromInvoice == true
        //                 ? await saveDraftDeliveryNote(pl)
        //                 : await updateDraftDeliveryNote(pl)
        //             : await saveDraftDeliveryNote(pl);
        //       },
        //       child: Text(
        //         deliveryArgue != null
        //             ? convertFromInvoice == true
        //                 ? 'Save'
        //                 : 'Update'
        //             : 'Yes',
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
              page: 'Delivery',
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  showClientDialog(BuildContext context) {
    /// == == NEEL == ==
    Get.bottomSheet(
      const CommonClientSelectionSheet(page: 'Delivery'),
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
    //         page: 'Delivery',
    //       )),
    // );
  }

  openProductQtySheet({
    required int index,
    required Product product,
  }) {
    Get.bottomSheet(
      ProductQuantitySheet(
        index: index,
        page: 'Delivery',
        product: product,
      ),
      isScrollControlled: true,
    );
  }

  saveProductQuantity(int index, int quantity) {
    selectedProducts[index].selectedQuantity = quantity;
    calculationProductSubTotal();
    update();
  }

  TextEditingController productController = TextEditingController();

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Product' &&
        (selectedProducts.isEmpty && productList.isEmpty)) {
      return 'Select Product';
    }
    return null;
  }

  void onSelectedProductsReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    Product product = selectedProducts.removeAt(oldIndex);
    selectedProducts.insert(newIndex, product);
    update();
  }

  void onProductsReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    ProductItem product = productList.removeAt(oldIndex);
    productList.insert(newIndex, product);
    update();
  }
}
