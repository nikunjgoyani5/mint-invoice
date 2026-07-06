import 'dart:convert';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../utils/firebase_events.dart';

import '../../../data/models/purchase_list_model.dart';
import '../../../data/models/request/add_invoice_request)model.dart';
import '../../../data/models/supplier_model.dart';
import '../../../data/repositories/purchase_list_repository.dart';
import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../theme/common_widget/common_draft_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/common_supplier_selection_sheet.dart';
import '../../product_list_page/views/batch/create_batch_view.dart';
import '../../product_list_page/views/batch_bottomsheet.dart';
import '../../product_list_page/views/product_quantity_sheet.dart';
import '../../purchase_list_page/controllers/purchase_list_page_controller.dart';
import '../views/create_purchase_list_page_view.dart';

class CreatePurchaseListPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController supplierNameController = TextEditingController();
  TextEditingController purchaseOrderDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));
  TextEditingController validityDateController = TextEditingController(
      text: DateFormat('yMMMMd')
          .format(DateTime.now().add(const Duration(days: 6))));
  TextEditingController purchaseListNumberController = TextEditingController();
  TextEditingController chargeAmountController = TextEditingController();
  TextEditingController chargeItemNameController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController flatAmountController = TextEditingController();
  TextEditingController taxAmountPrController = TextEditingController();
  TextEditingController taxLablController = TextEditingController();
  TextEditingController addNoteEditingController = TextEditingController();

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

  final _purchaseListNumber = ''.obs;

  String get purchaseListNumber => _purchaseListNumber.value;

  set purchaseListNumber(String value) => _purchaseListNumber.value = value;

  final _purchaseListDate = DateTime.now().obs;

  DateTime? get purchaseListDate => _purchaseListDate.value;

  set purchaseListDate(DateTime? value) => _purchaseListDate.value = value!;

  final _validityDate = DateTime.now().add(const Duration(days: 6)).obs;

  DateTime? get validityDate => _validityDate.value;

  set validityDate(DateTime? value) => _validityDate.value = value!;

  final _isSupplierSelected = false.obs;

  bool get isSupplierSelected => _isSupplierSelected.value;

  set isSupplierSelected(bool value) => _isSupplierSelected.value = value;

  final _selectedSupplierId = Rx<String?>(null);

  get selectedSupplierId => _selectedSupplierId.value;

  set selectedSupplierId(value) => _selectedSupplierId.value = value;

  final _filteredSupplier = <SupplierData>[].obs;

  List<SupplierData> get filteredSupplier => _filteredSupplier.value;

  set filteredSupplier(List<SupplierData> value) =>
      _filteredSupplier.value = value;

  final _isOpenProduct = true.obs;

  bool get isOpenProduct => _isOpenProduct.value;

  set isOpenProduct(bool value) => _isOpenProduct.value = value;

  final _selectedProducts = <Product>[].obs;

  List<Product> get selectedProducts => _selectedProducts;

  set selectedProducts(List<Product> value) => _selectedProducts.value = value;

  final _totalProductSubTotal = 0.0.obs;

  get totalProductSubTotal => _totalProductSubTotal.value;

  set totalProductSubTotal(value) => _totalProductSubTotal.value = value;

  final _grandTotal = 0.0.obs;

  get grandTotal => _grandTotal.value;

  set grandTotal(value) => _grandTotal.value = value;

  final _totalServiceSubTotal = 0.0.obs;

  get totalServiceSubTotal => _totalServiceSubTotal.value;

  set totalServiceSubTotal(value) => _totalServiceSubTotal.value = value;

  final _totalDiscount = 0.0.obs;

  get totalDiscount => _totalDiscount.value;

  set totalDiscount(value) => _totalDiscount.value = value;

  final _totalCharges = 0.00.obs;

  get totalCharges => _totalCharges.value;

  set totalCharges(value) => _totalCharges.value = value;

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

  final _selectedServices = <ServiceData>[].obs;

  List<ServiceData> get selectedServices => _selectedServices.value;

  set selectedServices(List<ServiceData> value) =>
      _selectedServices.value = value;

  final _allChargesList = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get allChargesList => _allChargesList;

  set allChargesList(List<Map<String, dynamic>> value) =>
      _allChargesList.value = value;

  final _isAddCharges = false.obs;

  bool get isAddCharges => _isAddCharges.value;

  set isAddCharges(bool value) => _isAddCharges.value = value;

  final _isAddDiscount = false.obs;

  bool get isAddDiscount => _isAddDiscount.value;

  set isAddDiscount(bool value) => _isAddDiscount.value = value;

  final _isAddTax = false.obs;

  bool get isAddTax => _isAddTax.value;

  set isAddTax(bool value) => _isAddTax.value = value;

  final _totalAmount = 0.0.obs;

  get totalAmount => _totalAmount.value;

  set totalAmount(value) => _totalAmount.value = value;

  final _isStatusOpen = true.obs;

  bool get isStatusOpen => _isStatusOpen.value;

  set isStatusOpen(bool value) => _isStatusOpen.value = value;

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  PurchaseListData? argData = Get.arguments;

  // var argData = Get.arguments;

  PurchaseListPageController purchaseListPageController = Get.find();
  ScrollController scrollController = ScrollController();

  toggleSwitch() {
    isStatusOpen = !isStatusOpen;
    update();
  }

  void editDebitNoteNumber() {
    Get.bottomSheet(
      const EditPurchaseListNumberBottomsheetView(),
      isScrollControlled: true,
    );
  }

  Future<DateTime?> pickDate({DateTime? initialDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(3650.days),
    );
  }

  Future<void> pickPurchaseOrderDate() async {
    DateTime? pickedDate = purchaseListDate ?? DateTime.now();
    pickedDate =
        await pickDate(initialDate: purchaseListDate ?? DateTime.now());
    if (pickedDate != null) {
      purchaseListDate = pickedDate;
      purchaseOrderDateController.text =
          DateFormat('yMMMMd').format(purchaseListDate!);
    }
    update();
  }

  Future<void> pickValidityDate() async {
    DateTime? pickedDate = validityDate ?? DateTime.now().add(6.days);
    pickedDate =
        await pickDate(initialDate: validityDate ?? DateTime.now().add(6.days));
    if (pickedDate != null) {
      validityDate = pickedDate;
      validityDateController.text = DateFormat('yMMMMd').format(validityDate!);
    }
    update();
  }

  onPressPurchaseList() {
    purchaseListNumber = purchaseListNumberController.text;
    update();
    Get.back();
  }

  void filterSuppliers() {
    final query = supplierNameController.text.toLowerCase();
    filteredSupplier = appController.businessSupplier.where((supplier) {
      final nameLower = supplier.name?.toLowerCase() ?? '';
      final numberLower = supplier.mobileNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();
    update();
  }

  setProduct() async {
    await appController.getAllProductsOfCurrentBusiness('');
    if (selectedProducts.isEmpty) {
      for (int i = 0; i < appController.businessProducts.length; i++) {
        appController.businessProducts[i].selectedQuantity = 0;
      }

      for (ProductCollectionViewModel element in appController.collectionList) {
        if (element.product != null) {
          for (Product products in element.product ?? []) {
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

  removeSelectedProduct(Product product) {
    selectedProducts.remove(product);
    calculationProductSubTotal();
    update();
  }

  calculationProductSubTotal() {
    totalProductSubTotal = 0.0;
    num purchasePrice = 0.0;
    for (Product element in selectedProducts) {
      totalProductSubTotal += element.selectedQuantity! *
          double.parse(element.purchasePrice!.toString());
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

  calculationServiceSubTotal() {
    totalServiceSubTotal = 0.0;
    double purchasePrice = 0.0;
    for (ServiceData element in selectedServices) {
      totalServiceSubTotal += element.selectedQuantity! *
          num.parse(element.purchasePrice?.toString() ?? '0');
    }
    calculationGrandTotal();
    update();
  }

  removeSelectedService(ServiceData service) {
    selectedServices.remove(service);
    calculationServiceSubTotal();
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
    double price,
    double percentDiscount,
    double flatDiscount,
  ) {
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

  void onPressedMoreCharges() {
    if (chargeItemNameController.text.isEmpty) {
      showSnackBar(
          title: 'Charges',
          message: 'Please enter charges item name',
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

  void setAllDiscountValue() {
    if (discountAndChargeValue.isEmpty) {
      Get.to(() => const PurchaseListDiscountChargesView());
    } else {
      chargeAmountController.text =
          discountAndChargeValue['chargeAmount'] ?? '';
      chargeItemNameController.text =
          discountAndChargeValue['chargeItem'] ?? '';
      discountController.text =
          discountAndChargeValue['discountAmount'].toString();
      flatAmountController.text =
          discountAndChargeValue['flatAmount'].toString();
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
      Get.to(() => const PurchaseListDiscountChargesView());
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
          result[key] = value.toInt();
        } else {
          result[key] = value;
        }
      }
    });
    return result;
  }

  void onPressedSavePurchaseList(ProgressLoader pl) async {
    if (selectedSupplierId == null) {
      showSnackBar(
          title: 'Purchase List',
          message: 'Please select supplier',
          bgColor: AppColors.red);
    } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
      showSnackBar(
          title: 'Purchase List',
          message: 'Please select products or service',
          bgColor: AppColors.red);
    } else {
      await pl.show();

      List<AddInvoiceProduct> product = [];
      for (int i = 0; i < selectedProducts.length; i++) {
        product.add(
          AddInvoiceProduct(
            product: selectedProducts[i].id!,
            quantity: selectedProducts[i].selectedQuantity.toString(),
            price: selectedProducts[i].purchasePrice?.toString() ?? '0',
          ),
        );
      }

      try {
        Response? res = await PurchaseListRepository.createPurchaseList(
          business: appController.selectedBusiness?.id,
          purchaseOrderDate: DateFormat('yMMMMd').format(purchaseListDate!),
          purchaseListNumber:
              purchaseListNumber.isNotEmpty ? purchaseListNumber : null,
          supplier: selectedSupplierId,
          productItems: jsonEncode(product),
          productSubTotal: totalProductSubTotal.toString(),
          note: addNoteEditingController.text.isEmpty
              ? null
              : addNoteEditingController.text,
          subtotal: totalProductSubTotal.toString(),
          total: totalProductSubTotal.toString(),
          status: isStatusOpen ? 'Close' : 'Open',
        );
        await purchaseListPageController.getAllPurchaseList();
        await pl.hide();
        Get.back();
        showSnackBar(
          title: 'Purchase List',
          message: res?.data['message'] ?? 'Purchase List create successfully!',
        );
      } on DioException catch (e) {
        await pl.hide();
        if (e.response?.statusCode == 403) {
          showGuestAlertDailoge();
        } else {
          showSnackBar(
              title: 'Purchase List',
              message: e.response?.data['message'] ?? 'Something went wrong.',
              bgColor: AppColors.red);
        }
      } catch (e) {
        await pl.hide();
        log(e.toString());
      }
    }
  }

  setAllPurchaseData(ProgressLoader pl) async {
    if (argData != null) {
      await pl.show();
      for (var element in argData?.productItems ?? []) {
        selectedProducts.add(
          Product(
            id: element.productId,
            title: element.product,
            selectedQuantity: int.parse(element.quantity ?? 0),
            purchasePrice: double.parse(element.price ?? '0.0'),
          ),
        );
      }
      await setProduct();
      purchaseListDate = argData?.purchaseOrderDate ?? DateTime.now();
      purchaseOrderDateController.text =
          DateFormat('yMMMMd').format(purchaseListDate ?? DateTime.now());
      purchaseListNumber = argData?.purchaseListNumber ?? '';
      purchaseListNumberController.text = purchaseListNumber;
      supplierNameController.text = argData?.supplier?.name ?? '';
      selectedSupplierId = argData?.supplier?.id ?? '';
      isSupplierSelected = true;
      totalProductSubTotal = argData?.productSubTotal != null
          ? double.parse('${argData?.productSubTotal ?? 0}')
          : 0.0;
      addNoteEditingController.text = argData?.note ?? '';
      purchaseListStatus = argData?.status ?? '';
      isStatusOpen = purchaseListStatus == 'Close' ? true : false;
      await pl.hide();
      update();
    }
  }

  updatePurchaseList(ProgressLoader pl) async {
    if (selectedSupplierId == null) {
      showSnackBar(
          title: 'Purchase List',
          message: 'Please select supplier',
          bgColor: AppColors.red);
    } else if (selectedProducts.isEmpty && selectedServices.isEmpty) {
      showSnackBar(
          title: 'Purchase List',
          message: 'Please select products or services',
          bgColor: AppColors.red);
    } else {
      await pl.show();
      try {
        List<AddInvoiceProduct> product = [];
        for (int i = 0; i < selectedProducts.length; i++) {
          product.add(
            AddInvoiceProduct(
              product: selectedProducts[i].id!,
              quantity: selectedProducts[i].selectedQuantity.toString(),
              price: selectedProducts[i].purchasePrice?.toString() ?? '0',
            ),
          );
        }

        Response? res = await PurchaseListRepository.updatePurchaseList(
          purchaseListID: argData?.id,
          businessDetail: appController.selectedBusiness?.id,
          purchaseOrderDate: DateFormat('yMMMMd').format(purchaseListDate!),
          purchaseListNumber:
              purchaseListNumber.isNotEmpty ? purchaseListNumber : null,
          supplier: selectedSupplierId,
          productItems: jsonEncode(product),
          productSubTotal: totalProductSubTotal.toString(),
          subtotal: totalProductSubTotal.toString(),
          total: totalProductSubTotal.toString(),
          note: addNoteEditingController.text,
          status: isStatusOpen ? 'Close' : 'Open',
        );
        await purchaseListPageController.getAllPurchaseList();
        await pl.hide();
        Get.back();
        showSnackBar(
          title: 'Purchase List',
          message: res?.data['message'] ?? 'Purchase List update successfully!',
        );
      } on DioException catch (e) {
        await pl.hide();
        log('UPDATE PURCHASE LIST == DIO EXCEPTION == ${e.response}');
      } catch (e) {
        await pl.hide();
        log('UPDATE PURCHASE LIST == ERROR == $e');
      }
    }
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('create_purchase_list_screen', {});

    filteredSupplier = appController.businessSupplier;
    supplierNameController.addListener(filterSuppliers);
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  @override
  void onClose() {
    supplierNameController.removeListener(filterSuppliers);
    super.onClose();
  }

  final _purchaseListStatus = Rx<String?>(null);

  String? get purchaseListStatus => _purchaseListStatus.value;

  set purchaseListStatus(String? value) => _purchaseListStatus.value = value;

  saveDraftPurchaseList(ProgressLoader pl) async {
    await pl.show();
    try {
      List<AddInvoiceProduct> product = [];
      for (int i = 0; i < selectedProducts.length; i++) {
        product.add(
          AddInvoiceProduct(
            product: selectedProducts[i].id!,
            quantity: selectedProducts[i].selectedQuantity.toString(),
            price: selectedProducts[i].purchasePrice?.toString() ?? '0',
          ),
        );
      }
      Map<String, dynamic> draftData = {
        'business': StorageService.getBusinessId(),
        if (purchaseListDate != null)
          'purchaseOrderDate': DateFormat('yMMMMd').format(purchaseListDate!),
        if (purchaseListNumber.isNotEmpty)
          'purchaseListNumber': purchaseListNumber,
        if (selectedSupplierId != null) 'supplier': selectedSupplierId,
        if (product.isNotEmpty) 'productItems': jsonEncode(product),
        if (product.isNotEmpty)
          'productSubTotal': totalProductSubTotal.toString(),
        if (product.isNotEmpty) 'subtotal': totalProductSubTotal.toString(),
        if (product.isNotEmpty) 'total': totalProductSubTotal.toString(),
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
        'status': 'Draft',
      };
      Response? res =
          await PurchaseListRepository.createDraftPurchaseList(data: draftData);
      await purchaseListPageController.getAllPurchaseList();
      await pl.hide();
      Get.back();
      showSnackBar(
        title: 'Purchase List',
        message: res?.data['message'] ?? 'Draft saved successfully!',
      );
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE DRAFT PURCHASE LIST == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Purchase List',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE DRAFT PURCHASE LIST == ERROR == $e');
    }
  }

  updateDraftPurchaseList(ProgressLoader pl) async {
    await pl.show();
    try {
      List<AddInvoiceProduct> product = [];
      for (int i = 0; i < selectedProducts.length; i++) {
        product.add(
          AddInvoiceProduct(
            product: selectedProducts[i].id!,
            quantity: selectedProducts[i].selectedQuantity.toString(),
            price: selectedProducts[i].purchasePrice?.toString() ?? '0',
          ),
        );
      }
      Map<String, dynamic> draftData = {
        'business': StorageService.getBusinessId(),
        if (purchaseListDate != null)
          'purchaseOrderDate': DateFormat('yMMMMd').format(purchaseListDate!),
        if (purchaseListNumber.isNotEmpty)
          'purchaseListNumber': purchaseListNumber,
        if (selectedSupplierId != null) 'supplier': selectedSupplierId,
        if (product.isNotEmpty) 'productItems': jsonEncode(product),
        if (product.isNotEmpty)
          'productSubTotal': totalProductSubTotal.toString(),
        if (product.isNotEmpty) 'subtotal': totalProductSubTotal.toString(),
        if (product.isNotEmpty) 'total': totalProductSubTotal.toString(),
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
        'status': 'Open',
      };
      Response? res = await PurchaseListRepository.updateDraftPurchaseList(
        purchaseListId: argData?.id ?? '',
        data: draftData,
      );
      await purchaseListPageController.getAllPurchaseList();
      await pl.hide();
      Get.back();
      showSnackBar(
        title: 'Purchase List',
        message: res?.data['message'] ?? 'Purchase List Updated Successfully',
      );
    } on DioException catch (e) {
      await pl.hide();
      log('UPDATE DRAFT PURCHASE LIST == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Purchase List',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('UPDATE DRAFT PURCHASE LIST == ERROR == $e');
    }
  }

  showDraftBottomsheet(ProgressLoader pl, BuildContext context) async {
    if (purchaseListStatus == null) {
      if (purchaseListNumber.isEmpty &&
          supplierNameController.text.isEmpty &&
          selectedSupplierId == null &&
          selectedProducts.isEmpty) {
        await adService.showInterAds(() {
          Get.back();
        }, AdsLabel.purchaseListIntrestitial);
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
                        await updateDraftPurchaseList(pl);
                      }, AdsLabel.purchaseListIntrestitial)
                    : await adService.showInterAds(() async {
                        await saveDraftPurchaseList(pl);
                      }, AdsLabel.purchaseListIntrestitial);
              },
            ),
          ),
        );
      }
    } else {
      await adService.showInterAds(() {
        Get.back();
      }, AdsLabel.purchaseListIntrestitial);
    }
  }

  TextEditingController productController = TextEditingController();

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Supplier' && selectedSupplierId == null) {
      return 'Select valiud supplier';
    } else if (val == 'Product' && selectedProducts.isEmpty) {
      return 'Select Product';
    }
    return null;
  }

  openProductQtySheet({
    required int index,
    required Product product,
  }) {
    Get.bottomSheet(
      ProductQuantitySheet(
        index: index,
        page: 'Purchase List',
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
              page: 'Purchase List',
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  showSupplierSheet() {
    Get.bottomSheet(
      const CommonSupplierSelectionSheet(page: 'PurchaseList'),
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
