import 'dart:convert';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../data/models/pdf_model.dart';

import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/all_purchase_record_model.dart';
import '../../../data/models/all_purchase_return_model.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/all_type_invoice_data_model.dart';
import '../../../data/models/supplier_model.dart';
import '../../../data/repositories/purchase_record_repository.dart';
import '../../../data/repositories/purchase_return_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/common_supplier_selection_sheet.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../create_invoice_page/views/create_invoice_page_view.dart';
import '../../preview_page/views/preview_page_view.dart';
import '../../purchase_return_page/controllers/purchase_return_page_controller.dart';
import '../views/create_purchase_return_page_view.dart';

class CreatePurchaseReturnPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController purchaseReturnDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));
  TextEditingController purchaseReturnNumberController =
      TextEditingController();
  TextEditingController supplierNameController = TextEditingController();
  TextEditingController purchaseNameController = TextEditingController();
  TextEditingController chargeAmountController = TextEditingController();
  TextEditingController chargeItemNameController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController flatAmountController = TextEditingController();
  TextEditingController taxAmountPrController = TextEditingController();
  TextEditingController taxLablController = TextEditingController();
  TextEditingController addNoteEditingController = TextEditingController();
  TextEditingController receivedAmountController = TextEditingController();
  TextEditingController receivedTranController = TextEditingController();
  TextEditingController receivedNoteController = TextEditingController();
  TextEditingController productsController = TextEditingController();

  final _isOpenAllProducts = false.obs;

  bool get isOpenAllProducts => _isOpenAllProducts.value;

  set isOpenAllProducts(bool value) => _isOpenAllProducts.value = value;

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

  final _purchaseReturnNumber = ''.obs;

  String get purchaseReturnNumber => _purchaseReturnNumber.value;

  set purchaseReturnNumber(String value) => _purchaseReturnNumber.value = value;

  final _purchaseReturnDate = DateTime.now().obs;

  DateTime? get purchaseReturnDate => _purchaseReturnDate.value;

  set purchaseReturnDate(DateTime? value) => _purchaseReturnDate.value = value!;

  final _totalProductSubTotal = 0.0.obs;

  get totalProductSubTotal => _totalProductSubTotal.value;

  set totalProductSubTotal(value) => _totalProductSubTotal.value = value;

  final _isPurchaseSelected = false.obs;

  bool get isPurchaseSelected => _isPurchaseSelected.value;

  set isPurchaseSelected(bool value) => _isPurchaseSelected.value = value;

  final _isSupplierSelected = false.obs;

  bool get isSupplierSelected => _isSupplierSelected.value;

  set isSupplierSelected(bool value) => _isSupplierSelected.value = value;

  final _selectedPurchaseId = Rx<String?>(null);

  get selectedPurchaseId => _selectedPurchaseId.value;

  set selectedPurchaseId(value) => _selectedPurchaseId.value = value;

  final _selectedSupplierId = Rx<String?>(null);

  get selectedSupplierId => _selectedSupplierId.value;

  set selectedSupplierId(value) => _selectedSupplierId.value = value;

  final _selectedProductId = Rx<String?>(null);

  get selectedProductId => _selectedProductId.value;

  set selectedProductId(value) => _selectedProductId.value = value;

  final _filteredPurchase = <PurchaseData>[].obs;

  List<PurchaseData> get filteredPurchase => _filteredPurchase.value;

  set filteredPurchase(List<PurchaseData> value) =>
      _filteredPurchase.value = value;

  final _filteredSupplier = <SupplierData>[].obs;

  List<SupplierData> get filteredSupplier => _filteredSupplier.value;

  set filteredSupplier(List<SupplierData> value) =>
      _filteredSupplier.value = value;

  final _filteredProduct = <Product>[].obs;

  List<Product> get filteredProduct => _filteredProduct.value;

  set filteredProduct(List<Product> value) => _filteredProduct.value = value;

  // final _selectedProducts = <Product>[].obs;
  // List<Product> get selectedProducts => _selectedProducts;
  // set selectedProducts(List<Product> value) => _selectedProducts.value = value;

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

  final _allReceivedPaymentList = <Map<String, dynamic>>[].obs;

  List<Map<String, dynamic>> get allReceivedPaymentList =>
      _allReceivedPaymentList;

  set allReceivedPaymentList(List<Map<String, dynamic>> value) =>
      _allReceivedPaymentList.value = value;

  final _isPaymentInfo = false.obs;

  bool get isPaymentInfo => _isPaymentInfo.value;

  set isPaymentInfo(bool value) => _isPaymentInfo.value = value;

  final _selectedPaymentDate = 'Select Date'.obs;

  get selectedPaymentDate => _selectedPaymentDate.value;

  set selectedPaymentDate(value) => _selectedPaymentDate.value = value;

  final _selectedPaymentMethod = 'Select Payment Method'.obs;

  get selectedPaymentMethod => _selectedPaymentMethod.value;

  set selectedPaymentMethod(value) => _selectedPaymentMethod.value = value;

  final _isReceivedPaymentEdit = false.obs;

  bool get isReceivedPaymentEdit => _isReceivedPaymentEdit.value;

  set isReceivedPaymentEdit(bool value) => _isReceivedPaymentEdit.value = value;

  final _selectedReceivedPaymentIndex = Rx<int?>(null);

  int? get selectedReceivedPaymentIndex => _selectedReceivedPaymentIndex.value;

  set selectedReceivedPaymentIndex(int? value) =>
      _selectedReceivedPaymentIndex.value = value;

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  final _receivedPaymentDate = Rx<DateTime?>(null);

  DateTime? get receivedPaymentDate => _receivedPaymentDate.value;

  set receivedPaymentDate(DateTime? value) =>
      _receivedPaymentDate.value = value;

  PurchaseReturnPageController purchaseRecordController = Get.find();

  // ScrollController scrollController = ScrollController();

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

  void editEstimateNumber() {
    Get.bottomSheet(
      const EditPurchaseReturnNumberBottomsheetView(),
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

  Future<void> pickPurchaseReturnDate() async {
    DateTime? pickedDate = purchaseReturnDate ?? DateTime.now();
    pickedDate = await pickDate(initialDate: purchaseReturnDate);
    if (pickedDate != null) {
      purchaseReturnDate = pickedDate;
      purchaseReturnDateController.text =
          DateFormat('yMMMMd').format(purchaseReturnDate!);
    } /* else {
      purchaseReturnDateController.text =
          DateFormat('yMMMMd').format(DateTime.now());
    }*/
  }

  onPressEditPurchaseReturn() {
    purchaseReturnNumber = purchaseReturnNumberController.text;
    update();
    Get.back();
  }

  void filterPurchases() {
    final query = purchaseNameController.text.toLowerCase();
    filteredPurchase = purchaseRecord?.data?.purchaseData?.where((purchase) {
          final nameLower = purchase.purchaseName?.toLowerCase() ?? '';
          return nameLower.contains(query);
        }).toList() ??
        [];
    update();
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

  List<Product>? product;

  void filterProducts() {
    product ??= filteredProduct;
    final query = productsController.text.toLowerCase();
    filteredProduct = product!.where((product) {
      final nameLower = product.title?.toLowerCase() ?? '';
      final numberLower = product.selectedQuantity?.toString() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();
    update();
  }

  // setProduct() async {
  //   await appController.getAllProductsOfCurrentBusiness('');
  //   log('selectedProducts :- $selectedProducts');
  //   if (selectedProducts.isEmpty) {
  //     for (var i = 0; i < appController.businessProducts.length; i++) {
  //       appController.businessProducts[i].selectedQuantity = 0;
  //     }
  //     for (var element in appController.collectionList) {
  //       log('element.services :- ${element.product}');
  //       if (element.product != null) {
  //         for (var products in element.product!) {
  //           products.selectedQuantity = 0;
  //         }
  //       }
  //     }
  //   } else {
  //     log('Set Product Data Else Part');
  //     for (var i = 0; i < appController.businessProducts.length; i++) {
  //       for (var j = 0; j < selectedProducts.length; j++) {
  //         if (appController.businessProducts[i].id == selectedProducts[j].id) {
  //           appController.businessProducts[i].selectedQuantity =
  //               selectedProducts[j].selectedQuantity;
  //           log(appController.businessProducts[i].selectedQuantity.toString());
  //         }
  //       }
  //     }
  //     for (var element in appController.collectionList) {
  //       for (var selectedProduct in selectedProducts) {
  //         for (var product in element.product!) {
  //           if (selectedProduct == product) {
  //             product.selectedQuantity = selectedProduct.selectedQuantity;
  //           }
  //         }
  //       }
  //     }
  //   }
  //   update();
  //   appController.update();
  // }

  // removeSelectedProduct(Product product) {
  //   selectedProducts.remove(product);
  //   if (filteredProduct.contains(product) == false) {
  //     filteredProduct.add(product);
  //     log('FILTERED PRODUCT - - ${jsonEncode(filteredProduct)}');
  //   }
  //   // calculationProductSubTotal();
  //   update();
  // }

  // calculationProductSubTotal() {
  //   /// NEEL
  //   totalProductSubTotal = 0.0;
  //   double purchasePrice = 0.0;
  //   for (var element in selectedProducts) {
  //     if (element.purchasePriceWithTax == 0.0) {
  //       purchasePrice = element.purchasePriceWithoutTax!;
  //     } else {
  //       purchasePrice = element.purchasePriceWithTax!.toDouble();
  //     }
  //     totalProductSubTotal += element.selectedQuantity! * purchasePrice;
  //   }
  //   calculationGrandTotal();
  //   update();
  //
  //   /// ORIGINAL
  //   // totalProductSubTotal = 0.0;
  //   // double price = 0.0;
  //   // for (var element in selectedProducts) {
  //   //   if (element.priceWithTax == 0.0) {
  //   //     price = element.priceWithoutTax!;
  //   //   } else {
  //   //     price = element.priceWithTax!;
  //   //   }
  //   //   totalProductSubTotal += element.selectedQuantity! * price;
  //   // }
  //   // calculationGrandTotal();
  //   // update();
  // }

  // setServices() async {
  //   await appController.getAllServicesOfCurrentBusiness();
  //   log('selectedServices :- $selectedServices');
  //   if (selectedServices.isEmpty) {
  //     for (var i = 0; i < appController.businessServices.length; i++) {
  //       appController.businessServices[i].selectedQuantity = 0;
  //     }
  //
  //     for (var element in appController.collectionList) {
  //       log('element.services :- ${element.services}');
  //       if (element.services != null) {
  //         for (var service in element.services!) {
  //           service.selectedQuantity = 0;
  //         }
  //       }
  //     }
  //   } else {
  //     for (var i = 0; i < appController.businessServices.length; i++) {
  //       for (var j = 0; j < selectedServices.length; j++) {
  //         if (appController.businessServices[i].id == selectedServices[j].id) {
  //           appController.businessServices[i].selectedQuantity =
  //               selectedServices[j].selectedQuantity;
  //         }
  //       }
  //     }
  //
  //     for (var element in appController.collectionList) {
  //       for (var selectedService in selectedServices) {
  //         for (var service in element.services!) {
  //           if (selectedService == service) {
  //             service.selectedQuantity = selectedService.selectedQuantity;
  //           }
  //         }
  //       }
  //     }
  //   }
  //   update();
  //   appController.update();
  // }

  // void setAllDiscountValue() {
  //   if (discountAndChargeValue.isEmpty) {
  //     Get.to(() => const PurchaseReturnDiscountTaxAndChargePageView());
  //   } else {
  //     chargeAmountController.text =
  //         discountAndChargeValue['chargeAmount'] ?? '';
  //     chargeItemNameController.text =
  //         discountAndChargeValue['chargeItem'] ?? '';
  //     discountController.text =
  //         discountAndChargeValue['discountAmount'].toString();
  //     flatAmountController.text = discountAndChargeValue['flatAmount'] ?? '';
  //     taxAmountPrController.text =
  //         discountAndChargeValue['taxAmount'].toString();
  //     taxLablController.text = discountAndChargeValue['taxLbl'].toString();
  //     allChargesList = List<Map<String, dynamic>>.from(
  //         discountAndChargeValue['allChargesList']);
  //     isAddCharges = discountAndChargeValue['isAddCharges'];
  //     isAddDiscount = discountAndChargeValue['isAddDiscount'];
  //     isAddTax = discountAndChargeValue['isAddTax'];
  //     totalDiscount =
  //         double.parse(discountAndChargeValue['discount'].toString());
  //     totalTax = discountAndChargeValue['tax'].toString();
  //     totalBalanceAmount =
  //         double.parse(discountAndChargeValue['totalBalanceAmount'].toString());
  //     totalCharges = double.parse(discountAndChargeValue['charges'].toString());
  //     grandTotal =
  //         double.parse(discountAndChargeValue['grandTotalAmount'].toString());
  //     totalAmount =
  //         double.parse(discountAndChargeValue['totalAmount'].toString());
  //     Get.to(() => const PurchaseReturnDiscountTaxAndChargePageView());
  //   }
  // }

  // removeSelectedService(ServiceData service) {
  //   selectedServices.remove(service);
  //   log('SELECTED SERVICE LENGTH = ${selectedServices.length}');
  //   calculationServiceSubTotal();
  //   update();
  // }

  calculationServiceSubTotal() {
    /// NEEL
    totalServiceSubTotal = 0.0;
    var purchasePrice = 0.0;
    for (var element in selectedServices) {
      // if (element.purchasePriceWithTax == null) {
      //   purchasePrice = element.purchasePriceWithoutTax!.toDouble();
      // } else {
      //   purchasePrice = element.purchasePriceWithTax!.toDouble();
      // }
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
    //   totalServiceSubTotal += element.selectedQuantity! * price;
    // }
    // calculationGrandTotal();
    // update();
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

  Future<void> pickReceivedPaymentDate() async {
    receivedPaymentDate = await pickDate();
    if (receivedPaymentDate != null) {
      selectedPaymentDate =
          DateFormat('dd/MM/yyyy').format(receivedPaymentDate!);
    } else {
      selectedPaymentDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }
  }

  openPaymentMethod() async {
    await Get.bottomSheet(
      const PaymentMethodBottomsheetView(
        page: 'Purchase Return',
      ),
      isScrollControlled: true,
    );
  }

  onSelectReceivePaymentMethod(String value) {
    selectedPaymentMethod = value;
    Get.back();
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
    selectedPaymentDate = 'Select Date';
    selectedPaymentMethod = 'Select Payment Method';
    isReceivedPaymentEdit = false;
    selectedReceivedPaymentIndex = null;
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

  createClient(ProgressLoader pl) async {
    if (!emailController.text.isEmail) {
      showSnackBar(
          title: 'Client',
          message: 'Please enter a valid email',
          bgColor: AppColors.red);
    } else if (emailController.text.isNotEmpty &&
        !emailController.text.isEmail) {
      showSnackBar(
          title: 'Client',
          message: 'Please Enter Valid Email',
          bgColor: AppColors.red);
    } else if (phoneNumberController.text.isNotEmpty &&
        phoneNumberController.text.length != country!.example.length) {
      showSnackBar(
          title: 'Client',
          message: 'Please Enter Valid Mobile Number',
          bgColor: AppColors.red);
    } else {
      pl.show();
      try {
        // final res = await ClientsRepository.createClient(
        //     data: ClientRequestModel(
        //   address: Address(
        //     street: streetAddressController.text,
        //     city: cityController.text,
        //     state: stateController.text,
        //     postalCode: postalCodeController.text,
        //     country: countryController.text,
        //     geo: Geo(
        //       lat: '${position?.latitude}',
        //       long: '${position?.longitude}',
        //     ),
        //   ),
        //   business: appController.selectedBusiness?.id,
        //   email: emailController.text,
        //   name: supplierNameController.text,
        //   mobileNumber: phoneNumberController.text,
        // ));
        // await appController.getAllClientsOfCurrentBusiness();
        // await pl.hide();
        // supplierNameController.clear();
        // appController.update();
        // update();
      } catch (e) {
        await pl.hide();
        log(e.toString());
      }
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

  ///online pdf create
//   createPurchaseReturn(BuildContext context, ProgressLoader pl) async {
//     try {
//       /*if (purchaseNameController.text.isEmpty) {
//         showSnackBar(
//             title: 'Purchase Return',
//             message: 'Please Enter purchase name',
//             bgColor: AppColors.red);
//       } else if (selectedPurchaseId == null) {
//         showSnackBar(
//             title: 'Purchase Return',
//             message: 'Please Enter Valid purchase name',
//             bgColor: AppColors.red);
//       } else if (supplierNameController.text.isEmpty) {
//         showSnackBar(
//             title: 'Purchase Return',
//             message: 'Please Enter supplier name',
//             bgColor: AppColors.red);
//       } else if (selectedSupplierId == null) {
//         showSnackBar(
//             title: 'Purchase Return',
//             message: 'Please enter valid supplier name',
//             bgColor: AppColors.red);
//       } else if (filteredProduct.every((e) => e.isSelected == false)) {
//         showSnackBar(
//             title: 'Purchase Return',
//             message: 'Please Select product',
//             bgColor: AppColors.red);
//       } else {*/
//       await pl.show();
//
//       List<Map<String, dynamic>> purchaseReturnProduct = [];
//       for (Product product in filteredProduct) {
//         if (product.isSelected == true) {
//           purchaseReturnProduct.add(
//             {
//               'product': product.id.toString(),
//               'quantity': product.selectedQuantity.toString(),
//               'price': product.purchasePrice ?? 0,
//               // 'priceWithDiscount': product.priceWithDiscount ?? 0,
//             },
//           );
//         }
//       }
//
//       // List<Product> purchaseReturnProduct = [];
//       // for (Product product in filteredProduct) {
//       //   if (product.isSelected == true) {
//       //     purchaseReturnProduct.add(product);
//       //   }
//       // }
//
//       // SupplierData? supplier;
//       //
//       // for (SupplierData element in appController.businessSupplier) {
//       //   if (element.id == selectedSupplierId) {
//       //     supplier = element;
//       //   }
//       // }
//
//       // List<Map<String, dynamic>> purchaseReturnService = [];
//       // for (var element in selectedServices) {
//       //   purchaseReturnService.add({
//       //     'service': element.id,
//       //     'quantity': element.selectedQuantity,
//       //     'price':
//       //         element.purchasePriceWithTax ?? element.purchasePriceWithoutTax,
//       //     // 'price': element.priceWithTax ?? element.priceWithoutTax,
//       //   });
//       // }
//
//       // List<ReceivedPayment> receivedPayment = [];
//       // for (var element in allReceivedPaymentList) {
//       //   receivedPayment.add(
//       //     ReceivedPayment(
//       //       additionalNote: element['ReceivedPaymentNote'],
//       //       amount: int.parse(element['receivedAmount'].toString()),
//       //       date: element['receivedPaymentDateTime'],
//       //       paymentMethod:
//       //           element['receivedPaymentMethod'].toString().toLowerCase(),
//       //       transactionId: element['ReceivedPaymentTranId'],
//       //     ),
//       //   );
//       // }
//
//       Response res = await PurchaseReturnRepository.createPurchaseReturn(
//         /// NEEL
//
//         data: {
//           'business': StorageService.getBusinessId(),
//           'purchaseReturnDate': purchaseReturnDate,
//           if (purchaseReturnNumber.isNotEmpty)
//             'purchaseReturnNumber': purchaseReturnNumber.toString(),
//           'supplier': selectedSupplierId.toString(),
//           'productItems': jsonEncode(purchaseReturnProduct),
//           'productSubTotal': totalProductSubTotal,
//           'subtotal': totalProductSubTotal,
//           'total': totalProductSubTotal,
//           'purchaseName': selectedPurchaseId,
//           'dueDate': purchaseReturnDate,
//           if (addNoteEditingController.text.isNotEmpty)
//             'note': addNoteEditingController.text,
//         },
//
//         /// ORIGINAL
//         // data: {
//         //   'business':StorageService.getBusinessId().toString(),
//         //   'purchaseReturnNumber': purchaseReturnNumber.toString(),
//         //   'client': selectedClientId.toString(),
//         //   if (purchaseReturnProduct.isNotEmpty)
//         //     'productItems': jsonEncode(purchaseReturnProduct),
//         //   if (purchaseReturnService.isNotEmpty)
//         //     'serviceItems': jsonEncode(purchaseReturnService),
//         //   'subtotal': (totalProductSubTotal + totalServiceSubTotal)
//         //       .round()
//         //       .toString(),
//         //   'discountAndChargeValue':
//         //       jsonEncode(processMap(discountAndChargeValue)),
//         //   'partialPayments': jsonEncode(receivedPayment),
//         //   'dueAmount':
//         //       discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2),
//         //   'dueDate': purchaseReturnDate,
//         //   'note': addNoteEditingController.text,
//         //   'total':
//         //       discountAndChargeValue['grandTotalAmount'].round().toString(),
//         //   'serviceSubTotal': totalServiceSubTotal,
//         //   'productSubTotal': totalProductSubTotal,
//         // },
//       );
//       await purchaseRecordController.getAllPurchaseReturn();
//       GetSinglePurchaseReturnModel purchaseReturn =
//           await PurchaseReturnRepository.getPurchaseReturnById(
//         purchaseReturnId: res.data['data']['_id'],
//       );
//       // if (res.data['templateUrl'] != null) {
//       //   await FileStoreLocalStorageUtils.openDownloadedFile(
//       //       context, res.data['templateUrl'], pl);
//       // }
//       await pl.hide();
//       Get.back();
//       showSnackBar(
//           title: 'Purchase Return',
//           message: 'Purchase Return Created Successfully');
//
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => CommonPreviewUpdateDeleteView(
//             templateUrl: purchaseReturn.data?.templateUrl ?? '',
//             pageType: 'Purchase Return',
//             dueDate: purchaseReturn.data?.dueDate ?? DateTime.now(),
//             typeNumber: purchaseReturn.data?.purchaseReturnNumber ?? '',
//             status:
//                 (purchaseReturn.data?.isPaid ?? false) ? 'Clear' : 'Not Clear',
//             clientName: purchaseReturn.data?.supplier?.name ?? '',
//             totalAmount: purchaseReturn.data?.total.toString(),
//             typesData: purchaseReturn.data,
//             fromCreate: true,
//           ),
//         ),
//       );
//     } on DioException catch (e) {
//       await pl.hide();
//       log('CREATE PURCHASE RETURN :: DIO EXCEPTION => ${e.response?.data['message']}');
//       showSnackBar(
//         title: 'Purchase Return',
//         message: e.response?.data['message'] ?? 'Something went wrong.',
//         bgColor: AppColors.red,
//       );
//     } catch (e) {
//       await pl.hide();
//       log('CREATE PURCHASE RETURN :: ERROR => $e');
//     }
//   }

  ///online pdf update
  // updatePurchaseReturn(ProgressLoader pl) async {
  //   await pl.show();
  //   try {
  //     List<Map<String, dynamic>> purchaseReturnProduct = [];
  //     for (var element in filteredProduct) {
  //       if (element.isSelected == true) {
  //         purchaseReturnProduct.add({
  //           'product': element.id.toString(),
  //           'quantity': element.selectedQuantity.toString(),
  //           'price': element.purchasePrice ?? 0,
  //         });
  //       }
  //     }
  //
  //     await PurchaseReturnRepository.updatePurchaseReturn(
  //       purchaseReturnId: argData!.id!,
  //       data: {
  //         'business': StorageService.getBusinessId(),
  //         'dueDate': purchaseReturnDate,
  //         if (purchaseReturnNumber.isNotEmpty)
  //           'purchaseReturnNumber': purchaseReturnNumber.toString(),
  //         'supplier': selectedSupplierId.toString(),
  //         'productItems': jsonEncode(purchaseReturnProduct),
  //         'productSubTotal': totalProductSubTotal,
  //         'subtotal': totalProductSubTotal,
  //         'total': totalProductSubTotal,
  //         'purchaseName': selectedPurchaseId,
  //         'note': addNoteEditingController.text.isEmpty
  //             ? null
  //             : addNoteEditingController.text,
  //       },
  //     );
  //     await purchaseRecordController.getAllPurchaseReturn();
  //     await pl.hide();
  //     Get.back();
  //     showSnackBar(
  //         title: 'Purchase Return',
  //         message: 'Purchase Return Updated Successfully');
  //   } on DioException catch (e) {
  //     await pl.hide();
  //     log('UPDATE PURCHASE RETURN == DIO EXCEPTION == ${e.response}');
  //     showSnackBar(
  //       title: 'Purchase Return',
  //       message: e.response?.data['message'] ?? 'Something went wrong.',
  //       bgColor: AppColors.red,
  //     );
  //   } catch (e) {
  //     await pl.hide();
  //     log('UPDATE PURCHASE RETURN == ERROR == $e');
  //   }
  // }

  ///online pdf preview

  // previewPurchaseReturn(ProgressLoader pl) async {
  //   try {
  //     await pl.show();
  //
  //     List<Map<String, dynamic>> purchaseReturnProduct = [];
  //     for (var element in filteredProduct) {
  //       if (element.isSelected == true) {
  //         purchaseReturnProduct.add({
  //           'product': element.id.toString(),
  //           'quantity': element.selectedQuantity.toString(),
  //           'price': element.purchasePrice,
  //           // 'price': element.priceWithTax ?? element.priceWithoutTax,
  //         });
  //       }
  //     }
  //     Map<String, dynamic> data = {
  //       'business': StorageService.getBusinessId(),
  //       if (purchaseReturnDate != null)
  //         'purchaseReturnDate': purchaseReturnDate,
  //       if (purchaseReturnNumber.isNotEmpty)
  //         'purchaseReturnNumber': purchaseReturnNumber.toString(),
  //       if (selectedSupplierId != null)
  //         'supplier': selectedSupplierId.toString(),
  //       if (purchaseReturnProduct.isNotEmpty)
  //         'productItems': jsonEncode(purchaseReturnProduct),
  //       if (totalProductSubTotal != null)
  //         'productSubTotal': totalProductSubTotal,
  //       if (totalProductSubTotal != 0.0) 'subtotal': totalProductSubTotal,
  //       if (totalProductSubTotal != 0.0) 'total': totalProductSubTotal,
  //       if (selectedPurchaseId != null) 'purchaseName': selectedPurchaseId,
  //       if (purchaseReturnDate != null) 'dueDate': purchaseReturnDate,
  //       if (addNoteEditingController.text.isNotEmpty)
  //         'note': addNoteEditingController.text,
  //     };
  //     final res = await CommonRepository.invoicePreview(
  //       data: data,
  //       apiEndPoint: ApiEndpoint.purchaseReturnPreview,
  //     );
  //     await pl.hide();
  //     if (res.data['imageUrl1'] != null) {
  //       Get.toNamed(Routes.PREVIEW_PAGE, arguments: res.data['imageUrl1']);
  //     } else {
  //       showSnackBar(
  //         title: 'Purchase Return',
  //         message: res.data['message'] ?? 'Preview page not found',
  //         bgColor: AppColors.red,
  //       );
  //     }
  //     await pl.hide();
  //   } on DioException catch (e) {
  //     await pl.hide();
  //     log('CREATE PURCHASE RETURN == DIO EXCEPTION == ${e.response}');
  //     showSnackBar(
  //       title: 'Purchase Return',
  //       message: e.response?.data['message'] ?? 'Something went wrong.',
  //       bgColor: AppColors.red,
  //     );
  //   } catch (e) {
  //     await pl.hide();
  //     log('CREATE PURCHASE RETURN == ERROR == $e');
  //   }
  // }

  ///offline pdf create

  createPurchaseReturn(BuildContext context, ProgressLoader pl) async {
    try {
      if (purchaseNameController.text.isEmpty) {
        Get.snackbar('Purchase Return', 'Please Enter purchase name');
      } else if (selectedPurchaseId == null) {
        Get.snackbar('Purchase Return', 'Please Enter Valid purchase name');
      } else if (supplierNameController.text.isEmpty) {
        Get.snackbar('Purchase Return', 'Please Enter supplier name');
      } else if (selectedSupplierId == null) {
        Get.snackbar('Purchase Return', 'Please Enter supplier name');
      } else if (filteredProduct.every((e) => e.isSelected == false)) {
        Get.snackbar('Purchase Return', 'Please Select product');
      } else {
        pl.show();

        List<Product> purchaseReturnProduct = [];
        for (Product product in filteredProduct) {
          if (product.isSelected == true) {
            purchaseReturnProduct.add(product);
          }
        }

        List<Map<String, dynamic>> purchaseReturnProduct2 = [];
        for (Product product in filteredProduct) {
          if (product.isSelected == true) {
            purchaseReturnProduct2.add(
              {
                'product': product.id.toString(),
                'quantity': product.selectedQuantity.toString(),
                'price': product.purchasePrice ?? 0,
                'taxes': product.taxes,
                'discount': product.discount
                // 'priceWithDiscount': product.priceWithDiscount ?? 0,
              },
            );
          }
        }

        SupplierData? supplier;

        for (SupplierData element in appController.businessSupplier) {
          if (element.id == selectedSupplierId) {
            supplier = element;
          }
        }

        File? purchaseReturnFile = await appController.generate(
          arguments: TemplateArgument(isPreview: false, isInvoice: false),
          pdfModel: PdfModel(
            templateId: receivedTemplateId ??
                int.parse(StorageService.getSelectedTemplateId().toString()),
            isQtyColumn: isCustomizeQty.value,
            billType: 'Purchase Return',
            billfrom: appController.selectedBusiness ?? BusinessInfo(),
            supplier: supplier ?? SupplierData(),
            items: purchaseReturnProduct,
            date: purchaseReturnDate ?? DateTime.now(),
            dueDate: DateTime.now().add(7.days),
            number: purchaseReturnNumber.isNotEmpty
                ? purchaseReturnNumber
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

        Stream<List<int>>? stream;
        int? length;
        if (purchaseReturnFile?.path != null) {
          File file = File(purchaseReturnFile!.path);
          stream = file.openRead();
          length = await file.length();
        }

        Response? res = await PurchaseReturnRepository.createPurchaseReturn(
          data: {
            'business': StorageService.getBusinessId(),
            'purchaseReturnDate': purchaseReturnDate,
            if (purchaseReturnNumber.isNotEmpty)
              'purchaseReturnNumber': purchaseReturnNumber.toString(),
            'supplier': selectedSupplierId.toString(),
            'productItems': jsonEncode(purchaseReturnProduct2),
            'productSubTotal': totalProductSubTotal,
            'subtotal': totalProductSubTotal,
            'total': totalProductSubTotal,
            'purchaseName': selectedPurchaseId,
            'dueDate': purchaseReturnDate,
            if (addNoteEditingController.text.isNotEmpty)
              'note': addNoteEditingController.text,
            if (purchaseReturnFile?.path != null &&
                purchaseReturnFile!.path.isNotEmpty)
              'purchaseReturnUrl': MultipartFile(stream!, length!,
                  filename: 'purchaseReturn.pdf',
                  contentType: DioMediaType.parse('application/pdf')),
          },
        );
        await purchaseRecordController.getAllPurchaseReturn();
        GetSinglePurchaseReturnModel purchaseReturn =
            await PurchaseReturnRepository.getPurchaseReturnById(
          purchaseReturnId: res?.data['data']['_id'],
        );

        await pl.hide();
        Get.back();
        showSnackBar(
            title: 'Purchase Return',
            message: 'Purchase Return Created Successfully');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CommonPreviewUpdateDeleteView(
              templateUrl: purchaseReturn.data?.templateUrl ?? '',
              invoiceUrl: purchaseReturn.data?.purchaseReturnUrl,
              pageType: 'Purchase Return',
              dueDate: purchaseReturn.data?.dueDate ?? DateTime.now(),
              typeNumber: purchaseReturn.data?.purchaseReturnNumber ?? '',
              status: (purchaseReturn.data?.isPaid ?? false)
                  ? 'Clear'
                  : 'Not Clear',
              clientName: purchaseReturn.data?.supplier?.name ?? '',
              totalAmount: purchaseReturn.data?.total.toString(),
              typesData: purchaseReturn.data,
              fromCreate: true,
              docFile: purchaseReturnFile,
            ),
          ),
        );
      }
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE PURCHASE RETURN :: DIO EXCEPTION => ${e.response!.data['message']}');
      showSnackBar(
        title: 'Purchase Return',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE PURCHASE RETURN :: ERROR => $e');
    }
  }

  ///offline pdf update

  updatePurchaseReturn(ProgressLoader pl) async {
    try {
      await pl.show();
      List<Map<String, dynamic>> purchaseReturnProduct = [];
      List<Product> purchaseReturnProduct2 = [];

      for (var element in filteredProduct) {
        if (element.isSelected == true) {
          purchaseReturnProduct.add({
            'product': element.id.toString(),
            'quantity': element.selectedQuantity.toString(),
            'price': element.purchasePrice ?? 0,
            'taxes': element.taxes,
            'discount': element.discount,
          });
        }
      }

      for (Product product in filteredProduct) {
        if (product.isSelected == true) {
          purchaseReturnProduct2.add(product);
        }
      }

      SupplierData? supplier;

      for (SupplierData element in appController.businessSupplier) {
        if (element.id == selectedSupplierId) {
          supplier = element;
        }
      }

      File? purchaseReturnFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateId ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          billType: 'Purchase Return',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          supplier: supplier ?? SupplierData(),
          items: purchaseReturnProduct2,
          date: purchaseReturnDate ?? DateTime.now(),
          dueDate: DateTime.now().add(7.days),
          number: purchaseReturnNumber.isNotEmpty
              ? purchaseReturnNumber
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

      Stream<List<int>>? stream;
      int? length;
      if (purchaseReturnFile?.path != null) {
        File file = File(purchaseReturnFile!.path);
        stream = file.openRead();
        length = await file.length();
      }

      await PurchaseReturnRepository.updatePurchaseReturn(
        purchaseReturnId: argData!.id!,
        data: {
          'business': StorageService.getBusinessId(),
          'dueDate': purchaseReturnDate,
          if (purchaseReturnNumber.isNotEmpty)
            'purchaseReturnNumber': purchaseReturnNumber.toString(),
          'supplier': selectedSupplierId.toString(),
          'productItems': jsonEncode(purchaseReturnProduct),
          'productSubTotal': totalProductSubTotal,
          'subtotal': totalProductSubTotal,
          'total': totalProductSubTotal,
          'purchaseName': selectedPurchaseId,
          'note': addNoteEditingController.text.isEmpty
              ? null
              : addNoteEditingController.text,
          if (purchaseReturnFile?.path != null &&
              purchaseReturnFile!.path.isNotEmpty)
            'purchaseReturnUrl': MultipartFile(stream!, length!,
                filename: 'purchaseReturn.pdf',
                contentType: DioMediaType.parse('application/pdf')),
        },
      );
      await purchaseRecordController.getAllPurchaseReturn();
      await pl.hide();
      Get.back();
      showSnackBar(
          title: 'Purchase Return',
          message: 'Purchase Return Updated Successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE PURCHASE RETURN == DIO EXCEPTION == ${e.response}');
      if (e.response?.statusCode == 403) {
        showGuestAlertDailoge();
      } else {
        showSnackBar(
          title: 'Purchase Return',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      }
    } catch (e) {
      await pl.hide();
      log('UPDATE PURCHASE RETURN == ERROR == $e');
    }
  }

  ///offline pdf preview
  previewPurchaseReturn(ProgressLoader pl) async {
    if (filteredProduct.every((e) => e.isSelected == false)) {
      Get.snackbar('Purchase Return', 'Please Select product');
    } else {
      await pl.show();

      List<Product> purchaseReturnProduct = [];
      for (Product product in filteredProduct) {
        if (product.isSelected == true) {
          purchaseReturnProduct.add(product);
        }
      }

      List<Map<String, dynamic>> purchaseReturnProduct2 = [];
      for (Product product in filteredProduct) {
        if (product.isSelected == true) {
          purchaseReturnProduct2.add(
            {
              'product': product.id.toString(),
              'quantity': product.selectedQuantity.toString(),
              'price': product.purchaseBasePrice ?? 0,
              'taxes': product.taxes,
              'discount': product.discount
              // 'priceWithDiscount': product.priceWithDiscount ?? 0,
            },
          );
        }
      }

      SupplierData? supplier;

      for (SupplierData element in appController.businessSupplier) {
        if (element.id == selectedSupplierId) {
          supplier = element;
        }
      }

      File? purchaseReturnFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: PdfModel(
          templateId: receivedTemplateId ??
              int.parse(StorageService.getSelectedTemplateId().toString()),
          isQtyColumn: isCustomizeQty.value,
          billType: 'Purchase Return',
          billfrom: appController.selectedBusiness ?? BusinessInfo(),
          supplier: supplier ?? SupplierData(),
          items: purchaseReturnProduct,
          date: purchaseReturnDate ?? DateTime.now(),
          dueDate: DateTime.now().add(7.days),
          number: purchaseReturnNumber.isNotEmpty
              ? purchaseReturnNumber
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

      await pl.hide();
      update();

      Get.to(() => PreviewPageView(docFile: purchaseReturnFile));
    }
  }

  /// NEEL
  calculateProductSubTotal() {
    double subTotal = 0.0;
    for (var product in filteredProduct) {
      if (product.isSelected == true) {
        // if (product.purchasePriceWithTax == 0) {
        //   subTotal += (product.purchasePriceWithoutTax?.round() ?? 0) *
        //       product.selectedQuantity!.round();
        // } else {
        subTotal += double.parse(product.purchasePrice?.toString() ?? '0.0') *
            product.selectedQuantity!;
        // }
      }
    }
    totalProductSubTotal = subTotal;
    update();
  }

  PurchaseReturnData? argData = Get.arguments[0];

  int? receivedTemplateId = Get.arguments[1];

  setPurchaseReturnData(ProgressLoader pl) async {
    await pl.show();
    if (argData?.productItems != null) {
      for (var element in argData?.productItems ?? []) {
        for (var ele in filteredProduct) {
          if (ele.id == element.productId) {
            ele.isSelected = true;
          }
        }
      }
    }

    purchaseReturnDate = argData?.dueDate ?? DateTime.now();
    purchaseReturnDateController.text =
        DateFormat('yMMMMd').format(purchaseReturnDate ?? DateTime.now());
    purchaseReturnNumber = argData?.purchaseReturnNumber ?? '';
    purchaseReturnNumberController.text = argData?.purchaseReturnNumber ?? '';
    selectedPurchaseId = argData?.purchaseName?.id ?? '';
    purchaseNameController.text = argData?.purchaseName?.purchaseName ?? '';
    isPurchaseSelected = true;
    selectedSupplierId = argData?.supplier?.id ?? '';
    supplierNameController.text = argData?.supplier?.name ?? '';
    isSupplierSelected = true;
    totalProductSubTotal = double.parse(argData?.productSubTotal ?? '0.0');
    addNoteEditingController.text = argData?.note ?? '';
    calculateProductSubTotal();
    calculationGrandTotal();
    await pl.hide();
    update();
  }

  AllPurchaseRecord? purchaseRecord;

  getAllPurchaseRecord(ProgressLoader pl) async {
    await pl.show();
    try {
      AllPurchaseRecord res =
          await PurchaseRecordRepository.getAllPurchaseRecord(
              id: StorageService.getBusinessId());
      purchaseRecord = res;
      await pl.hide();
      update();
    } on DioException catch (e) {
      await pl.hide();
      log('GET ALL PURCHASE RECORD :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('GET ALL PURCHASE RECORD :: ERROR => $e');
    }
  }

  @override
  void onInit() async {
    FirebaseEvents.setFirebaseEvent('create_purchase_return_screen', {});

    // await getAllPurchaseRecord();
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    filteredPurchase = purchaseRecord?.data?.purchaseData ?? [];
    purchaseNameController.addListener(filterPurchases);

    filteredSupplier = appController.businessSupplier;
    supplierNameController.addListener(filterSuppliers);

    productsController.addListener(filterProducts);

    super.onInit();
  }

  @override
  void onClose() {
    purchaseNameController.removeListener(filterPurchases);
    supplierNameController.removeListener(filterSuppliers);
    productsController.removeListener(filterProducts);
    super.onClose();
  }

  fetchPurchasesProducts({required String purchaseId}) async {
    try {
      for (PurchaseData element in purchaseRecord?.data?.purchaseData ?? []) {
        if (element.id == purchaseId) {
          for (var product in element.productItems!) {
            log(product.toString());
            filteredProduct.add(
              Product(
                  id: product.productId,
                  title: product.product,
                  selectedQuantity: int.parse(product.quantity ?? '0'),
                  purchasePrice: num.parse(product.price ?? '0'),
                  purchaseBasePrice:
                      num.parse(product.purchaseBasePrice ?? '0'),
                  sellingPrice: num.parse(product.sellingPrice ?? '0'),
                  basePrice: num.parse(product.basePrice ?? '0'),
                  taxes: product.taxes,
                  discount: product.discount,
                  purchaseTax: product.taxes),
            );
          }
        }
      }
    } catch (e) {
      log('FETCH PURCHASE PRODUCTS  :: ERROR => $e');
    }
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Supplier' && selectedSupplierId == null) {
      return 'Select valid supplier';
    } else if (type == 'Product' &&
        filteredProduct.every((e) => e.isSelected == false)) {
      return 'Product is Required';
    }
    return null;
  }

  showSupplierSheet() {
    Get.bottomSheet(
      const CommonSupplierSelectionSheet(page: 'PurchaseReturn'),
      isScrollControlled: true,
    );
  }

  void onProductsReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    Product product = filteredProduct.removeAt(oldIndex);
    filteredProduct.insert(newIndex, product);
    update();
  }
}
