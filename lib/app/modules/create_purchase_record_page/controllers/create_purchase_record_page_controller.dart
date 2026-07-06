import 'dart:convert';

import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../data/models/pdf_model.dart';

import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/all_purchase_record_model.dart';
import '../../../data/models/all_purchase_record_model.dart' as purchase;
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/all_type_invoice_data_model.dart';
import '../../../data/models/estimate_list_response_model.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../data/models/payment_method_details_response_model.dart';
import '../../../data/models/supplier_model.dart';
import '../../../data/repositories/purchase_record_repository.dart';
import '../../../data/repositories/supplier_repository.dart';
import '../../../theme/common_widget/common_draft_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/common_supplier_selection_sheet.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../create_invoice_page/views/create_invoice_page_view.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../preview_page/views/preview_page_view.dart';
import '../../product_list_page/views/batch/create_batch_view.dart';
import '../../product_list_page/views/batch_bottomsheet.dart';
import '../../product_list_page/views/product_quantity_sheet.dart';
import '../views/create_purchase_record_page_view.dart';

class CreatePurchaseRecordPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController searchController = TextEditingController();
  TextEditingController purchaseDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));
  TextEditingController invoiceNumberController = TextEditingController();
  TextEditingController purchaseRecordNumberController =
      TextEditingController();
  TextEditingController dueDateController = TextEditingController(
      text: DateFormat('yMMMMd').format(DateTime.now().add(7.days)));
  TextEditingController supplierNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController flatAmountController = TextEditingController();
  TextEditingController taxLablController = TextEditingController();
  TextEditingController taxAmountPrController = TextEditingController();
  TextEditingController chargeItemNameController = TextEditingController();
  TextEditingController chargeAmountController = TextEditingController();
  TextEditingController receivedAmountController = TextEditingController();
  TextEditingController receivedTranController = TextEditingController();
  TextEditingController receivedNoteController = TextEditingController();
  TextEditingController addNoteEditingController = TextEditingController();
  TextEditingController businessNameController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController invoiceNameController = TextEditingController();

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

  final _dueDate = Rx<DateTime?>(DateTime.now().add(7.days));

  DateTime? get dueDate => _dueDate.value;

  set dueDate(DateTime? value) => _dueDate.value = value;

  final _purchaseRecordDate = DateTime.now().obs;

  DateTime? get purchaseRecordDate => _purchaseRecordDate.value;

  set purchaseRecordDate(DateTime? value) => _purchaseRecordDate.value = value!;

  final _purchaseRecordNumberPrefix = 'PON '.obs;

  String get purchaseRecordNumberPrefix => _purchaseRecordNumberPrefix.value;

  set purchaseRecordNumberPrefix(String value) =>
      _purchaseRecordNumberPrefix.value = value;

  final _invoiceNumber = ''.obs;

  get invoiceNumber => _invoiceNumber.value;

  set invoiceNumber(value) => _invoiceNumber.value = value;

  final _isOpenProduct = true.obs;

  bool get isOpenProduct => _isOpenProduct.value;

  set isOpenProduct(bool value) => _isOpenProduct.value = value;

  final _purchaseRecordNumber = ''.obs;

  String get purchaseRecordNumber => _purchaseRecordNumber.value;

  set purchaseRecordNumber(String value) => _purchaseRecordNumber.value = value;

  final _filteredSupplier = <SupplierData>[].obs;

  List<SupplierData> get filteredSupplier => _filteredSupplier.value;

  set filteredSupplier(List<SupplierData> value) =>
      _filteredSupplier.value = value;

  final _issupplierSelected = false.obs;

  bool get issupplierSelected => _issupplierSelected.value;

  set issupplierSelected(bool value) => _issupplierSelected.value = value;

  final _selectedProducts = <Product>[].obs;

  List<Product> get selectedProducts => _selectedProducts;

  set selectedProducts(List<Product> value) => _selectedProducts.value = value;

  final _selectedServices = <ServiceData>[].obs;

  List<ServiceData> get selectedServices => _selectedServices.value;

  set selectedServices(List<ServiceData> value) =>
      _selectedServices.value = value;

  final _isInvoiceSelected = false.obs;

  bool get isInvoiceSelected => _isInvoiceSelected.value;

  set isInvoiceSelected(bool value) => _isInvoiceSelected.value = value;

  final _selectedInvoiceId = Rx<String?>(null);

  get selectedInvoiceId => _selectedInvoiceId.value;

  set selectedInvoiceId(value) => _selectedInvoiceId.value = value;

  final _totalServiceSubTotal = 0.0.obs;

  get totalServiceSubTotal => _totalServiceSubTotal.value;

  set totalServiceSubTotal(value) => _totalServiceSubTotal.value = value;

  final _totalProductSubTotal = 0.0.obs;

  get totalProductSubTotal => _totalProductSubTotal.value;

  set totalProductSubTotal(value) => _totalProductSubTotal.value = value;

  final _totalCharges = 0.00.obs;

  get totalCharges => _totalCharges.value;

  set totalCharges(value) => _totalCharges.value = value;

  final _totalDiscount = 0.0.obs;

  get totalDiscount => _totalDiscount.value;

  set totalDiscount(value) => _totalDiscount.value = value;

  final _totalTax = '0.0'.obs;

  get totalTax => _totalTax.value;

  set totalTax(value) => _totalTax.value = value;

  final _totalAmount = 0.0.obs;

  get totalAmount => _totalAmount.value;

  set totalAmount(value) => _totalAmount.value = value;

  final _grandTotal = 0.0.obs;

  get grandTotal => _grandTotal.value;

  set grandTotal(value) => _grandTotal.value = value;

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

  final _filteredInvoices = <InvoiceData>[].obs;

  List<InvoiceData> get filteredInvoices => _filteredInvoices.value;

  set filteredInvoices(List<InvoiceData> value) =>
      _filteredInvoices.value = value;

  final _selectedPaymentMethod = 'Select Payment Method'.obs;

  get selectedPaymentMethod => _selectedPaymentMethod.value;

  set selectedPaymentMethod(value) => _selectedPaymentMethod.value = value;

  final _selectedPaymentDate = 'Select Date'.obs;

  get selectedPaymentDate => _selectedPaymentDate.value;

  set selectedPaymentDate(value) => _selectedPaymentDate.value = value;

  final _receivedPaymentDate = Rx<DateTime?>(null);

  DateTime? get receivedPaymentDate => _receivedPaymentDate.value;

  set receivedPaymentDate(DateTime? value) =>
      _receivedPaymentDate.value = value;

  final _isReceivedPaymentEdit = false.obs;

  bool get isReceivedPaymentEdit => _isReceivedPaymentEdit.value;

  set isReceivedPaymentEdit(bool value) => _isReceivedPaymentEdit.value = value;

  final _selectedReceivedPaymentIndex = Rx<int?>(null);

  int? get selectedReceivedPaymentIndex => _selectedReceivedPaymentIndex.value;

  set selectedReceivedPaymentIndex(int? value) =>
      _selectedReceivedPaymentIndex.value = value;

  final _allReceivedPaymentList = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get allReceivedPaymentList =>
      _allReceivedPaymentList;

  set allReceivedPaymentList(List<Map<String, dynamic>> value) =>
      _allReceivedPaymentList.value = value;

  final _isPaymentInfo = false.obs;

  bool get isPaymentInfo => _isPaymentInfo.value;

  set isPaymentInfo(bool value) => _isPaymentInfo.value = value;

  final _selectedPaymentInfo = <String>[].obs;

  List<String> get selectedPaymentInfo => _selectedPaymentInfo.value;

  set selectedPaymentInfo(List<String> value) =>
      _selectedPaymentInfo.value = value;

  final _selectedPaymentMethodIds = <String>[].obs;

  List<String> get selectedPaymentMethodIds => _selectedPaymentMethodIds.value;

  set selectedPaymentMethodIds(List<String> value) =>
      _selectedPaymentMethodIds.value = value;

  final _isSelectedPaymentMethodCash = false.obs;

  bool get isSelectedPaymentMethodCash => _isSelectedPaymentMethodCash.value;

  set isSelectedPaymentMethodCash(bool value) =>
      _isSelectedPaymentMethodCash.value = value;

  final _selectedsupplierId = Rx<String?>(null);

  get selectedsupplierId => _selectedsupplierId.value;

  set selectedsupplierId(value) => _selectedsupplierId.value = value;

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

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _businessLogoPath = ''.obs;

  get businessLogoPath => _businessLogoPath.value;

  set businessLogoPath(value) => _businessLogoPath.value = value;

  final _purchaseOrderStatus = Rx<String?>(null);

  String? get purchaseOrderStatus => _purchaseOrderStatus.value;

  set purchaseOrderStatus(String? value) => _purchaseOrderStatus.value = value;

  // void editBusinessInfo() {
  //   selectedCountry = appController.selectedBusiness?.countryCode ?? 'IN';
  //   businessNameController.text = appController.selectedBusiness?.name ?? '';
  //   phoneNumberController.text =
  //       appController.selectedBusiness?.mobileNumber.toString() ?? '';
  //   emailController.text = appController.selectedBusiness?.email ?? '';
  //   websiteController.text = appController.selectedBusiness?.website ?? '';
  //   streetAddressController.text =
  //       appController.selectedBusiness?.address?.street ?? '';
  //   cityController.text = appController.selectedBusiness?.address?.city ?? '';
  //   stateController.text = appController.selectedBusiness?.address?.state ?? '';
  //   postalCodeController.text =
  //       appController.selectedBusiness?.address?.postalCode ?? '';
  //   countryController.text =
  //       appController.selectedBusiness?.address?.country ?? '';
  //   businessLogoPath = appController.selectedBusiness?.logo ?? '';
  //   Get.to(() => const EditPurchaseBusinessInfoPage());
  // }

  ScrollController scrollController = ScrollController();

  RxBool isCustomizeQty = true.obs;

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

  Future<void> pickPurchaseDate() async {
    DateTime? pickedDate = purchaseRecordDate ?? DateTime.now();
    pickedDate = await pickDate(initialDate: purchaseRecordDate);
    if (pickedDate != null) {
      purchaseRecordDate = pickedDate;
      purchaseDateController.text =
          DateFormat('yMMMMd').format(purchaseRecordDate!);
    }
    /*else {
      purchaseDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }*/
    update();
  }

  AllPurchaseRecord? purchaseRecord;

  StreamController<AllPurchaseRecord> streamController =
      StreamController<AllPurchaseRecord>();

  Stream<AllPurchaseRecord> get purchaseDataStream => streamController.stream;

  final _selectedCountry = ''.obs;

  String get selectedCountry => _selectedCountry.value;

  set selectedCountry(String value) => _selectedCountry.value = value;

  getAllPurchaseRecord() async {
    // try {
    AllPurchaseRecord res = await PurchaseRecordRepository.getAllPurchaseRecord(
        id: StorageService.getBusinessId());
    purchaseRecord = res;
    purchaseData = purchaseRecord?.data?.purchaseData ?? [];
    streamController.sink.add(res);
    update();
    // } on DioException catch (e) {
    //   log('GET ALL PURCHASE RECORD :: DIO EXCEPTION => $e');
    // } catch (e) {
    //   log('GET ALL PURCHASE RECORD :: ERROR => $e');
    // }
  }

  List<PurchaseData> purchaseData = [];

  searchPurcaseRecordList(String searchText, List<PurchaseData> data) {
    try {
      if (searchText.isEmpty) {
        purchaseData = data;
      } else {
        purchaseData = data
            .where((element) => element.supplier!.name!
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  Future<void> pickReceivedPaymentDate() async {
    receivedPaymentDate = await pickDate();
    if (receivedPaymentDate != null) {
      selectedPaymentDate =
          DateFormat('dd/MM/yyyy').format(receivedPaymentDate!);
    } else {
      selectedPaymentDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }
  }

  Future<void> pickDueDate() async {
    DateTime? pickedDate = dueDate ?? DateTime.now().add(7.days);
    pickedDate = await pickDate(
      initialDate: dueDate ?? DateTime.now().add(7.days),
      isDueDate: true,
    );
    if (pickedDate != null) {
      dueDate = pickedDate;
      dueDateController.text = DateFormat('yMMMMd').format(dueDate!);
    }
    /* else {
      dueDateController.text = DateFormat('yMMMMd').format(dueDate!);
    }*/
    update();
  }

  void removeDueDate() {
    dueDate = null;
    dueDateController.clear();
    update();
    log('$dueDate');
    log(dueDateController.text);
  }

  void onPressedEditPurchaseRecordNumber() {
    purchaseRecordNumber = purchaseRecordNumberController.text;
    invoiceNumber = invoiceNumberController.text;
    update();
    Get.back();
  }

  void onSavePressed(ProgressLoader pl) async {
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
          message:
              res?.data['message'] ?? 'Business details update successfully!');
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

  void filterSupplier() {
    final query = supplierNameController.text.toLowerCase();
    filteredSupplier = appController.businessSupplier.where((supplier) {
      final nameLower = supplier.name?.toLowerCase() ?? '';
      final numberLower = supplier.mobileNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();
  }

  void filterInvoices() {
    final query = invoiceNameController.text.toLowerCase();
    filteredInvoices = appController.businessInvoiceList.where((invoice) {
      final nameLower = invoice.invoiceNumber?.toLowerCase() ?? '';
      final numberLower = invoice.invoiceNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();
    update();
  }

  openPaymentMethod() async {
    await Get.bottomSheet(
      const PaymentMethodBottomsheetView(
        page: 'Purchase',
      ),
      isScrollControlled: true,
    );
  }

  onSelectReceivePaymentMethod(String value) {
    selectedPaymentMethod = value;
    Get.back();
  }

  Future<void> createSupplier(ProgressLoader pl) async {
    await pl.show();
    try {
      await SupplierRepository.createSupplier(
        data: {
          'business': StorageService.getBusinessId(),
          'name': supplierNameController.text,
          'email': emailController.text,
          'mobileNumber': phoneNumberController.text,
          'address': {
            'street': streetAddressController.text,
            'city': cityController.text,
            'state': stateController.text,
            'zip-code': postalCodeController.text,
            'country': countryController.text,
            'geo': {
              'lat': 'null',
              'long': 'null',
            }
          }
        },
      );
      await appController.getAllSupplierOfCurrentBusiness();
      await pl.hide();
      Get.back(closeOverlays: true);
      showSnackBar(title: 'Supplier', message: 'Supplier created successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Supplier :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Supplier :: ERROR => $e');
    }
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

  setProduct() async {
    await appController.getAllProductsOfCurrentBusiness('');
    if (selectedProducts.isEmpty) {
      for (var i = 0; i < appController.businessProducts.length; i++) {
        appController.businessProducts[i].selectedQuantity = 0;
      }

      for (var element in appController.collectionList) {
        if (element.product != null) {
          for (var products in element.product!) {
            products.selectedQuantity = 0;
          }
        }
      }
    } else {
      for (var i = 0; i < appController.businessProducts.length; i++) {
        for (var j = 0; j < selectedProducts.length; j++) {
          if (appController.businessProducts[i].id == selectedProducts[j].id) {
            appController.businessProducts[i].selectedQuantity =
                selectedProducts[j].selectedQuantity;
            selectedProducts[j].quantity =
                appController.businessProducts[i].quantity;
            selectedProducts[j] = appController.businessProducts[i];
          }
        }
      }

      for (var element in appController.collectionList) {
        for (var selectedProduct in selectedProducts) {
          for (var product in element.product!) {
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

  removeSelectedProduct(Product product) {
    selectedProducts.remove(product);
    calculationProductSubTotal();
    update();
  }

  calculationServiceSubTotal() {
    /// NEEL
    totalServiceSubTotal = 0.0;
    var purchasePrice = 0.0;
    for (var element in selectedServices) {
      //   if (element.purchasePriceWithTax == null) {
      //     purchasePrice = element.purchasePriceWithoutTax!.toDouble();
      //   } else {
      //     purchasePrice = element.purchasePriceWithTax!.toDouble();
      //   }
      totalServiceSubTotal += element.selectedQuantity! *
          num.parse(element.purchasePrice?.toString() ?? '0');
    }
    calculationGrandTotal();
    update();

    /// ORIGINAL
    // totalServiceSubTotal = 0.0;
    // var price = 0;
    // for (var element in selectedServices) {
    //   if (element.priceWithTax == null) {
    //     price = element.priceWithoutTax!;
    //   } else {
    //     price = element.priceWithTax!;
    //   }
    //   log('price :- $price');
    //   totalServiceSubTotal += element.selectedQuantity! * price;
    // }
    // calculationGrandTotal();
    // update();
  }

  calculationProductSubTotal() {
    totalProductSubTotal = 0.0;
    for (Product element in selectedProducts) {
      totalProductSubTotal += element.selectedQuantity! *
          num.parse(element.purchasePrice?.toString() ?? '0');
    }
    calculationGrandTotal();
    update();
  }

  calculationGrandTotal() {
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

  void onSavedDiscountAndChargesData() {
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
    Get.back();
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
      calculationGrandTotal();
    } else {
      calculateTotalDiscount(
        totalAmount,
        double.parse(discountController.text),
        double.parse(flatAmountController.text),
      );
    }
  }

  double calculateTotalDiscount(
      double price, double percentDiscount, double flatDiscount) {
    if (percentDiscount > 0 && flatDiscount > 0) {
      double percentDiscountAmount = price * (percentDiscount / 100);
      totalDiscount = percentDiscountAmount + flatDiscount;
    } else if (percentDiscount > 0) {
      totalDiscount = price * (percentDiscount / 100);
    } else if (flatDiscount > 0) {
      totalDiscount = flatDiscount;
    }
    calculationGrandTotal();
    return totalDiscount;
  }

  void setAllDiscountValue() {
    if (discountAndChargeValue.isEmpty) {
      Get.to(() => const PurchaseDiscountTaxAndChargePageView());
    } else {
      log('$discountAndChargeValue');
      chargeAmountController.text =
          discountAndChargeValue['chargeAmount'] ?? '';
      chargeItemNameController.text =
          discountAndChargeValue['chargeItem'] ?? '';
      discountController.text =
          discountAndChargeValue['discountAmount'].toString();
      flatAmountController.text = discountAndChargeValue['flatAmount'] ?? '';
      taxAmountPrController.text =
          discountAndChargeValue['taxAmount'].toString();
      taxLablController.text = discountAndChargeValue['taxLbl'].toString();
      allChargesList = List<Map<String, dynamic>>.from(
          discountAndChargeValue['allChargesList']);
      isAddCharges = discountAndChargeValue['isAddCharges'];
      isAddDiscount = discountAndChargeValue['isAddDiscount'];
      isAddTax = discountAndChargeValue['isAddTax'];
      totalDiscount =
          double.parse(discountAndChargeValue['discount'].toString());
      totalTax = discountAndChargeValue['tax'].toString();
      totalBalanceAmount =
          double.parse(discountAndChargeValue['totalBalanceAmount'].toString());
      totalCharges = double.parse(discountAndChargeValue['charges'].toString());
      grandTotal =
          double.parse(discountAndChargeValue['grandTotalAmount'].toString());
      totalAmount =
          double.parse(discountAndChargeValue['totalAmount'].toString());
      log('$allChargesList');
      Get.to(() => const PurchaseDiscountTaxAndChargePageView());
    }
  }

  onPressedTaxAddRemoveButton(String value, double totalAmount) {
    if (taxLablController.text.isEmpty) {
      showSnackBar(
          title: 'Tax',
          message: 'Please enter tax Label.',
          bgColor: AppColors.red);
    } else {
      if (taxAmountPrController.text.isEmpty) {
        showSnackBar(
            title: 'Tax',
            message: 'Please enter tax amount.',
            bgColor: AppColors.red);
      } else {
        if (value == 'add') {
          calculateTax(
              totalAmount, double.parse(taxAmountPrController.text), true);
        } else {
          calculateTax(
              totalAmount, double.parse(taxAmountPrController.text), false);
        }
      }
    }
  }

  onChnagedTaxAmountPr(String value) {
    if (value.isNotEmpty) {
      if (double.parse(value) >= 100) {
        taxAmountPrController.text = '100';
      }
    }
  }

  String calculateTax(double totalAmount, double rate, bool addTax) {
    if (addTax) {
      totalTax = (totalAmount * (rate / 100)).toString();
      calculationGrandTotal();
      return totalTax;
    } else {
      totalTax = ' -${(totalAmount * (rate / 100))}';
      calculationGrandTotal();
      return totalTax;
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
      if (totalCharges == 0.0) {
        totalCharges = double.parse(chargeAmountController.text);
      } else {
        totalCharges += double.parse(chargeAmountController.text);
      }
      calculationGrandTotal();
      appController.closeKeyboard();
      chargeItemNameController.text = '';
      chargeAmountController.text = '';
    }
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

  void onPressedBackOnReceivedPaymentView() {
    receivedAmountController.clear();
    receivedTranController.clear();
    receivedNoteController.clear();
    selectedPaymentDate = 'Select Date';
    selectedPaymentMethod = 'Select Payment Method';
    isReceivedPaymentEdit = false;
    selectedReceivedPaymentIndex = null;
    Get.back();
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

  Future<void> pick() async {
    receivedPaymentDate = await pickDate();
    if (receivedPaymentDate != null) {
      selectedPaymentDate =
          DateFormat('dd/MM/yyyy').format(receivedPaymentDate!);
    } else {
      selectedPaymentDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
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

  void onSaveReceivedPayment() {
    if (receivedAmountController.text.isEmpty) {
      showSnackBar(
          title: 'Received Payment',
          message: 'Please enter received amount.',
          bgColor: AppColors.red);
    } else if (selectedPaymentMethod == 'Select Payment Method' ||
        selectedPaymentMethod == '') {
      showSnackBar(
          title: 'Received Payment',
          message: 'Please select payment method.',
          bgColor: AppColors.red);
    } else if (selectedPaymentDate == 'Select Date' ||
        selectedPaymentDate == '') {
      showSnackBar(
          title: 'Received Payment',
          message: 'Please select payment date.',
          bgColor: AppColors.red);
    } else {
      allReceivedPaymentList.add({
        'receivedPaymentDate': selectedPaymentDate,
        'receivedAmount': receivedAmountController.text,
        'receivedPaymentMethod': selectedPaymentMethod,
        'ReceivedPaymentTranId': receivedTranController.text,
        'ReceivedPaymentNote': receivedNoteController.text,
        'receivedPaymentDateTime': receivedPaymentDate,
      });
      if (totalBalanceDue == 0.0) {
        totalBalanceDue = double.parse(receivedAmountController.text);
        totalBalanceAmount = grandTotal - totalBalanceDue;
      } else {
        totalBalanceDue += double.parse(receivedAmountController.text);
        totalBalanceAmount = grandTotal - totalBalanceDue;
      }

      discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;

      appController.closeKeyboard();
      receivedAmountController.clear();
      receivedTranController.clear();
      receivedNoteController.clear();
      selectedPaymentDate = 'Select Date';
      selectedPaymentMethod = 'Select Payment Method';
    }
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

  void editPurchaseRecordNumber() {
    Get.bottomSheet(
      const EditDeliveryNumberBottomPageView(),
      isScrollControlled: true,
    );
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
      totalBalanceAmount = grandTotal - totalBalanceDue;
      discountAndChargeValue['totalBalanceAmount'] = totalBalanceAmount;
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
    selectedPaymentDate = 'Select Date';
    selectedPaymentMethod = 'Select Payment Method';
    isReceivedPaymentEdit = false;
    selectedReceivedPaymentIndex = null;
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
          result[key] = value.toInt();
        } else {
          result[key] = value;
        }
      }
    });
    return result;
  }

  /// online pdf create

  // createPurchaseRecord(BuildContext context, ProgressLoader pl) async {
  //   await pl.show();
  //   try {
  //     List<Map<String, dynamic>> purchaseRecordProduct = [];
  //     for (var element in selectedProducts) {
  //       purchaseRecordProduct.add({
  //         'product': element.id.toString(),
  //         'quantity': element.selectedQuantity.toString(),
  //         'price': element.purchasePrice ?? 0,
  //       });
  //     }
  //
  //     Response res = await PurchaseRecordRepository.createPurchaseRecord(
  //       data: {
  //         'purchaseDate': purchaseRecordDate.toString(),
  //         if (dueDate != null) 'dueDate': dueDate.toString(),
  //         if (purchaseRecordNumber.isNotEmpty)
  //           'purchaseName': purchaseRecordNumber,
  //         if (selectedInvoiceId != null)
  //           'invoiceName': selectedInvoiceId.toString(),
  //         'business': StorageService.getBusinessId(),
  //         'supplier': selectedsupplierId,
  //         'productItems': jsonEncode(purchaseRecordProduct),
  //         'productSubTotal': totalProductSubTotal.toString(),
  //         if (addNoteEditingController.text.isNotEmpty)
  //           'note': addNoteEditingController.text,
  //         'subtotal': totalProductSubTotal.toString(),
  //         'total': totalProductSubTotal.toString(),
  //         'status': 'Not Clear',
  //       },
  //     );
  //     await getAllPurchaseRecord();
  //     GetSinglePurchaseModel purchaseOrder =
  //         await PurchaseRecordRepository.getPurchaseById(
  //       purchaseId: res.data['data']['_id'],
  //     );
  //
  //     onBackPressed();
  //     await pl.hide();
  //     showSnackBar(
  //       title: 'Purchase Order',
  //       message: 'Purchase Order Create Successfully',
  //     );
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) => CommonPreviewUpdateDeleteView(
  //           templateUrl: purchaseOrder.data?.templateUrl ?? '',
  //           pageType: 'Purchase',
  //           dueDate: purchaseOrder.data?.dueDate ?? DateTime.now(),
  //           typeNumber: purchaseOrder.data?.purchaseName ?? '',
  //           status: purchaseOrder.data?.status ?? 'Unpaid',
  //           clientName: purchaseOrder.data?.supplier?.name ?? '',
  //           totalAmount: purchaseOrder.data?.total.toString(),
  //           typesData: purchaseOrder.data,
  //           fromCreate: true,
  //         ),
  //       ),
  //     );
  //   } on DioException catch (e) {
  //     await pl.hide();
  //     log('CREATE PURCHASE ORDER == DIO EXCEPTION == ${e.response?.data['message']}');
  //     showSnackBar(
  //       title: 'Purchase Order',
  //       message: e.response?.data['message'] ?? 'Something went wrong.',
  //       bgColor: AppColors.red,
  //     );
  //   } catch (e) {
  //     await pl.hide();
  //     log('CREATE PURCHASE ORDER == ERROR == $e');
  //   }
  // }

  /// online pdf update

  // updatePurchaseRecord(String purchaseRecordId, ProgressLoader pl) async {
  //   try {
  //     await pl.show();
  //     if (purchaseOrderStatus?.toLowerCase() == 'draft') {
  //       List<Map<String, dynamic>> purchaseRecordProduct = [];
  //       for (var element in selectedProducts) {
  //         purchaseRecordProduct.add({
  //           'product': element.id.toString(),
  //           'quantity': element.selectedQuantity.toString(),
  //           'price': element.purchasePrice ?? 0,
  //         });
  //       }
  //       Response res = await PurchaseRecordRepository.updateDraftPurchase(
  //         purchaseId: purchaseRecordId,
  //         data: {
  //           'purchaseDate': purchaseRecordDate.toString(),
  //           'dueDate': dueDate ?? '',
  //           'invoiceNumber': invoiceNumber,
  //           'business': StorageService.getBusinessId(),
  //           'supplier': selectedsupplierId,
  //           'productItems': jsonEncode(purchaseRecordProduct),
  //           'productSubTotal': totalProductSubTotal.toString(),
  //           'note': addNoteEditingController.text,
  //           if (purchaseRecordNumber.isNotEmpty)
  //             'purchaseName': purchaseRecordNumber,
  //           if (selectedInvoiceId != null)
  //             'invoiceName': selectedInvoiceId.toString(),
  //           'subtotal': totalProductSubTotal.toString(),
  //           'total': totalProductSubTotal.toString(),
  //           'status': 'Not Clear',
  //         },
  //       );
  //
  //       await getAllPurchaseRecord();
  //       await pl.hide();
  //       onBackPressed();
  //       showSnackBar(
  //         title: 'Purchase Order',
  //         message: res.data['message'] ?? 'Purchase Order Update Successfully',
  //       );
  //     } else {
  //       List<Map<String, dynamic>> purchaseRecordProduct = [];
  //       for (var element in selectedProducts) {
  //         purchaseRecordProduct.add({
  //           'product': element.id.toString(),
  //           'quantity': element.selectedQuantity.toString(),
  //           'price': element.purchasePrice ?? 0,
  //         });
  //       }
  //       Response res = await PurchaseRecordRepository.updatePurchaseRecord(
  //         id: purchaseRecordId,
  //         data: {
  //           'purchaseDate': purchaseRecordDate.toString(),
  //           'dueDate': dueDate ?? '',
  //           'invoiceNumber': invoiceNumber,
  //           'business': StorageService.getBusinessId(),
  //           'supplier': selectedsupplierId,
  //           'productItems': jsonEncode(purchaseRecordProduct),
  //           'productSubTotal': totalProductSubTotal.toString(),
  //           'note': addNoteEditingController.text,
  //           if (purchaseRecordNumber.isNotEmpty)
  //             'purchaseName': purchaseRecordNumber,
  //           if (selectedInvoiceId != null)
  //             'invoiceName': selectedInvoiceId.toString(),
  //           'subtotal': totalProductSubTotal.toString(),
  //           'total': totalProductSubTotal.toString(),
  //           'status': purchaseOrderStatus,
  //         },
  //       );
  //
  //       await getAllPurchaseRecord();
  //       await pl.hide();
  //       onBackPressed();
  //       showSnackBar(
  //         title: 'Purchase Order',
  //         message: res.data['message'] ?? 'Purchase Order Update Successfully',
  //       );
  //     }
  //   } on DioException catch (e) {
  //     await pl.hide();
  //     log('UPDATE PURCHASE ORDER == DIO EXCEPTION == ${e.response?.data['message']}');
  //     showSnackBar(
  //       title: 'Purchase Order',
  //       message: e.response?.data['message'] ?? 'Something went wrong.',
  //       bgColor: AppColors.red,
  //     );
  //   } catch (e) {
  //     await pl.hide();
  //     log('UPDATE PURCHASE ORDER == ERROR == $e');
  //   }
  // }

  /// online pdf  preview

  // previewDraftPurchaseOrder(ProgressLoader pl) async {
  //   await pl.show();
  //   try {
  //     List<Map<String, dynamic>> purchaseRecordProduct = [];
  //     for (var element in selectedProducts) {
  //       purchaseRecordProduct.add({
  //         'product': element.id.toString(),
  //         'quantity': element.selectedQuantity.toString(),
  //         'price': element.purchasePrice,
  //       });
  //     }
  //     Map<String, dynamic> draftData = {
  //       if (purchaseRecordDate != null)
  //         'purchaseDate': purchaseRecordDate.toString(),
  //       if (dueDate != null) 'dueDate': dueDate.toString(),
  //       if (purchaseRecordNumber.isNotEmpty)
  //         'purchaseName': purchaseRecordNumber,
  //       if (selectedInvoiceId != null)
  //         'invoiceName': selectedInvoiceId.toString(),
  //       'business': StorageService.getBusinessId(),
  //       if (selectedsupplierId != null) 'supplier': selectedsupplierId,
  //       if (purchaseRecordProduct.isNotEmpty)
  //         'productItems': jsonEncode(purchaseRecordProduct),
  //       if (totalProductSubTotal != null)
  //         'productSubTotal': totalProductSubTotal.toString(),
  //       if (totalProductSubTotal != null)
  //         'subtotal': totalProductSubTotal.toString(),
  //       if (totalProductSubTotal != null)
  //         'total': totalProductSubTotal.toString(),
  //       if (addNoteEditingController.text.isNotEmpty)
  //         'note': addNoteEditingController.text,
  //     };
  //     final res = await CommonRepository.invoicePreview(
  //       data: draftData,
  //       apiEndPoint: ApiEndpoint.purchaseOrderPreview,
  //     );
  //     await pl.hide();
  //     if (res.data['imageUrl1'] != null) {
  //       Get.toNamed(Routes.PREVIEW_PAGE, arguments: res.data['imageUrl1']);
  //     } else {
  //       showSnackBar(
  //         title: 'Purchase Order',
  //         message: res.data['message'] ?? 'Preview page not found',
  //         bgColor: AppColors.red,
  //       );
  //     }
  //     await pl.hide();
  //   } on DioException catch (e) {
  //     await pl.hide();
  //     log('PREVIEW PURCHASE ORDER == DIO EXCEPTION == ${e.response}');
  //     showSnackBar(
  //       title: 'Purchase Order',
  //       message: e.response?.data['message'] ?? 'Something went wrong.',
  //       bgColor: AppColors.red,
  //     );
  //   } catch (e) {
  //     await pl.hide();
  //     log('PREVIEW PURCHASE ORDER == ERROR == $e');
  //   }
  // }

  int? receivedTemplateId;

  ///offline pdf create

  createPurchaseRecord(BuildContext context, ProgressLoader pl) async {
    if (supplierNameController.text.isEmpty) {
      Get.snackbar('Purchase Order', 'Please Enter supplier name');
    } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
      Get.snackbar('Purchase Order', 'Please Select product or service');
    } else if (selectedsupplierId == null) {
      Get.snackbar('Purchase Order', 'Please Select Valid supplier');
    } else {
      await pl.show();

      SupplierData? supplier;

      for (SupplierData element in appController.businessSupplier) {
        if (element.id == selectedsupplierId) {
          supplier = element;
        }
      }
      int length = (purchaseRecord?.data?.purchaseData?.length ?? 0) + 1;
      File? purchaseOrderFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateId ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          billType: 'Purchase Order',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          supplier: supplier ?? SupplierData(),
          items: selectedProducts,
          date: purchaseRecordDate ?? DateTime.now(),
          dueDate: dueDate ?? DateTime.now().add(7.days),
          number: purchaseRecordNumber.isNotEmpty
              ? purchaseRecordNumber
              : 'PON_MINT_$length',
          taxType: 'On Total',
          discountType: 'On Total',
          discountSubType: 'Flat',
          subTotalAmount: totalProductSubTotal,
          totalAmount: totalProductSubTotal,
          discountAmount: 0,
          totalTax: 0,
          amountDue: totalProductSubTotal,
          taxRate: 0,
          isOpen: true,
          note: addNoteEditingController.text,
        ),
      );

      try {
        Stream<List<int>>? stream;
        int? length;
        if (purchaseOrderFile?.path != null) {
          File file = File(purchaseOrderFile!.path);
          stream = file.openRead();
          length = await file.length();
        }
        List<Map<String, dynamic>> purchaseRecordProduct = [];
        for (var element in selectedProducts) {
          purchaseRecordProduct.add({
            'product': element.id.toString(),
            'quantity': element.selectedQuantity.toString(),
            'price': element.purchasePrice ?? 0,
          });
        }

        Response? res = await PurchaseRecordRepository.createPurchaseRecord(
          data: {
            'purchaseDate': purchaseRecordDate.toString(),
            if (dueDate != null) 'dueDate': dueDate.toString(),
            if (purchaseRecordNumber.isNotEmpty)
              'purchaseName': purchaseRecordNumber,
            if (selectedInvoiceId != null)
              'invoiceName': selectedInvoiceId.toString(),
            'business': StorageService.getBusinessId(),
            'supplier': selectedsupplierId,
            'productItems': jsonEncode(purchaseRecordProduct),
            'productSubTotal': totalProductSubTotal.toString(),
            if (addNoteEditingController.text.isNotEmpty)
              'note': addNoteEditingController.text,
            'subtotal': totalProductSubTotal.toString(),
            'total': totalProductSubTotal.toString(),
            'status': 'Not Clear',
            if (purchaseOrderFile?.path != null &&
                purchaseOrderFile!.path.isNotEmpty)
              'purchaseOrderUrl': MultipartFile(stream!, length!,
                  filename: 'purchaseOrder.pdf',
                  contentType: DioMediaType.parse('application/pdf')),
          },
        );
        await getAllPurchaseRecord();
        GetSinglePurchaseModel purchaseOrder =
            await PurchaseRecordRepository.getPurchaseById(
          purchaseId: res?.data['data']['_id'],
        );

        onBackPressed();
        await pl.hide();

        showSnackBar(
          title: 'Purchase Order',
          message: 'Purchase Order Create Successfully',
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CommonPreviewUpdateDeleteView(
              templateUrl: purchaseOrder.data?.templateUrl ?? '',
              invoiceUrl: purchaseOrder.data?.purchaseOrderUrl,
              pageType: 'Purchase',
              dueDate: purchaseOrder.data?.dueDate ?? DateTime.now(),
              typeNumber: purchaseOrder.data?.purchaseName ?? '',
              status: purchaseOrder.data?.status ?? 'Unpaid',
              clientName: purchaseOrder.data?.supplier?.name ?? '',
              totalAmount: purchaseOrder.data?.total.toString(),
              typesData: purchaseOrder.data,
              fromCreate: true,
              docFile: purchaseOrderFile,
            ),
          ),
        );
      } on DioException catch (e) {
        await pl.hide();
        log('CREATE PURCHASE ORDER == DIO EXCEPTION == ${e.response?.data['message']}');
        showSnackBar(
          title: 'Purchase Order',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      } catch (e) {
        await pl.hide();
        log('CREATE PURCHASE ORDER == ERROR == $e');
      }
    }
  }

  /// offline pdf update

  updatePurchaseRecord(String purchaseRecordId, ProgressLoader pl) async {
    try {
      await pl.show();

      SupplierData? supplier;

      for (SupplierData element in appController.businessSupplier) {
        if (element.id == selectedsupplierId) {
          supplier = element;
        }
      }

      File? purchaseOrderFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateId ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          billType: 'Purchase Order',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          supplier: supplier ?? SupplierData(),
          items: selectedProducts,
          date: purchaseRecordDate ?? DateTime.now(),
          dueDate: dueDate ?? DateTime.now().add(7.days),
          number: purchaseRecordNumber.isNotEmpty
              ? purchaseRecordNumber
              : 'Mint Invoice',
          taxType: 'On Total',
          discountType: 'On Total',
          discountSubType: 'Flat',
          subTotalAmount: totalProductSubTotal,
          totalAmount: totalProductSubTotal,
          discountAmount: 0,
          totalTax: 0,
          amountDue: totalProductSubTotal,
          taxRate: 0,
          isOpen: true,
          note: addNoteEditingController.text,
        ),
      );

      if (purchaseOrderStatus?.toLowerCase() == 'draft') {
        List<Map<String, dynamic>> purchaseRecordProduct = [];
        for (var element in selectedProducts) {
          purchaseRecordProduct.add({
            'product': element.id.toString(),
            'quantity': element.selectedQuantity.toString(),
            'price': element.purchasePrice ?? 0,
          });
        }
        await PurchaseRecordRepository.updateDraftPurchase(
          purchaseId: purchaseRecordId,
          data: {
            'purchaseDate': purchaseRecordDate.toString(),
            'dueDate': dueDate ?? '',
            'invoiceNumber': invoiceNumber,
            'business': StorageService.getBusinessId(),
            'supplier': selectedsupplierId,
            'productItems': jsonEncode(purchaseRecordProduct),
            'productSubTotal': totalProductSubTotal.toString(),
            'note': addNoteEditingController.text,
            if (purchaseRecordNumber.isNotEmpty)
              'purchaseName': purchaseRecordNumber,
            if (selectedInvoiceId != null)
              'invoiceName': selectedInvoiceId.toString(),
            'subtotal': totalProductSubTotal.toString(),
            'total': totalProductSubTotal.toString(),
            'status': 'Not Clear',
          },
        );
      } else {
        Stream<List<int>>? stream;
        int? length;
        if (purchaseOrderFile?.path != null) {
          File file = File(purchaseOrderFile!.path);
          stream = file.openRead();
          length = await file.length();
        }
        List<Map<String, dynamic>> purchaseRecordProduct = [];
        for (var element in selectedProducts) {
          purchaseRecordProduct.add({
            'product': element.id.toString(),
            'quantity': element.selectedQuantity.toString(),
            'price': element.purchasePrice ?? 0,
          });
        }
        Response? res = await PurchaseRecordRepository.updatePurchaseRecord(
          id: purchaseRecordId,
          data: {
            'purchaseDate': purchaseRecordDate.toString(),
            'dueDate': dueDate ?? '',
            'invoiceNumber': invoiceNumber,
            'business': StorageService.getBusinessId(),
            'supplier': selectedsupplierId,
            'productItems': jsonEncode(purchaseRecordProduct),
            'productSubTotal': totalProductSubTotal.toString(),
            'note': addNoteEditingController.text,
            if (purchaseRecordNumber.isNotEmpty)
              'purchaseName': purchaseRecordNumber,
            if (selectedInvoiceId != null)
              'invoiceName': selectedInvoiceId.toString(),
            'subtotal': totalProductSubTotal.toString(),
            'total': totalProductSubTotal.toString(),
            'status': purchaseOrderStatus,
            if (purchaseOrderFile?.path != null &&
                purchaseOrderFile!.path.isNotEmpty)
              'purchaseOrderUrl': MultipartFile(stream!, length!,
                  filename: 'purchaseOrder.pdf',
                  contentType: DioMediaType.parse('application/pdf')),
          },
        );

        await getAllPurchaseRecord();
        await pl.hide();
        onBackPressed();
        showSnackBar(
          title: 'Purchase Order',
          message: res?.data['message'] ?? 'Purchase Order Update Successfully',
        );
      }
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE PURCHASE ORDER == DIO EXCEPTION == ${e.response?.data['message']}');
      if (e.response?.statusCode == 403) {
        showGuestAlertDailoge();
      } else {
        showSnackBar(
          title: 'Purchase Order',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      }
    } catch (e) {
      await pl.hide();
      log('UPDATE PURCHASE ORDER == ERROR == $e');
    }
  }

  /// offline pdf preview
  previewDraftPurchaseOrder(ProgressLoader pl) async {
    if (selectedProducts.isEmpty && selectedServices.isEmpty) {
      Get.snackbar('Purchase Order', 'Please Select product or service');
    } else {
      await pl.show();

      SupplierData? supplier;

      for (SupplierData element in appController.businessSupplier) {
        if (element.id == selectedsupplierId) {
          supplier = element;
        }
      }
      int length = (purchaseRecord?.data?.purchaseData?.length ?? 0) + 1;
      File? purchaseOrderFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateId ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          billType: 'Purchase Order',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          supplier: supplier ?? SupplierData(),
          items: selectedProducts,
          date: purchaseRecordDate ?? DateTime.now(),
          dueDate: dueDate ?? DateTime.now().add(7.days),
          number: purchaseRecordNumber.isNotEmpty
              ? purchaseRecordNumber
              : 'PON_MINT_$length',
          taxType: 'On Total',
          discountType: 'On Total',
          discountSubType: 'Flat',
          subTotalAmount: totalProductSubTotal,
          totalAmount: totalProductSubTotal,
          discountAmount: 0,
          totalTax: 0,
          amountDue: totalProductSubTotal,
          taxRate: 0,
          isOpen: true,
          note: addNoteEditingController.text,
        ),
      );

      await pl.hide();

      Get.to(() => PreviewPageView(
            docFile: purchaseOrderFile,
          ));
    }
  }

  setAllCreatePurchaseData(PurchaseData? argData, ProgressLoader pl) async {
    await pl.show();
    if (argData != null) {
      if (argData.productItems != null) {
        for (purchase.ProductItem element in argData.productItems!) {
          selectedProducts.add(
            Product(
              id: element.productId,
              title: element.product,
              selectedQuantity: int.parse(element.quantity ?? '0'),
              purchasePrice:
                  num.parse(element.price?.toString() ?? '0').toInt(),
            ),
          );
        }
        await setProduct();
      }
      dueDate =
          argData.dueDate /*?? DateTime.now().add(const Duration(days: 7))*/;
      if (dueDate != null) {
        dueDateController.text =
            DateFormat('yMMMMd').format(argData.dueDate ?? DateTime.now());
      } else {
        dueDateController.clear();
      }
      purchaseRecordNumber = argData.purchaseName ?? '';
      purchaseRecordNumberController.text = argData.purchaseName ?? '';
      supplierNameController.text = argData.supplier?.name ?? '';
      selectedsupplierId = argData.supplier?.id ?? '';
      issupplierSelected = true;
      totalProductSubTotal = double.parse(argData.productSubTotal ?? '0.0');
      addNoteEditingController.text = argData.note ?? '';
      purchaseOrderStatus = argData.status ?? '';
      calculationProductSubTotal();
      calculationGrandTotal();
    }
    await pl.hide();
  }

  setDataFromEstimate(EstimateData? estData, ProgressLoader pl) async {
    if (estData != null) {
      await pl.show();
      EstimateData estimateData = estData;
      for (var element in estimateData.productItems ?? []) {
        selectedProducts.add(
          Product(
            id: element.productId,
            title: element.product,
            selectedQuantity: int.parse('${element.quantity ?? 0}'),
            purchasePrice: double.parse('${element.price ?? 0}').toInt(),
          ),
        );
      }
      await setProduct();
      dueDate = estimateData.dueDate ?? DateTime.now();
      dueDateController.text =
          DateFormat('yMMMMd').format(dueDate ?? DateTime.now());
      purchaseRecordNumber = estimateData.estimateNumber ?? '';
      purchaseRecordNumberController.text = purchaseRecordNumber;
      /*totalProductSubTotal =
          double.parse('${estimateData.productSubTotal ?? 0}');*/
      addNoteEditingController.text = estimateData.note ?? '';
      await calculationProductSubTotal();
      // calculationGrandTotal();
      await pl.hide();
      Get.to(() => const PurchaseRecordCreateView());
    }
  }

  createDuplicatePurchaseRecord(ProgressLoader pl,
      {PurchaseData? purchaseData, bool isAllData = false}) async {
    try {
      await pl.show();
      await PurchaseRecordRepository.createDuplicatePurchaseOrder(
        businessId: appController.selectedBusiness?.id ?? '',
        purchaseOrderId: purchaseData!.id!,
      );
      await getAllPurchaseRecord();
      await pl.hide();
      if (isAllData) {
        Get.back();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find<HomePageController>();
          await homeController.getAllDashboardData(canUpdateController: true);
        }
      }
      if (Get.isRegistered<HomePageController>()) {
        HomePageController homeController = Get.find();
        if (homeController.selectedDashboardTab == DashboardTab.invoice) {
          homeController.getAllDashboardData(canUpdateController: true);
        }
      }
      appController.showToast('Purchase record created successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DUPLICATE PURCHASE ORDER == DIO EXCEPTION == ${e.response?.data['message']}');
      showSnackBar(
        title: 'Purchase Order',
        message: '${e.response?.data['message'] ?? 'Something went wrong'}',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE PURCHASE Order == ERROR == $e');
    }
  }

  onBackPressed() {
    purchaseRecordNumber = '';
    invoiceNameController.clear();
    invoiceNumberController.clear();
    selectedInvoiceId = null;
    isInvoiceSelected = false;
    purchaseRecordNumberController.clear();
    issupplierSelected = false;
    supplierNameController.clear();
    selectedsupplierId = null;
    selectedProducts.clear();
    selectedServices.clear();
    addNoteEditingController.clear();
    allReceivedPaymentList.clear();
    totalBalanceDue = 0.0;
    receivedAmountController.clear();
    receivedTranController.clear();
    receivedNoteController.clear();
    selectedPaymentDate = 'Select Date';
    selectedPaymentMethod = 'Select Payment Method';
    isReceivedPaymentEdit = false;
    selectedReceivedPaymentIndex = null;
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
    discountAndChargeValue = {};
    totalProductSubTotal = 0.0;
    totalServiceSubTotal = 0.0;
    purchaseOrderStatus = null;
    Get.back();
  }

  onLongPressPurchaseOrder(PurchaseData data) {
    Get.bottomSheet(
      PurchaseRecordActionSheet(
        data: data,
      ),
      isScrollControlled: true,
    );
  }

  // var argData = Get.arguments != null ? Get.arguments[0] : null;
  bool? convertFromEstimate = Get.arguments != null ? Get.arguments[1] : false;

  @override
  void onInit() async {
    FirebaseEvents.setFirebaseEvent('create_purchase_order_screen', {});
    await getAllPurchaseRecord();
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    // purchaseDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    // dueDateController.text =
    //     DateFormat('yMMMMd').format(DateTime.now().add(7.days));
    // purchaseRecordDate = DateTime.now();
    // dueDate = DateTime.now().add(7.days);
    // filteredSupplier = appController.SupplierData;

    /// ORIGINAL
    // if (argData != null || convertFromEstimate != null) {
    //   convertFromEstimate == false
    //       ? setAllCreatePurchaseData(null)
    //       : setDataFromEstimate();
    // }

    /// NEEL
    // await appController.getAllSupplierOfCurrentBusiness();

    supplierNameController.addListener(filterSupplier);
    invoiceNameController.addListener(filterInvoices);

    super.onInit();
  }

  @override
  void onClose() {
    supplierNameController.removeListener(filterSupplier);
    invoiceNameController.removeListener(filterInvoices);
    super.onClose();
  }

  saveDraftPurchaseOrder(ProgressLoader pl) async {
    Get.back();
    await pl.show();
    try {
      List<Map<String, dynamic>> purchaseRecordProduct = [];
      for (var element in selectedProducts) {
        purchaseRecordProduct.add({
          'product': element.id.toString(),
          'quantity': element.selectedQuantity.toString(),
          'price': element.purchasePrice ?? 0,
        });
      }
      Map<String, dynamic> draftData = {
        if (purchaseRecordDate != null)
          'purchaseDate': purchaseRecordDate.toString(),
        if (dueDate != null) 'dueDate': dueDate.toString(),
        if (purchaseRecordNumber.isNotEmpty)
          'purchaseName': purchaseRecordNumber,
        if (selectedInvoiceId != null)
          'invoiceName': selectedInvoiceId.toString(),
        'business': StorageService.getBusinessId(),
        if (selectedsupplierId != null) 'supplier': selectedsupplierId,
        if (purchaseRecordProduct.isNotEmpty)
          'productItems': jsonEncode(purchaseRecordProduct),
        if (totalProductSubTotal != null)
          'productSubTotal': totalProductSubTotal.toString(),
        if (totalProductSubTotal != null)
          'subtotal': totalProductSubTotal.toString(),
        if (totalProductSubTotal != null)
          'total': totalProductSubTotal.toString(),
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
        'status': 'Draft'
      };
      Response? res =
          await PurchaseRecordRepository.createDraftPurchase(data: draftData);
      await getAllPurchaseRecord();
      await pl.hide();
      onBackPressed();
      showSnackBar(
        title: 'Purchase Order',
        message: res?.data['message'] ?? 'Draft saved successfully!',
      );
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE DRAFT PURCHASE ORDER == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Purchase Order',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE DRAFT PURCHASE ORDER == ERROR == $e');
    }
  }

  updateDraftPurchaseOrder(ProgressLoader pl, String id) async {
    await pl.show();
    List<Map<String, dynamic>> purchaseRecordProduct = [];
    for (var element in selectedProducts) {
      purchaseRecordProduct.add({
        'product': element.id.toString(),
        'quantity': element.selectedQuantity.toString(),
        'price': element.purchasePrice,
      });
    }
    Map<String, dynamic> draftData = {
      if (purchaseRecordDate != null)
        'purchaseDate': purchaseRecordDate.toString(),
      if (dueDate != null) 'dueDate': dueDate.toString(),
      if (purchaseRecordNumber.isNotEmpty) 'purchaseName': purchaseRecordNumber,
      if (selectedInvoiceId != null)
        'invoiceName': selectedInvoiceId.toString(),
      'business': StorageService.getBusinessId(),
      if (selectedsupplierId != null) 'supplier': selectedsupplierId,
      if (purchaseRecordProduct.isNotEmpty)
        'productItems': jsonEncode(purchaseRecordProduct),
      if (totalProductSubTotal != null)
        'productSubTotal': totalProductSubTotal.toString(),
      if (totalProductSubTotal != null)
        'subtotal': totalProductSubTotal.toString(),
      if (totalProductSubTotal != null)
        'total': totalProductSubTotal.toString(),
      if (addNoteEditingController.text.isNotEmpty)
        'note': addNoteEditingController.text,
      'status': 'draft',
    };
    log('CREATE DRAFT PURCHASE RECORD - $draftData');
    await PurchaseRecordRepository.updateDraftPurchase(
        purchaseId: id, data: draftData);
    await getAllPurchaseRecord();
    await pl.hide();
    onBackPressed();
    update();
    Get.back();
    showSnackBar(
        title: 'Purchase Order',
        message: 'Purchase Order create successfully!');
  }

  showDraftBottomsheet(
      ProgressLoader pl, /*String id,*/ BuildContext context) async {
    if (purchaseOrderStatus == null || convertFromEstimate == true) {
      if (purchaseRecordNumber.isEmpty &&
          supplierNameController.text.isEmpty &&
          (selectedProducts.isEmpty && selectedServices.isEmpty) &&
          selectedsupplierId == null) {
        await adService.showInterAds(() {
          Get.back();
        }, AdsLabel.purchaseOrderIntrestitial);
      } else {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            contentPadding: EdgeInsets.zero,
            titlePadding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(0.r))),
            content: CommonDraftBottomSheet(onClose: () {
              Get.back();
            }, onDiscard: () {
              onBackPressed();
              update();
              Get.back();
            }, onDraft: () async {
              await adService.showInterAds(() async {
                await saveDraftPurchaseOrder(pl);
              }, AdsLabel.purchaseOrderIntrestitial);
            }),
          ),
        );
      }
    } else {
      await adService.showInterAds(() {
        Get.back();
      }, AdsLabel.purchaseOrderIntrestitial);
    }
  }

  deletePurchaseOrder(ProgressLoader pl,
      {required String id, bool isAllData = false}) async {
    Get.back();
    await pl.show();
    try {
      Response? res = await PurchaseRecordRepository.deletePurchaseRecord(
          purchaseRecordId: id);
      await getAllPurchaseRecord();
      await pl.hide();
      if (isAllData) {
        Get.back();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find();
          await homeController.getAllDashboardData(canUpdateController: true);
        }
      }
      if (Get.isRegistered<HomePageController>()) {
        HomePageController homeController = Get.find();
        if (homeController.selectedDashboardTab == DashboardTab.invoice) {
          homeController.getAllDashboardData(canUpdateController: true);
        }
      }
      appController.showToast(
          res?.data['message'] ?? 'Purchase Order Deleted Successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE PURCHASE ORDER == DIO Exception == ${e.response?.data['message']}');
      showSnackBar(
        title: 'Purchase Order',
        message: e.response?.data['message'] ?? 'Something went wrong',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('DELETE PURCHASE ORDER == ERROR == $e');
    }
  }

  deleteDraftPurchaseOrder(ProgressLoader pl, {required String id}) async {
    Get.back();
    await pl.show();
    try {
      Response? res = await PurchaseRecordRepository.deleteDraftPurchaseRecord(
          purchaseRecordId: id);
      await getAllPurchaseRecord();
      await pl.hide();
      appController.showToast('Purchase Order deleted successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('PURCHASE ORDER DELETE == DIO Exception == ${e.response}');
      showSnackBar(
        title: 'Purchase Order',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('PURCHASE ORDER DELETE == ERROR == $e');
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
              page: 'Purchase',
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
        page: 'Purchase',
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
    } else if (type == 'Supplier' && selectedsupplierId == null) {
      return 'Select valid supplier';
    } else if (type == 'Product' && selectedProducts.isEmpty) {
      return 'Product is Required';
    }
    return null;
  }

  showSupplierSheet() {
    Get.bottomSheet(
      const CommonSupplierSelectionSheet(page: 'PurchaseOrder'),
      isScrollControlled: true,
    );
  }

  void onProductsReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    Product product = selectedProducts.removeAt(oldIndex);
    selectedProducts.insert(newIndex, product);
    update();
  }
}
