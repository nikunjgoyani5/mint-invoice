import 'dart:convert';

import '../../../utils/firebase_events.dart';

import '../../quick_report/controllers/quick_report_controller.dart';

import '../../../data/models/all_product_reaponse.dart';

import '../../../../exports.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/country_base_tax_model.dart';
import '../../../data/models/request/service_collection_response_model.dart';
import '../../../data/repositories/service_collection_repository.dart';
import '../../../data/repositories/service_repository.dart';
import '../../../data/repositories/tax_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../product_create_page/controllers/product_create_page_controller.dart';
import '../../service_list_page/controllers/service_list_page_controller.dart';
import '../views/select_purchase_tax_bottomsheet.dart';
import '../views/service_create_page_view.dart';

enum Tax {
  withTax('With Tax'),
  withoutTax('Without Tax');

  final String name;

  const Tax(this.name);
}

class TaxViewModel {
  String? label;
  double? value;
  double? taxAmount;

  // final String label;
  // final String value;
  // final bool isCustomAdded;
  // bool isSelected;

  TaxViewModel({
    this.label,
    this.value,
    this.taxAmount = 1.0,
    // required this.label,
    // required this.value,
    // this.isSelected = false,
    // this.isCustomAdded = false,
  });

  factory TaxViewModel.fromJson(Map<String, dynamic> json) => TaxViewModel(
        label: json['label'],
        value: json['value']?.toDouble(),
        taxAmount: json['taxAmount']?.toDouble(),
        // id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
        'taxAmount': taxAmount,
        // '_id': id,
      };
}

class AttributeViewModel {
  final String label;
  final String value;
  final bool isCustomAdded;
  bool isSelected;

  AttributeViewModel({
    required this.label,
    required this.value,
    this.isSelected = false,
    this.isCustomAdded = false,
  });
}

class CustomTaxViewModel {
  final TextEditingController name;
  final TextEditingController percentage;

  CustomTaxViewModel({
    required this.name,
    required this.percentage,
  });
}

class AttributeControllerViewModel {
  TextEditingController label;
  TextEditingController value;

  AttributeControllerViewModel({
    required this.label,
    required this.value,
  });
}

class ServiceCreatePageController extends GetxController {
  bool isNameEntered = true;
  int discountTabbarValue() => discountValue;
  int discountValue = 0;
  int productMethodTabbarValue() => productMethodValue;
  int productMethodValue = 0;

  bool isAddPurchasePrice = false;
  bool isAddExpiryDate = false;
  bool isAddPhoto = false;
  bool isAddSKU = false;
  bool isAddHSN = false;
  bool isAddAttribute = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final newTaxLabelController = TextEditingController();
  final newTaxPercentageController = TextEditingController();
  final productNameController = TextEditingController();
  final productQuantityController = TextEditingController();
  final sellingPriceController = TextEditingController();
  final purchasePriceController = TextEditingController();
  final discountPercentageController = TextEditingController();
  final discountFlatController = TextEditingController();
  final selectTaxController = TextEditingController();
  final trackQtyController = TextEditingController();
  final descriptionController = TextEditingController();
  final photoController = TextEditingController();
  final skuController = TextEditingController();
  final hsnController = TextEditingController();
  final collectionController = TextEditingController();
  final purchaseTaxController = TextEditingController();

  final _selectedDiscountType = DiscountWith.inPurcentage.obs;
  DiscountWith get selectedDiscountType => _selectedDiscountType.value;
  set selectedDiscountType(DiscountWith value) =>
      _selectedDiscountType.value = value;

  final _finalTotalAmount = 0.0.obs;

  double get finalTotalAmount => _finalTotalAmount.value;

  set finalTotalAmount(double value) => _finalTotalAmount.value = value;

  final _selectedTab = 0.obs;

  int get selectedTab => _selectedTab.value;

  set selectedTab(int value) => _selectedTab.value = value;

  final _sellingPriceTaxStatus = Tax.withoutTax.obs;

  Tax get sellingPriceTaxStatus => _sellingPriceTaxStatus.value;

  set sellingPriceTaxStatus(Tax value) => _sellingPriceTaxStatus.value = value;

  final _isPurchasePriceShow = false.obs;

  bool get isPurchasePriceShow => _isPurchasePriceShow.value;

  set isPurchasePriceShow(bool value) => _isPurchasePriceShow.value = value;

  final _purchasePriceTaxStatus = Tax.withoutTax.obs;

  Tax get purchasePriceTaxStatus => _purchasePriceTaxStatus.value;

  set purchasePriceTaxStatus(Tax value) =>
      _purchasePriceTaxStatus.value = value;

  final _sellingPriceTaxPercentage = Rx<double?>(null);

  double? get sellingPriceTaxPercentage => _sellingPriceTaxPercentage.value;

  set sellingPriceTaxPercentage(double? value) =>
      _sellingPriceTaxPercentage.value = value;

  final _purchasePriceTaxPercentage = Rx<double?>(null);

  double? get purchasePriceTaxPercentage => _purchasePriceTaxPercentage.value;

  set purchasePriceTaxPercentage(double? value) =>
      _purchasePriceTaxPercentage.value = value;

  final _taxList = <ProductTax>[].obs;

  List<ProductTax> get taxList => _taxList;

  set taxList(List<ProductTax> value) => _taxList.value = value;

  final _trackQuantity = true.obs;

  bool get trackQuantity => _trackQuantity.value;

  set trackQuantity(bool value) => _trackQuantity.value = value;

  final _collectionList = <ServiceCollectionData>[].obs;

  List<ServiceCollectionData> get collectionList => _collectionList;

  set collectionList(List<ServiceCollectionData> value) =>
      _collectionList.value = value;

  final _attributesList = <String>[].obs;

  List<String> get attributesList => _attributesList;

  set attributesList(List<String> value) => _attributesList.value = value;

  final _appliedAttributes = <AttributeViewModel>[].obs;

  List<AttributeViewModel> get appliedAttributes => _appliedAttributes;

  set appliedAttributes(List<AttributeViewModel> value) =>
      _appliedAttributes.value = value;

  final customTaxControllerList = <CustomTaxViewModel>[].obs;
  final attributesControllerList = <AttributeControllerViewModel>[].obs;

  // final _isButtonEnable = false.obs;
  //
  // bool get isButtonEnable => _isButtonEnable.value;
  //
  // set isButtonEnable(bool value) => _isButtonEnable.value = value;

  final _basePrice = 0.0.obs;

  double get basePrice => _basePrice.value;

  set basePrice(double value) => _basePrice.value = value;

  final _totalTax = 0.0.obs;

  double get totalTax => _totalTax.value;

  set totalTax(double value) => _totalTax.value = value;

  // final _selectedCollection = false.obs;
  //
  // bool get selectedCollection => _selectedCollection.value;
  //
  // set selectedCollection(bool value) => _selectedCollection.value = value;

  final _tileTypeMenuSelected = false.obs;

  bool get tileTypeMenuSelected => _tileTypeMenuSelected.value;

  set tileTypeMenuSelected(bool value) => _tileTypeMenuSelected.value = value;

  final _selectedSellingTaxWithValue = <ProductTax>[].obs;

  List<ProductTax> get selectedSellingTaxWithValue =>
      _selectedSellingTaxWithValue.value;

  set selectedSellingTaxWithValue(List<ProductTax> value) =>
      _selectedSellingTaxWithValue.value = value;

  final _selectedPurchaseTaxWithValue = <PurchaseTax>[].obs;

  List<PurchaseTax> get selectedPurchaseTaxWithValue =>
      _selectedPurchaseTaxWithValue.value;

  set selectedPurchaseTaxWithValue(List<PurchaseTax> value) =>
      _selectedPurchaseTaxWithValue.value = value;

  final _taxWithWithoutList = <Tax>[Tax.withoutTax, Tax.withTax].obs;

  List<Tax> get taxWithWithoutList => _taxWithWithoutList.value;

  set taxWithWithoutList(List<Tax> value) => _taxWithWithoutList.value = value;

  final _gstDataList = <ProductTax>[].obs;

  List<ProductTax> get gstDataList => _gstDataList.value;

  set gstDataList(List<ProductTax> value) => _gstDataList.value = value;

  final _purchaseGstDataList = <PurchaseTax>[].obs;

  List<PurchaseTax> get purchaseGstDataList => _purchaseGstDataList.value;

  set purchaseGstDataList(List<PurchaseTax> value) =>
      _purchaseGstDataList.value = value;

  final _totalPurchaseTax = 0.0.obs;

  get totalPurchaseTax => _totalPurchaseTax.value;

  set totalPurchaseTax(value) => _totalPurchaseTax.value = value;

  final _purchaseGSTTax = PurchaseTax().obs;

  PurchaseTax get purchaseGSTTax => _purchaseGSTTax.value;

  set purchaseGSTTax(PurchaseTax value) => _purchaseGSTTax.value = value;

  final _purchaseBasePrice = 0.0.obs;

  double get purchaseBasePrice => _purchaseBasePrice.value;

  set purchaseBasePrice(double value) => _purchaseBasePrice.value = value;

  final _sellingGSTTax = <String, dynamic>{}.obs;

  Map<String, dynamic> get sellingGSTTax => _sellingGSTTax.value;

  set sellingGSTTax(Map<String, dynamic> value) => _sellingGSTTax.value = value;

  void menuTypeChanged() {
    tileTypeMenuSelected = !tileTypeMenuSelected;
    update();
  }

  // ServiceListPageController serviceListPageController = Get.find();

  String pickedFilePath = '';

  ServiceData? data = Get.arguments[0];
  String fromType = Get.arguments[1];
  final _purchaseTaxList = <PurchaseTax>[].obs;

  List<PurchaseTax> get purchaseTaxList => _purchaseTaxList;

  set purchaseTaxList(List<PurchaseTax> value) =>
      _purchaseTaxList.value = value;

  FocusNode serviceNameFocusNode = FocusNode();
  FocusNode addTaxLblFocusNode = FocusNode();
  FocusNode serviceCollectionFocusNode = FocusNode();

  void onPressedPurchaseTotalTax() {
    totalPurchaseTax = 0.0;
    for (PurchaseTax tax in purchaseTaxList) {
      totalPurchaseTax += double.parse(tax.value.toString());
    }
    purchaseTaxController.text = totalPurchaseTax.toString();
    calculatePurchaseBasePrice(TaxWith.withTax);
    calculateProductFinalAmount();
  }

  addTax() {
    taxList.clear();
    purchaseTaxList.clear();
    for (int i = 0; i < appController.appliedTaxList1.length; i++) {
      if (appController.appliedTaxList1[i].applyTax == true) {
        taxList.add(
          ProductTax(
            id: appController.appliedTaxList1[i].id,
            taxId: appController.appliedTaxList1[i].id,
            label: appController.appliedTaxList1[i].name,
            value: double.parse(
                appController.appliedTaxList1[i].percentage.toString()),
          ),
        );
        purchaseTaxList.add(
          PurchaseTax(
            id: appController.appliedTaxList1[i].id,
            taxId: appController.appliedTaxList1[i].id,
            label: appController.appliedTaxList1[i].name,
            value: double.parse(
                appController.appliedTaxList1[i].percentage.toString()),
          ),
        );
      }
    }
  }

  ScrollController scrollController = ScrollController();

  @override
  void onInit() async {
    FirebaseEvents.setFirebaseEvent('create_service_screen', {});
    log('##### $fromType #####');
    if (data != null) {
      setallFeilds();
    }
    serviceNameFocusNode.requestFocus();
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    addTax();
    getCountryWiseTaxAPI();
    await getAllCollectionOfService();
    // collectionList = appController.collectionList;
    attributesList = appController.attributesList;

    // collectionList = appController.collectionList;
    attributesList = appController.attributesList;

    super.onInit();
  }

  getCountryWiseTaxAPI() async {
    try {
      CountryBaseTaxModel res = await TaxRepository.getCountryBaseTax(
          country:
              appController.selectedBusiness?.address?.country?.toLowerCase() ??
                  '');
      log('CountryBaseTaxModel :- $res');
      // purchaseGstDataList = res.data ?? [];
      gstDataList = res.data ?? [];
      for (var element in gstDataList) {
        purchaseGstDataList.add(PurchaseTax(
            id: element.id,
            label: element.label,
            taxAmount: element.taxAmount,
            taxDeduction: element.taxDeduction,
            taxId: element.taxId,
            value: element.value));
      }
      update();
    } catch (e) {
      log('Get Country Wise Tax API Error :- ${e.toString()}');
    }
  }

  List<ServiceCollectionData> searchedCollectionList = [];

  Future<void> getAllCollectionOfService() async {
    try {
      final res = await ServiceCollectionRepository.getAllCollectionOfService(
          businessId: StorageService.getBusinessId());
      collectionList = res.data ?? [];
      searchedCollectionList = collectionList;
      update();
    } catch (e) {
      log(e.toString());
    }
  }

  TextEditingController searchController = TextEditingController();
  bool isSearchEnable = false;

  searchCollection(String searchText) {
    try {
      if (searchText.isEmpty) {
        searchedCollectionList = collectionList;
      } else {
        searchedCollectionList = collectionList
            .where((element) =>
                element.name!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH COLLECTION ERROR == $e');
    }
  }

  void changeSellingPriceTaxStatus() {
    Get.bottomSheet(
      const ServiceSellingPriceTaxStatusBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void changePurchasePriceTaxStatus() {
    Get.bottomSheet(
      const ServicePurchasePriceTaxStatusBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void selectGST(String taxType) {
    Get.bottomSheet(
      ServiceGSTBottomSheetView(taxType: taxType),
      isScrollControlled: true,
    );
  }

  void selectTax() {
    Get.bottomSheet(
      const ServiceSelectTaxBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void selectPurchaseTax() {
    Get.bottomSheet(
      const SelectServicePurchaseTaxBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void addNewPurchaseTaxPressed() async {
    Get.back();

    // for (var element in taxList) {
    //   if (element.isCustomAdded == true && element.name != '') {
    //     customTaxControllerList.add(
    //       CustomTaxViewModel(
    //         name: TextEditingController(text: element.name),
    //         percentage:
    //             TextEditingController(text: element.percentage.toString()),
    //       ),
    //     );
    //   }
    // }

    if (customTaxControllerList.isEmpty) {
      customTaxControllerList.add(CustomTaxViewModel(
        name: TextEditingController(),
        percentage: TextEditingController(),
      ));
    } else if (customTaxControllerList.last.name.text.isNotEmpty &&
        customTaxControllerList.last.percentage.text.isNotEmpty) {
      customTaxControllerList.add(CustomTaxViewModel(
        name: TextEditingController(),
        percentage: TextEditingController(),
      ));
    }
    await Get.bottomSheet(
      const ServiceAddNewTaxBottomsheetView(type: 'Purchase'),
      isScrollControlled: true,
    );
    selectPurchaseTax();
  }

  void addAttribute() async {
    if (attributesControllerList.isEmpty) {
      attributesControllerList.add(AttributeControllerViewModel(
        label: TextEditingController(),
        value: TextEditingController(),
      ));
    } else if (attributesControllerList.last.label.text.isNotEmpty &&
        attributesControllerList.last.value.text.isNotEmpty) {
      attributesControllerList.add(AttributeControllerViewModel(
        label: TextEditingController(),
        value: TextEditingController(),
      ));
    }

    // for (var element in appliedAttributes) {
    //   if (element.label != '' && element.value != '') {
    //     attributesControllerList.add(AttributeControllerViewModel(
    //       label: TextEditingController(text: element.label),
    //       value: TextEditingController(text: element.value),
    //     ));
    //   }
    // }

    await Get.bottomSheet(
      const ServiceAddAttributeBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void addNewTaxPressed() async {
    Get.back();

    // for (var element in taxList) {
    //   if (element.isCustomAdded == true && element.name != '') {
    //     customTaxControllerList.add(
    //       CustomTaxViewModel(
    //         name: TextEditingController(text: element.name),
    //         percentage:
    //             TextEditingController(text: element.percentage.toString()),
    //       ),
    //     );
    //   }
    // }

    if (customTaxControllerList.isEmpty) {
      customTaxControllerList.add(CustomTaxViewModel(
        name: TextEditingController(),
        percentage: TextEditingController(),
      ));
    } else if (customTaxControllerList.last.name.text.isNotEmpty &&
        customTaxControllerList.last.percentage.text.isNotEmpty) {
      customTaxControllerList.add(CustomTaxViewModel(
        name: TextEditingController(),
        percentage: TextEditingController(),
      ));
    }
    addTaxLblFocusNode.requestFocus();
    await Get.bottomSheet(
      const ServiceAddNewTaxBottomsheetView(
        type: 'Selling',
      ),
      isScrollControlled: true,
    );
    selectTax();
  }

  void onPressedContinue(String type) async {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    if (type == 'Purchase') {
      await pl.show();
      await TaxRepository.createTax(
        data: {
          'business': appController.selectedBusiness!.id,
          'tax': [
            {
              'apply_tax': true,
              'name': newTaxLabelController.text,
              'percentage': double.parse(newTaxPercentageController.text),
            },
          ],
        },
      );
      await appController.getAllTax();
      addTax();
      await pl.hide();
      Get.back();
      newTaxLabelController.clear();
      newTaxPercentageController.clear();
    } else {
      await pl.show();
      await TaxRepository.createTax(
        data: {
          'business': appController.selectedBusiness!.id,
          'tax': [
            {
              'apply_tax': true,
              'name': newTaxLabelController.text,
              'percentage': double.parse(newTaxPercentageController.text),
            },
          ],
        },
      );
      await appController.getAllTax();
      addTax();
      await pl.hide();
      Get.back();
      newTaxLabelController.clear();
      newTaxPercentageController.clear();
    }

    /// === === ORIGINAL === ===
    // for (CustomTaxViewModel element in customTaxControllerList) {
    //   if (element.name.text.isNotEmpty) {
    //     if (type == 'Purchase') {
    //       purchaseTaxList.add(
    //         ProductTax(
    //           label: element.name.text,
    //           value: int.parse(element.percentage.text),
    //           taxAmount: 0,
    //         ),
    //       );
    //     } else {
    //       taxList.add(
    //         ProductTax(
    //           label: element.name.text,
    //           value: int.parse(element.percentage.text),
    //           taxAmount: 0,
    //         ),
    //       );
    //     }
    //   }
    // }
    // customTaxControllerList.clear();
    // Get.back();
  }

  onChnagedTaxAmountPr(String value, TextEditingController controller) {
    if (value.isNotEmpty) {
      if (double.parse(value) >= 100) {
        controller.text = '100';
      }
    }
  }

  void addMoreCustomTaxPressed() {
    if (customTaxControllerList.last.name.text.isEmpty) {
      showSnackBar(
          title: 'Tax',
          message: 'Please enter tax name before adding new tax',
          bgColor: AppColors.red);
    } else if (customTaxControllerList.last.percentage.text.isEmpty) {
      showSnackBar(
          title: 'Tax',
          message: 'Please enter tax percentage before adding new tax',
          bgColor: AppColors.red);
    } else {
      customTaxControllerList.add(CustomTaxViewModel(
        name: TextEditingController(),
        percentage: TextEditingController(),
      ));
    }
  }

  void addMoreAttributePressed() {
    if (attributesControllerList.last.label.text.isEmpty) {
      showSnackBar(
          title: 'Attribute',
          message: 'Please enter label name before adding new attribute.',
          bgColor: AppColors.red);
    } else if (attributesControllerList.last.value.text.isEmpty) {
      showSnackBar(
          title: 'Attribute',
          message: 'Please enter value before adding new attribute.',
          bgColor: AppColors.red);
    } else {
      attributesControllerList.add(AttributeControllerViewModel(
        label: TextEditingController(),
        value: TextEditingController(),
      ));
    }
  }

  void onChangeDiscount(String feildName, String value) {
    if (feildName == 'flatDiscount') {
      discountPercentageController.clear();
    } else {
      if (value.isNotEmpty) {
        if (double.parse(value) >= 100) {
          discountPercentageController.text = '100';
        }
      }
      discountFlatController.clear();
    }
    calculateProductFinalAmount();
    update();
    // onChnagedVal();
  }

  //
  // void selectTaxFromList(int index) {
  //   var x = taxList[index];
  //   x.isSelected = !x.isSelected;
  //   taxList[index] = x;
  // }

  void selectCollection() async {}

  void onAddPressed() async {
    if (collectionList.any((e) => e.isSelected == true)) {
      collectionController.text = collectionList
          .where((element) => element.isSelected == true)
          .toList()
          .map((e) => e.name)
          .toList()
          .join(', ');
    } else {
      collectionController.clear();
    }
    Get.back();
    update();
  }

  void continueAttributePressed() {
    for (var element in attributesControllerList) {
      if (element.label.text != '' && element.value.text != '') {
        appliedAttributes.add(
          AttributeViewModel(
            label: element.label.text,
            value: element.value.text,
            isSelected: true,
            isCustomAdded: false,
          ),
        );
      }
    }
    Get.back();
  }

  void onPressedTotalTax() {
    totalTax = 0.0;
    totalTax = double.parse('${selectedSellingTaxWithValue.last.value ?? '0'}');
    // for (var tax in taxList) {
    //   totalTax += double.parse(tax.value.toString());
    //   // if (tax.isSelected) {
    //   //   log('${double.parse(tax.value.toString())}');
    //   //   totalTax += double.parse(tax.value.toString());
    //   // }
    // }
    // if (sellingGSTTax.isNotEmpty) {
    //   totalTax += sellingGSTTax['value'];
    // }
    selectTaxController.text = totalTax.toString();
    calculateProductFinalAmount();
    calculatebasePrice(TaxWith.withTax);
  }

  calculatePurchaseBasePrice(TaxWith taxWith) {
    if (taxWith == TaxWith.withTax) {
      if (purchasePriceController.text.isNotEmpty &&
          purchaseTaxController.text.isNotEmpty) {
        double price = double.parse(purchasePriceController.text);
        double tax = 0.0;
        for (var element in selectedPurchaseTaxWithValue) {
          tax += element.value ?? 0.0;
        }
        double finalTax = tax / 100;
        double bPrice = price / (1 + finalTax);
        purchaseBasePrice = bPrice;
      }
    } else {
      purchaseBasePrice = 0.0;
    }
    // if (purchasePriceController.text.isNotEmpty) {
    //   if (taxWith == TaxWith.withTax) {
    //     double? price = double.parse(purchasePriceController.text);
    //     double tax =
    //         purchaseGSTTax.isNotEmpty ? purchaseGSTTax['value']!.toDouble() : 0;
    //     double finalTax = tax / 100;
    //     double bPrice = price / (1 + finalTax);
    //     purchaseBasePrice = bPrice;
    //   } else {
    //     double purchasePrice = double.parse(purchasePriceController.text);
    //     purchaseBasePrice = purchasePrice;
    //   }
    // } else {
    //   purchaseBasePrice = 0.0;
    // }

    log('PURCHASE BASE PRICE - $purchaseBasePrice');
    update();
  }

  onAttributeDeletePressed(int index) {
    appliedAttributes.removeAt(index);
  }

  void addPhotoClicked() async {
    pickedFilePath = await FileService.pickFileBottomsheet() ?? '';
    photoController.text = pickedFilePath;
    update();
    // photoController.text = pickedFilePath.split('/').last;

    calculatebasePrice(TaxWith.withTax);
    // onChnagedVal();
  }

  // bool checkCreateButtonEnable() {
  //   log('${photoController.text.isEmpty || productNameController.text.isEmpty || descriptionController.text.isEmpty || sellingPriceController.text.isEmpty || purchasePriceController.text.isEmpty || productQuantityController.text.isEmpty || (discountFlatController.text.isEmpty && discountPercentageController.text.isEmpty) || collectionList.isEmpty}');
  //   if (photoController.text.isEmpty ||
  //       productNameController.text.isEmpty ||
  //       descriptionController.text.isEmpty ||
  //       sellingPriceController.text.isEmpty ||
  //       purchasePriceController.text.isEmpty ||
  //       productQuantityController.text.isEmpty ||
  //       (discountFlatController.text.isEmpty &&
  //           discountPercentageController.text.isEmpty)) {
  //     return false;
  //   }
  //   return true;
  // }
  //
  // onChnagedVal() {
  //   isButtonEnable = checkCreateButtonEnable();
  //   calculateProductFinalAmount();
  //   update();
  // }

  void createService(ProgressLoader pl) async {
    /*if (productNameController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please Enter Service Name',
          bgColor: AppColors.red);
    } else if (sellingPriceController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please Enter Selling Price',
          bgColor: AppColors.red);
    } else if (sellingPriceTaxStatus == Tax.withTax &&
        selectTaxController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please select selling tax',
          bgColor: AppColors.red);
    } else if (productQuantityController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please Enter Quantity',
          bgColor: AppColors.red);
    }
    */ /*else if (purchasePriceController.text.isEmpty) {
      Get.snackbar('Service', 'Please Enter Purchase Price');
    }*/ /*
    else if (purchasePriceTaxStatus == Tax.withTax &&
        purchaseTaxController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please Select Purchase Tax',
          bgColor: AppColors.red);
    } else
    //  if (collectionController.text.isEmpty) {
    //   Get.snackbar('Service', 'Please Select Collection');
    // } else
    {*/
    await pl.show();

    num finalPrice = 0;
    num priceWithDiscount = 0;
    num sellingPrice = 0;
    num purchasePrice = 0;

    if (sellingPriceController.text.isNotEmpty) {
      finalPrice = double.parse(sellingPriceController.text.isEmpty
          ? '0'
          : sellingPriceController.text.toString());

      if (discountFlatController.text.isEmpty &&
          discountPercentageController.text.isEmpty) {
        priceWithDiscount = finalPrice;
      } else {
        if (discountFlatController.text.isEmpty) {
          priceWithDiscount = finalPrice -
              (finalPrice *
                  (double.parse(discountPercentageController.text) / 100));
        } else {
          priceWithDiscount =
              finalPrice - double.parse(discountFlatController.text);
        }
      }
      log('priceWithDiscount :- $priceWithDiscount');

      if (selectTaxController.text.isNotEmpty) {
        double tax = 0.0;
        for (var element in selectedSellingTaxWithValue) {
          tax += element.value!;
        }
        log('Tax :-- $tax');
        double finalTax = tax / 100;
        double bPrice = (priceWithDiscount * (tax / 100));
        priceWithDiscount += bPrice;
        sellingPrice = priceWithDiscount;
      } else {
        sellingPrice = priceWithDiscount;
      }
    }

    log('sellingPrice :- $sellingPrice');

    if (purchasePriceController.text.isNotEmpty) {
      if (purchaseTaxController.text.isNotEmpty) {
        double tax = 0.0;
        for (var element in selectedPurchaseTaxWithValue) {
          tax += element.value ?? 0.0;
        }
        double finalTax = tax / 100;
        double bPrice =
            (double.parse(purchasePriceController.text) * (tax / 100));
        purchasePrice = double.parse(purchasePriceController.text) + bPrice;
      } else {
        purchasePrice = double.parse(purchasePriceController.text);
      }

      log('purchasePrice :- $purchasePrice');
    }

    if (sellingGSTTax.isNotEmpty) {
      if (taxList.isNotEmpty) {
        taxList.last.label == 'GST' ? taxList.removeLast() : null;
      }
      taxList.add(
        ProductTax(
          label: '${sellingGSTTax['label']} ${sellingGSTTax['value']}%',
          value: sellingGSTTax['value'].toDouble(),
        ),
      );
    }

    List<Map<String, dynamic>> taxListtt = [];

    for (var element in selectedSellingTaxWithValue) {
      taxListtt.add({
        'id': element.id,
        'label': element.label,
        'value': element.value,
        'taxAmount': 0,
      });
    }

    List<Map<String, dynamic>> purchaseTaxList = [];

    for (var element in selectedPurchaseTaxWithValue) {
      purchaseTaxList.add({
        'id': element.id,
        'label': element.label,
        'value': element.value,
        'taxAmount': element.taxAmount?.toString() ?? 0.0,
      });
    }

    // Map<String, dynamic> purchaseTax = {};
    // if (purchaseGSTTax.isNotEmpty) {
    //   purchaseTax['label'] =
    //       '${purchaseGSTTax['label']} ${purchaseGSTTax['value']}%';
    //   purchaseTax['value'] = purchaseGSTTax['value'];
    //   purchaseTax['taxAmount'] = purchaseGSTTax['taxAmount'];
    // } else {
    //   purchaseTax['label'] = 'None';
    //   purchaseTax['value'] = 0.0;
    //   purchaseTax['taxAmount'] = 0;
    // }

    List<Map<String, dynamic>> sellingTaxList = [];

    for (var element in selectedSellingTaxWithValue) {
      sellingTaxList.add({
        'id': element.id,
        'label': element.label,
        'value': element.value,
        'taxAmount': element.taxAmount?.toString() ?? 0.0,
      });
    }
    List<Map<String, dynamic>> purchaseTaxxList = [];

    for (var element in selectedPurchaseTaxWithValue) {
      purchaseTaxxList.add({
        'id': element.id,
        'label': element.label,
        'value': element.value,
        'taxAmount': element.taxAmount?.toString() ?? 0.0,
      });
    }

    try {
      Map<String, dynamic> createServiceData = {
        /*if (photoController.text.isNotEmpty)*/
        'thumbnail': photoController.text.isEmpty
            ? ''
            : await MultipartFile.fromFile(photoController.text),
        'business': StorageService.getBusinessId(),
        if (productNameController.text.isNotEmpty)
          'title': productNameController.text,
        if (descriptionController.text.isNotEmpty)
          'description': descriptionController.text,
        if (sellingPriceController.text.isNotEmpty)
          'sellingPrice': sellingPrice.toString(),
        if (sellingPriceController.text.isNotEmpty)
          'basePrice': sellingPriceController.text,
        'priceWithDiscount': sellingPrice.toString(),
        if (discountFlatController.text.isNotEmpty ||
            discountPercentageController.text.isNotEmpty)
          'discount':
              '{"type": ${discountFlatController.text.isEmpty ? '"percentage"' : '"fixed"'},"value":${discountFlatController.text.isEmpty ? double.parse(discountPercentageController.text).toString() : '0'},"discountAmount":${discountFlatController.text.isEmpty ? (finalPrice * (double.parse(discountPercentageController.text) / 100)).toString() : discountFlatController.text}}',
        'purchasePrice': (purchasePriceController.text.isNotEmpty)
            ? purchasePrice.toString()
            : sellingPrice.toString(),
        'purchaseBasePrice': (purchasePriceController.text.isEmpty)
            ? sellingPriceController.text
            : purchasePriceController.text,
        if (sellingTaxList.isNotEmpty) 'taxes': jsonEncode(sellingTaxList),
        if (purchaseTaxList.isNotEmpty)
          'purchaseTax': jsonEncode(purchaseTaxxList),
        'quantity': (productQuantityController.text == ''
            ? '0'
            : productQuantityController.text),
        if (finalTotalAmount != 0.0) 'finalPrice': finalTotalAmount.toString(),
        if (collectionController.text.isNotEmpty)
          'serviceGroup': collectionList
              .where((element) => element.isSelected == true)
              .toList()
              .map((e) => '"${e.id}"')
              .toList()
              .toString()
      };
      await ServiceRepository.createService(data: createServiceData);
      await appController.getAllServicesOfCurrentBusiness();
      await pl.hide();
      update();
      ServiceListPageController serviceListPageController = Get.find();
      serviceListPageController.update();
      if (fromType == 'Invoice') {
        serviceListPageController.serviceList.first.selectedQuantity = 1;
        serviceListPageController.createInvoicePageController.selectedServices
            .add(serviceListPageController.serviceList.first);
        serviceListPageController.createInvoicePageController
            .calculationServiceSubTotal();
      } else if (fromType == 'Estimate') {
        serviceListPageController.serviceList.first.selectedQuantity = 1;
        serviceListPageController.createEstimatePageController.selectedServices
            .add(serviceListPageController.serviceList.first);
        serviceListPageController.createEstimatePageController
            .calculationServiceSubTotal();
      }
      serviceListPageController.setService();
      if (fromType != 'Inventory') {
        Get.back();
      }
      Get.back();
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE SERVICE == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Service',
        message: e.response?.data['message'] ?? 'Something went wrong',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE SERVICE == ERROR == $e');
    }
  }

  // }

  setallFeilds() {
    photoController.text = data?.thumbnail ?? '';
    pickedFilePath = data!.thumbnail ?? '';
    productNameController.text = data?.title ?? '';
    descriptionController.text = data?.description ?? '';
    sellingPriceController.text = data?.basePrice?.toString() ?? '';
    sellingPriceTaxStatus =
        (data!.taxes!.isEmpty) ? Tax.withoutTax : Tax.withTax;
    purchasePriceController.text = data?.purchaseBasePrice.toString() ?? '';
    isPurchasePriceShow = true;
    totalPurchaseTax = double.parse('${purchaseGSTTax.value ?? 0.0}');
    purchaseTaxController.text = totalPurchaseTax.toString();
    purchasePriceTaxStatus =
        (purchaseGSTTax.value == null) ? Tax.withoutTax : Tax.withTax;
    productQuantityController.text = '${data?.quantity ?? ''}';
    if (data?.discount?.type == 'fixed') {
      discountFlatController.text =
          data?.discount?.discountAmount.toString() ?? '';
      selectedDiscountType = DiscountWith.inAmount;
      discountValue = 1;
    } else {
      discountPercentageController.text =
          data?.discount?.value.toString() ?? '';
      selectedDiscountType = DiscountWith.inPurcentage;
      discountValue = 0;
    }
    for (var i = 0; i < collectionList.length; i++) {
      if (data?.serviceGroup != null) {
        for (var i = 0; i < data!.serviceGroup!.length; i++) {
          if (data!.serviceGroup![i] == collectionList[i].id) {
            collectionList[i].isSelected = true;
          }
        }
      }
    }
    collectionController.text = collectionList
        .where((element) => element.isSelected == true)
        .toList()
        .map((e) => e.name)
        .toList()
        .join(', ');
    if (data?.taxes != null) {
      for (var i = 0; i < data!.taxes!.length; i++) {
        totalTax += data?.taxes?[i].value ?? 0;
        selectedSellingTaxWithValue.add(ProductTax(
          label: data?.taxes?[i].label?.toString() ?? '',
          value: data?.taxes?[i].value == null
              ? null
              : double.parse(data?.taxes?[i].value?.toString() ?? '0.0'),
          isSelected: true,
          id: data?.taxes?[i].id ?? '',
        ));
        selectTaxController.text = selectedSellingTaxWithValue
            .where((element) => element.isSelected == true)
            .toList()
            .map((e) => e.value)
            .toList()
            .join('%, ');
        selectTaxController.text = '${selectTaxController.text}%';
        sellingPriceTaxStatus = Tax.withTax;
      }
    }
    isPurchasePriceShow = true;
    if (data?.purchaseTax != null) {
      for (var i = 0; i < data!.purchaseTax!.length; i++) {
        totalPurchaseTax += data?.purchaseTax![i].value;
        selectedPurchaseTaxWithValue.add(
          PurchaseTax(
            id: data?.purchaseTax?[i].id ?? '',
            label: data?.purchaseTax?[i].label?.toString() ?? '',
            value: data?.purchaseTax?[i].value == null
                ? null
                : double.parse(
                    data?.purchaseTax?[i].value?.toString() ?? '0.0'),
            isSelected: true,
          ),
        );
        purchaseTaxController.text = selectedPurchaseTaxWithValue
            .where((element) => element.isSelected == true)
            .toList()
            .map((e) => e.value)
            .toList()
            .join('%, ');
        purchaseTaxController.text = '${purchaseTaxController.text}%';
        purchasePriceTaxStatus = Tax.withTax;
      }
    }
    calculateProductFinalAmount();
    calculatebasePrice(TaxWith.withTax);
    calculatePurchaseBasePrice(TaxWith.withTax);
    update();
  }

  updateService(ProgressLoader pl) async {
    if (productNameController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please Enter Service Name',
          bgColor: AppColors.red);
    } else if (sellingPriceController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please Enter Selling Price',
          bgColor: AppColors.red);
    } /*else if (sellingPriceTaxStatus == Tax.withTax && totalTax == 0.0) {
      showSnackBar(
          title: 'Product',
          message: 'Please select selling tax',
          bgColor: AppColors.red);
    } else if (purchasePriceTaxStatus == Tax.withTax && totalPurchaseTax == 0) {
      showSnackBar(
          title: 'Service',
          message: 'Please select purchase tax',
          bgColor: AppColors.red);
    }*/
    else if (productQuantityController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please Enter Quantity',
          bgColor: AppColors.red);
    } else if (purchasePriceController.text.isEmpty) {
      showSnackBar(
          title: 'Service',
          message: 'Please Enter Purchase Price',
          bgColor: AppColors.red);
    } else {
      await pl.show();

      num finalPrice = 0;
      num priceWithDiscount = 0;
      num sellingPrice = 0;
      num purchasePrice = 0;

      if (sellingPriceController.text.isNotEmpty) {
        finalPrice = double.parse(sellingPriceController.text.isEmpty
            ? '0'
            : sellingPriceController.text.toString());

        if (discountFlatController.text.isEmpty &&
            discountPercentageController.text.isEmpty) {
          priceWithDiscount = finalPrice;
        } else {
          if (discountFlatController.text.isEmpty) {
            priceWithDiscount = finalPrice -
                (finalPrice *
                    (double.parse(discountPercentageController.text) / 100));
          } else {
            priceWithDiscount =
                finalPrice - double.parse(discountFlatController.text);
          }
        }
        log('priceWithDiscount :- $priceWithDiscount');

        if (selectTaxController.text.isNotEmpty) {
          double tax = 0.0;
          for (var element in selectedSellingTaxWithValue) {
            tax += element.value!;
          }
          log('Tax :-- $tax');
          double finalTax = tax / 100;
          double bPrice = (priceWithDiscount * (tax / 100));
          priceWithDiscount += bPrice;
          sellingPrice = priceWithDiscount;
        } else {
          sellingPrice = priceWithDiscount;
        }
      }

      log('sellingPrice :- $sellingPrice');

      if (purchasePriceController.text.isNotEmpty) {
        if (purchaseTaxController.text.isNotEmpty) {
          double tax = 0.0;
          for (var element in selectedPurchaseTaxWithValue) {
            tax += element.value ?? 0.0;
          }
          double finalTax = tax / 100;
          double bPrice =
              (double.parse(purchasePriceController.text) * (tax / 100));
          purchasePrice = double.parse(purchasePriceController.text) + bPrice;
        } else {
          purchasePrice = double.parse(purchasePriceController.text);
        }

        log('purchasePrice :- $purchasePrice');
      }
      /*List<Map<String, dynamic>> taxFinalList = [];
      for (var element in taxList) {
        taxFinalList.add({
          'id': element.id,
          'label': element.label,
          'value': element.value,
          'taxAmount': 0,
        });
      }*/

      List<Map<String, dynamic>> sellingTaxList = [];

      for (var element in selectedSellingTaxWithValue) {
        sellingTaxList.add({
          'id': element.id,
          'label': element.label,
          'value': element.value,
          'taxAmount': element.taxAmount,
        });
      }
      List<Map<String, dynamic>> purchaseTaxList = [];

      for (var element in selectedPurchaseTaxWithValue) {
        purchaseTaxList.add({
          'id': element.id,
          'label': element.label,
          'value': element.value,
          'taxAmount': element.taxAmount,
        });
      }

      Map<String, dynamic> serviceData = {
        'business': appController.selectedBusiness?.id,
        if (photoController.text.isNotEmpty)
          if (photoController.text.startsWith('http') == false)
            'thumbnail': await MultipartFile.fromFile(photoController.text),
        if (productNameController.text.isNotEmpty)
          'title': productNameController.text,
        'description': descriptionController.text,
        'sellingPrice': sellingPrice.toString(),
        if (sellingPriceController.text.isNotEmpty)
          'basePrice': sellingPriceController.text,
        'priceWithDiscount': sellingPrice.toString(),
        'discount':
            '{"type": ${discountFlatController.text.isEmpty ? '"percentage"' : '"fixed"'},"value":${discountFlatController.text.isEmpty ? double.parse(discountPercentageController.text.isEmpty ? '0' : discountPercentageController.text).toString() : '0'},"discountAmount":${discountFlatController.text.isEmpty ? (finalPrice * (double.parse(discountPercentageController.text.isEmpty ? '0' : discountPercentageController.text) / 100)).toString() : discountFlatController.text}}',
        'purchasePrice': (purchasePriceController.text.isNotEmpty)
            ? purchasePrice.toString()
            : sellingPrice.toString(),
        'purchaseBasePrice': (purchasePriceController.text.isEmpty)
            ? sellingPriceController.text
            : purchasePriceController.text,
        'taxes': jsonEncode(sellingTaxList),
        'purchaseTax': jsonEncode(purchaseTaxList),
        if (productQuantityController.text.isNotEmpty)
          'quantity': productQuantityController.text,
        'finalPrice': finalTotalAmount.toString(),
        if (collectionController.text.isNotEmpty)
          'serviceGroup': collectionList
              .where((element) => element.isSelected == true)
              .toList()
              .map((e) => '"${e.id}"')
              .toList()
              .toString()
      };

      try {
        await ServiceRepository.updateService(
            serviceId: data!.id!, data: serviceData);
        await appController.getAllServicesOfCurrentBusiness();
        if (fromType == 'Inventory') {
          ServiceListPageController serviceListPageController = Get.find();
          await serviceListPageController.getAllCollectionOfService();
        }
        await pl.hide();
        if (fromType == 'Invoice') {
          CreateInvoicePageController invoiceController = Get.find();
          int index = invoiceController.selectedServices.indexOf(data!);
          int selectedQty = invoiceController
                  .selectedServices[index].selectedQuantity
                  ?.toInt() ??
              0;
          invoiceController.selectedServices[index] = appController
              .businessServices
              .firstWhere((e) => e.id == data?.id);
          invoiceController.selectedServices[index].selectedQuantity =
              selectedQty;

          invoiceController.isAddDiscount = false;
          invoiceController.discountController.clear();
          invoiceController.flatAmountController.clear();
          invoiceController.totalDiscount = 0.0;
          invoiceController.update();
          invoiceController.calculationServiceSubTotal();
          invoiceController.onChangedDiscountValue(
              (invoiceController.totalProductSubTotal +
                  invoiceController.totalServiceSubTotal),
              '0',
              'discount');

          invoiceController.update();
        } else if (fromType == 'Estimate') {
          CreateEstimatePageController estimateController = Get.find();
          int index = estimateController.selectedServices.indexOf(data!);
          int selectedQty = estimateController
                  .selectedServices[index].selectedQuantity
                  ?.toInt() ??
              0;
          estimateController.selectedServices[index] = appController
              .businessServices
              .firstWhere((e) => e.id == data?.id);
          estimateController.selectedServices[index].selectedQuantity =
              selectedQty;

          estimateController.isAddDiscount = false;
          estimateController.discountController.clear();
          estimateController.flatAmountController.clear();
          estimateController.totalDiscount = 0.0;
          estimateController.update();
          estimateController.calculationServiceSubTotal();
          estimateController.onChangedDiscountValue(
              (estimateController.totalProductSubTotal +
                  estimateController.totalServiceSubTotal),
              '0',
              'discount');
          estimateController.update();
        } else if (fromType == 'Inventory') {
          ServiceListPageController serviceListController = Get.find();
          if (serviceListController.data == 'Invoice') {
            CreateInvoicePageController invoiceController = Get.find();
            await invoiceController.setServices();
            invoiceController.isAddDiscount = false;
            invoiceController.discountController.clear();
            invoiceController.flatAmountController.clear();
            invoiceController.totalDiscount = 0.0;
            invoiceController.calculationServiceSubTotal();
            invoiceController.onChangedDiscountValue(
                (invoiceController.totalProductSubTotal +
                    invoiceController.totalServiceSubTotal),
                '0',
                'discount');
          } else if (serviceListController.data == 'Estimate') {
            CreateEstimatePageController estimateController = Get.find();
            await estimateController.setServices();
            estimateController.isAddDiscount = false;
            estimateController.discountController.clear();
            estimateController.flatAmountController.clear();
            estimateController.totalDiscount = 0.0;
            estimateController.calculationServiceSubTotal();
            estimateController.onChangedDiscountValue(
                (estimateController.totalProductSubTotal +
                    estimateController.totalServiceSubTotal),
                '0',
                'discount');
          }
        }
        Get.back();
        // Get.back();
      } catch (e) {
        await pl.hide();
        log('UPDATE SERVICE ERROR == = =$e');
      }
    }
  }

  void onChangedTick(ServiceCollectionData collection, bool val) {
    collection.isSelected = val;
    update();
  }

  onPressedBack() {
    // for (var i = 0; i < collectionList.length; i++) {
    //   if (collectionList[i].isSelected!) {
    //     collectionList[i].isSelected = !collectionList[i].isSelected!;
    //   }
    // }
    Get.back();
  }

  calculateProductFinalAmount() {
    finalTotalAmount = 0.0;
    if (sellingPriceController.text.isNotEmpty) {
      finalTotalAmount += double.parse(sellingPriceController.text);

      if (discountFlatController.text.isEmpty &&
          discountPercentageController.text.isEmpty) {
      } else {
        if (discountFlatController.text.isEmpty) {
          finalTotalAmount -= (finalTotalAmount *
              (double.parse(discountPercentageController.text) / 100));
        } else {
          finalTotalAmount -= double.parse(discountFlatController.text);
        }
      }
    }

    if (selectTaxController.text.isNotEmpty) {
      // if (sellingPriceTaxStatus == Tax.withTax) {

      double tax = 0.0;
      for (var element in selectedSellingTaxWithValue) {
        tax += element.value ?? 0.0;
      }
      finalTotalAmount += (finalTotalAmount * (tax / 100));
      // }

      // if (productQuantityController.text.isNotEmpty) {
      //   finalTotalAmount *= double.parse(productQuantityController.text);
      // }
    }
    log('finalTotalAmount :- $finalTotalAmount');
    update();
  }

  calculatebasePrice(TaxWith taxWith) {
    // if (sellingPriceController.text.isNotEmpty &&
    //     selectTaxController.text.isNotEmpty) {
    //   if (taxWith == TaxWith.withTax) {
    //     double? price = double.parse(sellingPriceController.text);
    //     double? sellingTotalTax = double.parse(selectTaxController.text);
    //     double tax = sellingTotalTax;
    //     double finalTax = tax / 100;
    //     double bPrice = price / (1 + finalTax);
    //     basePrice = bPrice;
    //   } else {
    //     double sellingPrice = double.parse(purchasePriceController.text);
    //     basePrice = sellingPrice;
    //   }
    // } else {
    //   basePrice = 0.0;
    // }
    log('SELLING BASE PRICE - $basePrice');
    update();
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      if (type == 'Purchase Tax') {
        if (purchasePriceTaxStatus == Tax.withTax &&
            purchasePriceController.text.isNotEmpty &&
            (purchaseGSTTax.value == null && purchaseTaxList.isEmpty)) {
          return '$type is Required';
        }
      } else {
        return '$type is Required';
      }
    } else if (type == 'Selling Price' && double.parse(val) == 0) {
      return 'Price can\'t be 0';
    } /*else if (type == 'Selling Tax' &&
        sellingPriceTaxStatus == Tax.withTax &&
        selectTaxController.text.isEmpty) {
      return 'Selling tax is Required';
    }*/
    else if (type == 'Quantity' && int.parse(val.toString()) == 0) {
      return 'Quantity can\'t be 0';
    }
    return null;
  }

  void onSaveSelectedTax() {
    selectedSellingTaxWithValue.clear();
    for (var element in taxList) {
      if (element.isSelected == true) {
        selectedSellingTaxWithValue.add(element);
      }
    }
    for (var element in gstDataList) {
      if (element.isSelected == true) {
        selectedSellingTaxWithValue.add(element);
      }
    }

    selectTaxController.text = selectedSellingTaxWithValue
        .where((element) => element.isSelected == true)
        .toList()
        .map((e) => e.value)
        .toList()
        .join('%, ');
    if (selectTaxController.text.isNotEmpty) {
      selectTaxController.text = '${selectTaxController.text}%';
    }
    calculateProductFinalAmount();
    Get.back();
  }

  void onSavePurchaseSelectedTax() {
    selectedPurchaseTaxWithValue.clear();
    for (var element in purchaseTaxList) {
      if (element.isSelected == true) {
        selectedPurchaseTaxWithValue.add(element);
      }
    }
    for (var element in purchaseGstDataList) {
      if (element.isSelected == true) {
        selectedPurchaseTaxWithValue.add(element);
      }
    }

    purchaseTaxController.text = selectedPurchaseTaxWithValue
        .where((element) => element.isSelected == true)
        .toList()
        .map((e) => e.value)
        .toList()
        .join('%, ');
    if (purchaseTaxController.text.isNotEmpty) {
      purchaseTaxController.text = '${purchaseTaxController.text}%';
    }
    calculatePurchaseBasePrice(TaxWith.withTax);
    Get.back();
  }
}
