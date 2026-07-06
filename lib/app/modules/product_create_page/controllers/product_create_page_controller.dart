import 'dart:convert';

import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/country_base_tax_model.dart';
import '../../../data/models/product_collection_response_model.dart';
import '../../../data/models/unit_model.dart';
import '../../../data/repositories/product_collection_repository.dart';
import '../../../data/repositories/product_repository.dart';
import '../../../data/repositories/tax_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/firebase_events.dart';
import '../../create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
import '../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../product_list_page/controllers/product_list_page_controller.dart';
import '../../quick_report/controllers/quick_report_controller.dart';
import '../views/product_create_page_view.dart';
import '../views/product_unit_bottomsheet.dart';

enum TaxWith {
  withTax('With Tax'),
  withoutTax('Without Tax');

  final String name;

  const TaxWith(this.name);
}

class TaxViewModel {
  final String name;
  final String percentage;
  final bool isCustomAdded;
  bool isSelected;

  TaxViewModel({
    required this.name,
    required this.percentage,
    this.isSelected = false,
    this.isCustomAdded = false,
  });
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

class ProductCreatePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  bool isNameEntered = true;

  // late TabController tabController;
  int discountTabbarValue() => discountValue;
  int discountValue = 0;

  int productMethodTabbarValue() => productMethodValue;
  int productMethodValue = 0;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final newTaxLabelController = TextEditingController();
  final newTaxPercentageController = TextEditingController();
  final productNameController = TextEditingController();
  TextEditingController productUnitController =
      TextEditingController(text: 'Pieces (Pcs)');
  TextEditingController productUnitSearchController = TextEditingController();
  TextEditingController productQtyController = TextEditingController();
  final sellingPriceController = TextEditingController();
  final purchasePriceController = TextEditingController();
  final discountPercentageController = TextEditingController();
  final discountFlatController = TextEditingController();
  final descriptionController = TextEditingController();
  final photoController = TextEditingController();
  final skuController = TextEditingController();
  final hsnController = TextEditingController();
  final collectionController = TextEditingController();

  // final selectTaxController = TextEditingController();
  final sellingTaxController = TextEditingController();
  final purchaseTaxController = TextEditingController();
  final trackQuantityController = TextEditingController();
  final justTheTooltipController = JustTheController();
  final expiryDateController = TextEditingController();
  final searchCollectionController = TextEditingController();

  FocusNode productSelectionFocusNode = FocusNode();
  FocusNode productUnitSearchFocusNode = FocusNode();

  final _finalTotalAmount = 0.0.obs;

  double get finalTotalAmount => _finalTotalAmount.value;

  set finalTotalAmount(double value) => _finalTotalAmount.value = value;

  final _purchaseBasePrice = 0.0.obs;

  double get purchaseBasePrice => _purchaseBasePrice.value;

  set purchaseBasePrice(double value) => _purchaseBasePrice.value = value;

  final _basePrice = 0.0.obs;

  double get basePrice => _basePrice.value;

  set basePrice(double value) => _basePrice.value = value;

  final _sellingPriceTaxStatus = TaxWith.withoutTax.obs;

  TaxWith get sellingPriceTaxStatus => _sellingPriceTaxStatus.value;

  set sellingPriceTaxStatus(TaxWith value) =>
      _sellingPriceTaxStatus.value = value;

  final _purchasePriceTaxStatus = TaxWith.withoutTax.obs;

  TaxWith get purchasePriceTaxStatus => _purchasePriceTaxStatus.value;

  set purchasePriceTaxStatus(TaxWith value) =>
      _purchasePriceTaxStatus.value = value;

  final _sellingPriceTaxPercentage = Rx<double?>(null);

  double? get sellingPriceTaxPercentage => _sellingPriceTaxPercentage.value;

  set sellingPriceTaxPercentage(double? value) =>
      _sellingPriceTaxPercentage.value = value;

  final _purchasePriceTaxPercentage = Rx<double?>(null);

  double? get purchasePriceTaxPercentage => _purchasePriceTaxPercentage.value;

  set purchasePriceTaxPercentage(double? value) =>
      _purchasePriceTaxPercentage.value = value;

  // final _selectedCollection = false.obs;
  // bool get selectedCollection => _selectedCollection.value;
  // set selectedCollection(bool value) => _selectedCollection.value = value;

  // final _totalTax = 0.0.obs;
  // get totalTax => _totalTax.value;
  // set totalTax(value) => _totalTax.value = value;

  final _isCollectionSearchEneble = false.obs;

  bool get isCollectionSearchEneble => _isCollectionSearchEneble.value;

  set isCollectionSearchEneble(bool value) =>
      _isCollectionSearchEneble.value = value;

  final _totalPurchaseTax = 0.0.obs;

  get totalPurchaseTax => _totalPurchaseTax.value;

  set totalPurchaseTax(value) => _totalPurchaseTax.value = value;

  final _totalSellingTax = 0.0.obs;

  get totalSellingTax => _totalSellingTax.value;

  set totalSellingTax(value) => _totalSellingTax.value = value;

  final _sellingGSTTax = <String, dynamic>{}.obs;

  Map<String, dynamic> get sellingGSTTax => _sellingGSTTax.value;

  set sellingGSTTax(Map<String, dynamic> value) => _sellingGSTTax.value = value;

  final _purchaseGSTTax = ProductTax().obs;

  ProductTax get purchaseGSTTax => _purchaseGSTTax.value;

  set purchaseGSTTax(ProductTax value) => _purchaseGSTTax.value = value;

  final _taxList = <ProductTax>[].obs;

  List<ProductTax> get taxList => _taxList;

  set taxList(List<ProductTax> value) => _taxList.value = value;

  final _purchaseTaxList = <PurchaseTax>[].obs;

  List<PurchaseTax> get purchaseTaxList => _purchaseTaxList;

  set purchaseTaxList(List<PurchaseTax> value) =>
      _purchaseTaxList.value = value;

  final _trackQuantity = true.obs;

  bool get trackQuantity => _trackQuantity.value;

  set trackQuantity(bool value) => _trackQuantity.value = value;

  final _collectionList = <ProductCollectionData>[].obs;

  List<ProductCollectionData> get collectionList => _collectionList;

  set collectionList(List<ProductCollectionData> value) =>
      _collectionList.value = value;

  final _attributesList = <String>[].obs;

  List<String> get attributesList => _attributesList;

  set attributesList(List<String> value) => _attributesList.value = value;

  final _appliedAttributes = <Attribute>[].obs;

  List<Attribute> get appliedAttributes => _appliedAttributes;

  set appliedAttributes(List<Attribute> value) =>
      _appliedAttributes.value = value;

  final _isButtonEnable = false.obs;

  bool get isButtonEnable => _isButtonEnable.value;

  set isButtonEnable(bool value) => _isButtonEnable.value = value;

  final customTaxControllerList = <CustomTaxViewModel>[].obs;
  final attributesControllerList = <AttributeControllerViewModel>[].obs;

  final _tileTypeMenuSelected = false.obs;

  bool get tileTypeMenuSelected => _tileTypeMenuSelected.value;

  set tileTypeMenuSelected(bool value) => _tileTypeMenuSelected.value = value;

  final _isPurchasePriceShow = false.obs;

  bool get isPurchasePriceShow => _isPurchasePriceShow.value;

  set isPurchasePriceShow(bool value) => _isPurchasePriceShow.value = value;

  final _selectedTab = 0.obs;

  int get selectedTab => _selectedTab.value;

  set selectedTab(int value) => _selectedTab.value = value;

  final _expiryDate = Rx<DateTime?>(null);

  DateTime? get expiryDate => _expiryDate.value;

  set expiryDate(DateTime? value) => _expiryDate.value = value;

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

  final _taxWithWithoutList =
      <TaxWith>[TaxWith.withoutTax, TaxWith.withTax].obs;

  List<TaxWith> get taxWithWithoutList => _taxWithWithoutList.value;

  set taxWithWithoutList(List<TaxWith> value) =>
      _taxWithWithoutList.value = value;

  final _selectedUnit =
      <String, String>{'name': 'Pieces (Pcs)', 'symbol': 'Pcs'}.obs;

  Map<String, String> get selectedUnit => _selectedUnit.value;

  set selectedUnit(Map<String, String> value) => _selectedUnit.value = value;

  FocusNode addTaxLblFocusNode = FocusNode();

  Future<DateTime?> pickDate({DateTime? initialDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(3650.days),
    );
  }

  Future<void> pickExpiryDate() async {
    DateTime? pickedDate = expiryDate ?? DateTime.now();
    pickedDate = await pickDate(initialDate: expiryDate ?? DateTime.now());
    if (pickedDate != null) {
      expiryDate = pickedDate;
      expiryDateController.text = DateFormat('yMMMMd').format(expiryDate!);
    }
  }

  final _gstDataList = <ProductTax>[].obs;

  List<ProductTax> get gstDataList => _gstDataList.value;

  set gstDataList(List<ProductTax> value) => _gstDataList.value = value;

  final _purchasegstDataList = <PurchaseTax>[].obs;

  List<PurchaseTax> get purchasegstDataList => _purchasegstDataList.value;

  set purchasegstDataList(List<PurchaseTax> value) =>
      _purchasegstDataList.value = value;

  final _searchProductUnit = <UnitData>[].obs;

  List<UnitData> get searchProductUnit => _searchProductUnit.value;

  set searchProductUnit(List<UnitData> value) =>
      _searchProductUnit.value = value;

  final _productUnitList = <UnitData>[].obs;

  List<UnitData> get productUnitList => _productUnitList.value;

  set productUnitList(List<UnitData> value) => _productUnitList.value = value;

  final _isSelectedMethod = 0.obs;

  int get isSelectedMethod => _isSelectedMethod.value;

  set isSelectedMethod(int value) => _isSelectedMethod.value = value;

  void menuTypeChanged() {
    tileTypeMenuSelected = !tileTypeMenuSelected;
    update();
  }

  final _selectedDiscountType = DiscountWith.inPurcentage.obs;

  DiscountWith get selectedDiscountType => _selectedDiscountType.value;

  set selectedDiscountType(DiscountWith value) =>
      _selectedDiscountType.value = value;

  bool isAddPurchasePrice = false;
  bool isAddExpiryDate = false;
  bool isAddPhoto = false;
  bool isAddSKU = false;
  bool isAddHSN = false;
  bool isAddAttribute = false;

  String pickedFilePath = '';

  Product? data = Get.arguments[0];
  String? fromType = Get.arguments[1];

  FocusNode productNameFocusNode = FocusNode();

  ScrollController scrollController = ScrollController();

  // ProductListPageController productListPageController = Get.find();

  Future<void> getAllCollectionOfProduct() async {
    try {
      AllProductCollectionResponseModel? res =
          await ProductCollectionRepository.getAllCollection(
              businessId: StorageService.getBusinessId());
      collectionList = res?.data ?? [];
      searchedCollectionList = collectionList;
      update();
    } catch (e) {
      log(e.toString());
    }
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
                appController.appliedTaxList1[i].percentage!.toString()),
            isSelected: false,
          ),
        );
      }
      purchaseTaxList.add(
        PurchaseTax(
          id: appController.appliedTaxList1[i].id,
          taxId: appController.appliedTaxList1[i].id,
          label: appController.appliedTaxList1[i].name,
          value: double.parse(
              appController.appliedTaxList1[i].percentage!.toString()),
          isSelected: false,
        ),
      );
    }
  }

  @override
  void onInit() async {
    // tabController = TabController(length: 3, vsync: this);
    FirebaseEvents.setFirebaseEvent('product_create_screen', {});
    productNameFocusNode.requestFocus();
    addTax();
    getAllUnitList();
    getCountryWiseTaxAPI();
    if (data != null) {
      setAllFields();
    }
    log('ARG DATA == == == $fromType');
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    await getAllCollectionOfProduct();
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
      // purchasegstDataList = res.data ?? [];
      gstDataList = res.data ?? [];
      for (var element in gstDataList) {
        purchasegstDataList.add(PurchaseTax(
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

  getAllUnitList() async {
    try {
      UnitModel? res = await ProductRepository.getAllUnits();
      productUnitList = res?.data ?? [];
      searchProductUnit = res?.data ?? [];
      update();
    } catch (e) {
      log('Get Country Wise Tax API Error :- ${e.toString()}');
    }
  }

  onChnagedTaxAmountPr(String value, TextEditingController controller) {
    if (value.isNotEmpty) {
      if (double.parse(value) >= 100) {
        controller.text = '100';
      }
    }
  }

  void changeSellingPriceTaxStatus() {
    Get.bottomSheet(
      const SellingPriceTaxStatusBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void changePurchasePriceTaxStatus() {
    Get.bottomSheet(
      const PurchasePriceTaxStatusBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void selectTax() {
    // for (var element in taxList) {
    //   if (selectedSellingTaxWithValue.isEmpty) {
    //     element.isSelected = false;
    //   } else {
    //     for (var selling in selectedSellingTaxWithValue) {
    //       if (element.isSelected == false) {
    //         if (element.id == selling.id) {
    //           element.isSelected = true;
    //         } else {
    //           element.isSelected = false;
    //         }
    //         update();
    //       }
    //     }
    //   }
    // }
    // for (var element in gstDataList) {
    //   if (selectedSellingTaxWithValue.isEmpty) {
    //     element.isSelected = false;
    //   } else {
    //     for (var selling in selectedSellingTaxWithValue) {
    //       if (element.isSelected == false) {
    //         if (element.id == selling.id) {
    //           element.isSelected = true;
    //         } else {
    //           element.isSelected = false;
    //         }
    //       }
    //       update();
    //     }
    //   }
    // }
    // log(gstDataList.toString());

    Get.bottomSheet(
      const SelectTaxBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void selectPurchaseTax() {
    // for (var element in purchaseTaxList) {
    //   if (selectedPurchaseTaxWithValue.isEmpty) {
    //     element.isSelected = false;
    //   } else {
    //     for (var purchase in selectedPurchaseTaxWithValue) {
    //       if (element.isSelected == false) {
    //         if (element.id == purchase.id) {
    //           element.isSelected = true;
    //         } else {
    //           element.isSelected = false;
    //         }
    //       }
    //       update();
    //     }
    //   }
    // }
    //
    // for (var element in purchasegstDataList) {
    //   if (selectedPurchaseTaxWithValue.isEmpty) {
    //     element.isSelected = false;
    //   } else {
    //     for (var purchase in selectedPurchaseTaxWithValue) {
    //       if (element.isSelected == false) {
    //         if (element.id == purchase.id) {
    //           element.isSelected = true;
    //         } else {
    //           element.isSelected = false;
    //         }
    //       }
    //       update();
    //     }
    //   }
    // }
    // }
    Get.bottomSheet(
      const SelectPurchaseTaxBottomsheetView(),
      isScrollControlled: true,
    );
  }

  void selectGST(String taxType) {
    Get.bottomSheet(
      AddGSTBottomSheetView(taxType: taxType),
      isScrollControlled: true,
    );
  }

  searchUnit(String searchText) {
    try {
      List<UnitData> results = [];
      if (searchText.isEmpty) {
        results = productUnitList;
      } else {
        results = productUnitList
            .where((ele) => ele.unit
                .toString()
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      searchProductUnit = results;
      update();
    } catch (e) {
      log('SEARCH Unit :: ERROR => $e');
    }
  }

  List<FocusNode> attributeFocusNode = [];

  void addAttribute() async {
    appController.closeKeyboard();
    if (attributesControllerList.isEmpty) {
      attributesControllerList.add(AttributeControllerViewModel(
        label: TextEditingController(),
        value: TextEditingController(),
      ));
      attributeFocusNode.add(FocusNode());
      attributeFocusNode.last.requestFocus();
    } else if (attributesControllerList.last.label.text.isNotEmpty &&
        attributesControllerList.last.value.text.isNotEmpty) {
      attributesControllerList.add(AttributeControllerViewModel(
        label: TextEditingController(),
        value: TextEditingController(),
      ));
      attributeFocusNode.add(FocusNode());
      attributeFocusNode.last.requestFocus();
    } else {
      appController.showToast(
          'Please Enter attributes lable or value before new attribute');
    }
    update();

    // for (var element in appliedAttributes) {
    //   if (element.label != '' && element.value != '') {
    //     attributesControllerList.add(AttributeControllerViewModel(
    //       label: TextEditingController(text: element.label),
    //       value: TextEditingController(text: element.value),
    //     ));
    //   }
    // }

    // await Get.bottomSheet(
    //   const AddAttributeBottomsheetView(),
    //   isScrollControlled: true,
    // );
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
      AddNewTaxBottomsheetView(type: 'Selling'),
      isScrollControlled: true,
    );
    selectTax();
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
      AddNewTaxBottomsheetView(type: 'Purchase'),
      isScrollControlled: true,
    );
    selectPurchaseTax();
  }

  void onPressedContinue(String type) async {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    if (type == 'Purchase') {
      await pl.show();
      await TaxRepository.createTax(
        data: {
          'business': StorageService.getBusinessId(),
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
          'business': StorageService.getBusinessId(),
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
    // onChnagedVal();
    calculateProductFinalAmount();
    update();
  }

  // void selectTaxFromList(int index) {
  //   var x = taxList[index];
  //   x.isSelected = !x.isSelected!;
  //   taxList[index] = x;
  //   onChnagedVal();
  // }

  void onAddPressed() async {
    if (collectionList.any((e) => e.easyAccess == true)) {
      collectionController.text = collectionList
          .where((element) => element.easyAccess == true)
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
          Attribute(
            label: element.label.text,
            value: element.value.text,
          ),
        );
      }
    }
    attributesControllerList.clear();
    Get.back();
    // onChnagedVal();
  }

  onAttributeDeletePressed(int index) {
    appliedAttributes.removeAt(index);
    update();
  }

  void addPhotoClicked() async {
    pickedFilePath = await FileService.pickFileBottomsheet() ?? '';
    photoController.text = pickedFilePath;
    update();
    // photoController.text = pickedFilePath.split('/').last;
    // onChnagedVal();
  }

  void showTooltip() async {
    justTheTooltipController.showTooltip(immediately: true, autoClose: true);
  }

  bool checkCreateButtonEnable() {
    log('Dta==== ${photoController.text.isEmpty}  ${productNameController.text.isEmpty} || ${descriptionController.text.isEmpty} || ${sellingPriceController.text.isEmpty} ||${purchasePriceController.text.isEmpty} || ${productQtyController.text.isEmpty} || (${discountFlatController.text.isEmpty} && ${discountPercentageController.text.isEmpty}) || ${collectionList.isEmpty} ||${skuController.text.isEmpty} || ${hsnController.text.isEmpty}}');
    if (photoController.text.isEmpty ||
        productNameController.text.trim().isEmpty ||
        productNameController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        sellingPriceController.text.isEmpty ||
        purchasePriceController
            .text.isEmpty || // productQtyController.text.isEmpty ||
        // (discountFlatController.text.isEmpty &&
        //     discountPercentageController.text.isEmpty) ||
        skuController.text.isEmpty ||
        hsnController.text.isEmpty) {
      return false;
    } else {
      return true;
    }
  }

  // onChnagedVal() {
  //   isButtonEnable = checkCreateButtonEnable();
  //   log('isButtonEnable :- $isButtonEnable');
  //   update();
  // }

  void onPressedPurchaseTotalTax() {
    totalPurchaseTax = 0.0;
    for (PurchaseTax tax in purchaseTaxList) {
      totalPurchaseTax += double.parse(tax.value.toString());
    }
    purchaseTaxController.text = totalPurchaseTax.toString();
    calculatePurchaseBasePrice(TaxWith.withTax);
    calculateProductFinalAmount();
  }

  void onPressedTotalTax() {
    /// NEEL
    totalSellingTax = 0.0;
    totalSellingTax = selectedSellingTaxWithValue.last.value ?? 0;
    // for (ProductTax tax in taxList) {
    //   totalSellingTax += double.parse(tax.value.toString());
    // }
    // if (sellingGSTTax.isNotEmpty) {
    //   totalSellingTax += sellingGSTTax['value'];
    // }
    sellingTaxController.text = totalSellingTax.toString();
    update();
    calculatebasePrice(TaxWith.withTax);
    calculateProductFinalAmount();

    /// ORIGINAL
    // totalTax = 0.0;
    // for (var tax in taxList) {
    //   log('${double.parse(tax.value.toString())}');
    //   totalTax += double.parse(tax.value.toString());
    // }
    // selectTaxController.text = totalTax.toString();
    // calculateProductFinalAmount();
  }

  createProduct(ProgressLoader pl) async {
    await pl.show();
    appliedAttributes.clear();

    for (var element in attributesControllerList) {
      if (element.label.text != '' && element.value.text != '') {
        appliedAttributes.add(
          Attribute(
            label: element.label.text,
            value: element.value.text,
          ),
        );
      }
    }

    num finalPrice = 0;
    num priceWithTax = 0;
    num priceWithDiscount = 0;
    num sellingPrice = 0;
    num purchasePrice = 0;

    if (sellingPriceController.text.isNotEmpty) {
      finalPrice = double.parse(sellingPriceController.text.isEmpty
          ? '0'
          : sellingPriceController.text.toString());

      // Apply Tax First
      if (sellingTaxController.text.isNotEmpty) {
        double tax = 0.0;
        for (var element in selectedSellingTaxWithValue) {
          tax += element.value!;
        }
        log('Tax :-- $tax');
        double taxAmount = (finalPrice * (tax / 100));
        priceWithTax = finalPrice + taxAmount;
      } else {
        priceWithTax = finalPrice;
      }

      // Apply Discount After Tax
      if (discountFlatController.text.isEmpty &&
          discountPercentageController.text.isEmpty) {
        priceWithDiscount = priceWithTax;
      } else {
        if (discountFlatController.text.isEmpty) {
          priceWithDiscount = priceWithTax -
              (priceWithTax *
                  (double.parse(discountPercentageController.text) / 100));
        } else {
          priceWithDiscount =
              priceWithTax - double.parse(discountFlatController.text);
        }
      }

      sellingPrice = priceWithDiscount;
    }

    log('Final Selling Price :- $sellingPrice');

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

    List<Map<String, dynamic>> attribute = [];
    for (var element in appliedAttributes) {
      attribute.add({'label': element.label, 'value': element.value});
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

    taxList
        .removeWhere((e) => e.label?.toLowerCase() == 'none' && e.value == 0);

    List<Map<String, dynamic>> sellingTaxList = [];

    for (var element in selectedSellingTaxWithValue) {
      sellingTaxList.add({
        'id': element.id,
        'label': element.label,
        'value': element.value,
        'taxAmount': element.taxAmount?.toString() ?? 0.0,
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

    try {
      Map<String, dynamic> productData = {
        'business': StorageService.getBusinessId(),
        if (photoController.text.isNotEmpty)
          'thumbnail': await MultipartFile.fromFile(photoController.text),
        if (skuController.text.isNotEmpty) 'sku': skuController.text,
        if (hsnController.text.isNotEmpty) 'hsnOrSacNumber': hsnController.text,
        'trackQuantity': trackQuantity,
        if (productNameController.text.isNotEmpty)
          'title': productNameController.text.trim(),
        if (descriptionController.text.isNotEmpty)
          'description': descriptionController.text,
        if (expiryDate != null) 'expireDate': expiryDate,
        'unit': selectedUnit,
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
        'purchaseTax':
            (purchasePriceController.text.isEmpty && sellingTaxList.isNotEmpty)
                ? jsonEncode(sellingTaxList)
                : jsonEncode(purchaseTaxList),
        if (attribute.isNotEmpty) 'attributes': jsonEncode(attribute),
        if (productQtyController.text.isNotEmpty)
          'quantity': productQtyController.text,
        if (finalTotalAmount != 0.0) 'finalPrice': finalTotalAmount.toString(),
        if (collectionController.text.isNotEmpty)
          'productGroup': collectionList
              .where((element) => element.easyAccess == true)
              .toList()
              .map((e) => '"${e.id}"')
              .toList()
              .toString()
      };
      Response? res = await ProductRepository.createProduct(data: productData);
      await appController.getAllProductsOfCurrentBusiness('');
      await pl.hide();
      update();
      ProductListPageController productListPageController = Get.find();
      productListPageController.update();
      if (fromType == 'Invoice') {
        productListPageController.productList.first.selectedQuantity = 1;
        productListPageController.createInvoicePageController.selectedProducts
            .add(productListPageController.productList.first);
        productListPageController.createInvoicePageController
            .calculationProductSubTotal();
      } else if (fromType == 'Estimate') {
        productListPageController.productList.first.selectedQuantity = 1;
        productListPageController.createEstimatePageController.selectedProducts
            .add(productListPageController.productList.first);
        productListPageController.createEstimatePageController
            .calculationProductSubTotal();
      } else if (fromType == 'Delivery') {
        productListPageController.productList.first.selectedQuantity = 1;
        productListPageController.createDeliveryPageController.selectedProducts
            .add(productListPageController.productList.first);
        productListPageController.createDeliveryPageController
            .calculationProductSubTotal();
      } else if (fromType == 'Purchase') {
        productListPageController.productList.first.selectedQuantity = 1;
        productListPageController
            .createPurchaseRecordPageController.selectedProducts
            .add(productListPageController.productList.first);
        productListPageController.createPurchaseRecordPageController
            .calculationProductSubTotal();
      } else if (fromType == 'Purchase List') {
        productListPageController.productList.first.selectedQuantity = 1;
        productListPageController
            .createPurchaseListPageController.selectedProducts
            .add(productListPageController.productList.first);
        productListPageController.createPurchaseListPageController
            .calculationProductSubTotal();
      }
      productListPageController.setProduct();
      if (fromType != 'Inventory') {
        Get.back();
      }
      Get.back();
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE PRODUCT == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Product',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      log('CREATE PRODUCT == ERROR == $e');
    }
  }

  updateProduct(ProgressLoader pl) async {
    await pl.show();
    appliedAttributes.clear();
    for (var element in attributesControllerList) {
      if (element.label.text != '' && element.value.text != '') {
        appliedAttributes.add(
          Attribute(
            label: element.label.text,
            value: element.value.text,
          ),
        );
      }
    }
    num finalPrice = 0;
    num priceWithTax = 0;
    num priceWithDiscount = 0;
    num sellingPrice = 0;
    num purchasePrice = 0;

    if (sellingPriceController.text.isNotEmpty) {
      finalPrice = double.parse(sellingPriceController.text.isEmpty
          ? '0'
          : sellingPriceController.text.toString());

      // Apply Tax First
      if (sellingTaxController.text.isNotEmpty) {
        double tax = 0.0;
        for (var element in selectedSellingTaxWithValue) {
          tax += element.value!;
        }
        log('Tax :-- $tax');
        double taxAmount = (finalPrice * (tax / 100));
        priceWithTax = finalPrice + taxAmount;
      } else {
        priceWithTax = finalPrice;
      }

      // Apply Discount After Tax
      if (discountFlatController.text.isEmpty &&
          discountPercentageController.text.isEmpty) {
        priceWithDiscount = priceWithTax;
      } else {
        if (discountFlatController.text.isEmpty) {
          priceWithDiscount = priceWithTax -
              (priceWithTax *
                  (double.parse(discountPercentageController.text) / 100));
        } else {
          priceWithDiscount =
              priceWithTax - double.parse(discountFlatController.text);
        }
      }

      sellingPrice = priceWithDiscount;
    }

    log('Final Selling Price :- $sellingPrice');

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

    List<Map<String, dynamic>> attribute = [];
    for (var element in appliedAttributes) {
      attribute.add({'label': element.label, 'value': element.value});
    }

    if (sellingGSTTax.isNotEmpty) {
      taxList.add(
        ProductTax(
          label: '${sellingGSTTax['label']} ${sellingGSTTax['value']}%',
          value: sellingGSTTax['value'].toDouble(),
        ),
      );
    }
    ProductListPageController productListPageController = Get.find();

    List<Map<String, dynamic>> sellingTaxList = [];
    for (var element in selectedSellingTaxWithValue) {
      sellingTaxList.add({
        'id': element.id,
        'label': element.label,
        'value': element.value,
        'taxAmount': element.taxAmount,
      });
    }
    List<Map<String, dynamic>> purchaseTaxesList = [];

    for (var element in selectedPurchaseTaxWithValue) {
      purchaseTaxesList.add({
        'id': element.id,
        'label': element.label,
        'value': element.value,
        'taxAmount': element.taxAmount,
      });
    }

    Map<String, dynamic> productData = {
      'business': StorageService.getBusinessId(),
      'thumbnail': photoController.text.isEmpty
          ? ''
          : (photoController.text.startsWith('http'))
              ? photoController.text
              : await MultipartFile.fromFile(photoController.text),
      if (skuController.text.isNotEmpty) 'sku': skuController.text,
      if (hsnController.text.isNotEmpty) 'hsnOrSacNumber': hsnController.text,
      if (productNameController.text.isNotEmpty)
        'title': productNameController.text.trim(),
      'trackQuantity': trackQuantity,
      'description': descriptionController.text,
      'unit': selectedUnit,
      'sellingPrice': sellingPrice.toString(),
      if (sellingPriceController.text.isNotEmpty)
        'basePrice': sellingPriceController.text,
      'priceWithDiscount': sellingPrice.toString(),
      'discount':
          '{"type": ${discountFlatController.text.isEmpty ? '"percentage"' : '"fixed"'},"value":${discountFlatController.text.isEmpty ? double.parse(discountPercentageController.text.isEmpty ? '0' : discountPercentageController.text).toString() : '0'},"discountAmount":${discountFlatController.text.isEmpty ? (finalPrice * (double.parse(discountPercentageController.text.isEmpty ? '0' : discountPercentageController.text) / 100)).toString() : discountFlatController.text}}',
      'purchasePrice': (purchasePriceController.text.isNotEmpty &&
              purchaseTaxesList.isNotEmpty)
          ? purchasePrice.toString()
          : (purchasePriceController.text.isNotEmpty &&
                  purchaseTaxesList.isEmpty &&
                  sellingTaxList.isNotEmpty)
              ? sellingPrice.toString()
              : sellingPrice.toString(),
      'purchaseBasePrice': (purchasePriceController.text.isEmpty)
          ? sellingPriceController.text
          : purchasePriceController.text,
      'taxes': jsonEncode(sellingTaxList),
      'purchaseTax':
          (purchasePriceController.text.isEmpty && sellingTaxList.isNotEmpty)
              ? jsonEncode(sellingTaxList)
              : (purchasePriceController.text.isNotEmpty &&
                      sellingTaxList.isNotEmpty &&
                      purchaseTaxesList.isEmpty)
                  ? jsonEncode(sellingTaxList)
                  : jsonEncode(purchaseTaxesList),
      if (productQtyController.text.isNotEmpty)
        'quantity': productQtyController.text,
      'finalPrice': finalTotalAmount.toString(),
      if (attribute.isNotEmpty) 'attributes': jsonEncode(attribute),
      if (collectionController.text.isNotEmpty)
        'productGroup': collectionList
            .where((element) => element.easyAccess == true)
            .toList()
            .map((e) => '"${e.id}"')
            .toList()
            .toString(),
      if (expiryDate != null) 'expireDate': expiryDate,
    };

    try {
      Response<dynamic>? res = await ProductRepository.updateProduct(
          productId: data!.id!, data: productData);
      await appController.getAllProductsOfCurrentBusiness('');
      await productListPageController.getAllCollectionOfProduct();
      await pl.hide();
      if (fromType == 'Invoice') {
        CreateInvoicePageController invoiceController = Get.find();
        int index = invoiceController.selectedProducts.indexOf(data!);
        int selectedQty = invoiceController
                .selectedProducts[index].selectedQuantity
                ?.toInt() ??
            0;
        invoiceController.selectedProducts[index] =
            appController.businessProducts.firstWhere((e) => e.id == data?.id);
        invoiceController.selectedProducts[index].selectedQuantity =
            selectedQty;

        invoiceController.isAddDiscount = false;
        invoiceController.discountController.clear();
        invoiceController.flatAmountController.clear();
        invoiceController.totalDiscount = 0.0;
        invoiceController.update();
        invoiceController.calculationProductSubTotal();
        invoiceController.onChangedDiscountValue(
            (invoiceController.totalProductSubTotal +
                invoiceController.totalServiceSubTotal),
            '0',
            'discount');
        invoiceController.update();
      } else if (fromType == 'Estimate') {
        CreateEstimatePageController estimateController = Get.find();
        int index = estimateController.selectedProducts.indexOf(data!);
        int selectedQty = estimateController
                .selectedProducts[index].selectedQuantity
                ?.toInt() ??
            0;
        estimateController.selectedProducts[index] =
            appController.businessProducts.firstWhere((e) => e.id == data?.id);
        estimateController.selectedProducts[index].selectedQuantity =
            selectedQty;

        estimateController.isAddDiscount = false;
        estimateController.discountController.clear();
        estimateController.flatAmountController.clear();
        estimateController.totalDiscount = 0.0;
        estimateController.update();
        estimateController.calculationProductSubTotal();
        estimateController.onChangedDiscountValue(
            (estimateController.totalProductSubTotal +
                estimateController.totalServiceSubTotal),
            '0',
            'discount');
        estimateController.update();
      } else if (fromType == 'Delivery') {
        CreateDeliveryNotePageController deliveryController = Get.find();
        int index = deliveryController.selectedProducts.indexOf(data!);
        int selectedQty = deliveryController
                .selectedProducts[index].selectedQuantity
                ?.toInt() ??
            0;
        deliveryController.selectedProducts[index] =
            appController.businessProducts.firstWhere((e) => e.id == data?.id);
        deliveryController.selectedProducts[index].selectedQuantity =
            selectedQty;
        deliveryController.calculationProductSubTotal();
        deliveryController.update();
      } else if (fromType == 'Purchase List') {
        CreatePurchaseListPageController purchaseListController = Get.find();
        int index = purchaseListController.selectedProducts.indexOf(data!);
        int selectedQty = purchaseListController
                .selectedProducts[index].selectedQuantity
                ?.toInt() ??
            0;
        purchaseListController.selectedProducts[index] =
            appController.businessProducts.firstWhere((e) => e.id == data?.id);
        purchaseListController.selectedProducts[index].selectedQuantity =
            selectedQty;
        purchaseListController.calculationProductSubTotal();
        purchaseListController.update();
      } else if (fromType == 'Purchase') {
        CreatePurchaseRecordPageController purchaseController = Get.find();
        int index = purchaseController.selectedProducts.indexOf(data!);
        int selectedQty = purchaseController
                .selectedProducts[index].selectedQuantity
                ?.toInt() ??
            0;
        purchaseController.selectedProducts[index] =
            appController.businessProducts.firstWhere((e) => e.id == data?.id);
        purchaseController.selectedProducts[index].selectedQuantity =
            selectedQty;
        purchaseController.calculationProductSubTotal();
        purchaseController.update();
      } else if (fromType == 'Inventory') {
        ProductListPageController productListController = Get.find();
        if (productListController.data == 'Invoice') {
          CreateInvoicePageController invoiceController = Get.find();
          await invoiceController.setProduct();
          invoiceController.isAddDiscount = false;
          invoiceController.discountController.clear();
          invoiceController.flatAmountController.clear();
          invoiceController.totalDiscount = 0.0;
          invoiceController.calculationProductSubTotal();
          invoiceController.onChangedDiscountValue(
              (invoiceController.totalProductSubTotal +
                  invoiceController.totalServiceSubTotal),
              '0',
              'discount');
          invoiceController.update();
        } else if (productListController.data == 'Estimate') {
          CreateEstimatePageController estimatePageController = Get.find();
          await estimatePageController.setProduct();
          estimatePageController.isAddDiscount = false;
          estimatePageController.discountController.clear();
          estimatePageController.flatAmountController.clear();
          estimatePageController.totalDiscount = 0.0;
          estimatePageController.calculationProductSubTotal();
          estimatePageController.onChangedDiscountValue(
              (estimatePageController.totalProductSubTotal +
                  estimatePageController.totalServiceSubTotal),
              '0',
              'discount');
          estimatePageController.update();
        } else if (productListController.data == 'Delivery') {
          CreateDeliveryNotePageController deliveryNoteController = Get.find();
          await deliveryNoteController.setProduct();
          deliveryNoteController.calculationProductSubTotal();
          deliveryNoteController.update();
        } else if (productListController.data == 'Purchase') {
          CreatePurchaseRecordPageController purchaseController = Get.find();
          await purchaseController.setProduct();
          purchaseController.calculationProductSubTotal();
          purchaseController.update();
        } else if (productListController.data == 'Purchase List') {
          CreatePurchaseListPageController purchaseListController = Get.find();
          await purchaseListController.setProduct();
          purchaseListController.calculationProductSubTotal();
          purchaseListController.update();
        }
      }

      Get.back();
      Get.back();
    } catch (e) {
      await pl.hide();
      if (e is DioException) {
        log('UPDATE PRODUCT :: DIO EXCEPTION => ${e.response}');
      } else {
        log('UPDATE PRODUCT :: ERROR => $e');
      }
    }
  }

  // }

  void onChangedTick(ProductCollectionData collection, bool val) {
    collection.easyAccess = val;
    update();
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

  calculatebasePrice(TaxWith taxWith) {
    if (taxWith == TaxWith.withTax) {
      if (sellingPriceController.text.isNotEmpty &&
          sellingTaxController.text.isNotEmpty) {
        double price = double.parse(sellingPriceController.text);
        double tax = 0.0;
        for (var element in selectedSellingTaxWithValue) {
          tax += element.value ?? 0.0;
        }
        double finalTax = tax / 100;
        double bPrice = price / (1 + finalTax);
        basePrice = bPrice;
      }
    } else {
      basePrice = 0.0;
    }
    // if (sellingPriceController.text.isNotEmpty) {
    //   if (taxWith == TaxWith.withTax) {
    //     double? price = double.parse(sellingPriceController.text);
    //     if (sellingTaxController.text.isNotEmpty) {
    //       double? sellingTotalTax = double.parse(sellingTaxController.text);
    //       double tax = sellingTotalTax;
    //       double finalTax = tax / 100;
    //       double bPrice = price / (1 + finalTax);
    //       basePrice = bPrice;
    //     }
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

  setAllFields() {
    totalSellingTax = 0.0;
    isButtonEnable = true;
    photoController.text = data?.thumbnail ?? '';
    pickedFilePath = data?.thumbnail ?? '';
    productNameController.text = data?.title?.toString() ?? '';
    descriptionController.text = data?.description?.toString() ?? '';
    sellingPriceController.text = data?.basePrice?.toString() ?? '0';
    purchasePriceController.text = data?.purchaseBasePrice?.toString() ?? '0';
    productQtyController.text = data?.quantity?.toString() ?? '';
    productQtyController.text = data?.quantity?.toString() ?? '';
    productUnitController.text = data?.unit?.name.toString() ?? '';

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
    skuController.text = data?.sku?.toString() ?? '';
    hsnController.text = data?.hsnOrSacNumber?.toString() ?? '';
    if (data?.attributes != null) {
      for (var i = 0; i < data!.attributes!.length; i++) {
        appliedAttributes.add(data!.attributes![i]);
      }
    }
    selectedUnit = {
      'name': data?.unit?.name ?? 'Pieces (Pcs)',
      'symbol': data?.unit?.symbol ?? 'Pcs'
    };

    for (var element in appliedAttributes) {
      attributesControllerList.add(AttributeControllerViewModel(
        label: TextEditingController(text: element.label),
        value: TextEditingController(text: element.value),
      ));
      attributeFocusNode.add(FocusNode());
    }

    // taxList = data?.taxes ?? [];
    if (data?.taxes != null) {
      for (var i = 0; i < data!.taxes!.length; i++) {
        log(data?.taxes?[i].taxId ?? '');
        totalSellingTax += data?.taxes![i].value;
        selectedSellingTaxWithValue.add(ProductTax(
          label: data?.taxes?[i].label?.toString() ?? '',
          value: data?.taxes?[i].value == null
              ? null
              : double.parse(data?.taxes?[i].value?.toString() ?? '0.0'),
          isSelected: true,
          id: data?.taxes?[i].taxId ?? '',
        ));
        sellingTaxController.text = selectedSellingTaxWithValue
            .where((element) => element.isSelected == true)
            .toList()
            .map((e) => e.value)
            .toList()
            .join('%, ');
        sellingTaxController.text = '${sellingTaxController.text}%';
        log(' sellingTaxController.text :- ${sellingTaxController.text}');
        sellingPriceTaxStatus = TaxWith.withTax;
      }
    }

    isPurchasePriceShow = true;
    if (data?.purchaseTax != null) {
      for (var i = 0; i < data!.purchaseTax!.length; i++) {
        totalPurchaseTax += data?.purchaseTax![i].value;
        selectedPurchaseTaxWithValue.add(
          PurchaseTax(
            id: data?.purchaseTax?[i].taxId ?? '',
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
        log('purchaseTaxController.text :- ${purchaseTaxController.text}');
        purchasePriceTaxStatus = TaxWith.withTax;
      }
    }

    for (var element in purchasegstDataList) {
      for (var purchase in selectedPurchaseTaxWithValue) {
        if (element.label == purchase.label &&
            element.value == purchase.value &&
            element.isSelected == purchase.isSelected) {
          element.isSelected = true;
          update();
        }
      }
    }

    for (var i = 0; i < collectionList.length; i++) {
      if (data?.productGroup != null) {
        for (var i = 0; i < data?.productGroup!.length; i++) {
          if (data?.productGroup![i] == collectionList[i].id) {
            collectionList[i].easyAccess = true;
          }
        }
      }
    }

    collectionController.text = collectionList
        .where((element) => element.easyAccess == true)
        .toList()
        .map((e) => e.name)
        .toList()
        .join(', ');

    expiryDate = data?.expireDate;
    expiryDateController.text = expiryDate != null
        ? DateFormat('d MMMM y').format(expiryDate!).toString()
        : '';

    // sellingTaxController.text = totalSellingTax.toString();
    // sellingPriceTaxStatus = (totalSellingTax.toString() == '0.0')
    //     ? TaxWith.withoutTax
    //     : TaxWith.withTax;

    if (purchasePriceController.text.isNotEmpty) {
      isAddPurchasePrice = true;
    }
    if (expiryDateController.text.isNotEmpty) {
      isAddExpiryDate = true;
    }
    if (photoController.text.isNotEmpty) {
      isAddPhoto = true;
    }
    if (skuController.text.isNotEmpty) {
      isAddSKU = true;
    }
    if (hsnController.text.isNotEmpty) {
      isAddHSN = true;
    }
    if (attributesControllerList.isNotEmpty) {
      isAddAttribute = true;
    }

    calculatePurchaseBasePrice(TaxWith.withTax);
    calculatebasePrice(TaxWith.withTax);
    calculateProductFinalAmount();
    update();
  }

  calculateProductFinalAmount() {
    finalTotalAmount = 0.0;
    if (sellingPriceController.text.isNotEmpty) {
      finalTotalAmount += double.parse(sellingPriceController.text);

      if (sellingTaxController.text.isNotEmpty) {
        if (sellingTaxController.text.isNotEmpty) {
          double tax = 0.0;
          for (var element in selectedSellingTaxWithValue) {
            tax += element.value ?? 0.0;
          }
          finalTotalAmount += (finalTotalAmount * (tax / 100));
        }
      }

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

    log('finalTotalAmount :- $finalTotalAmount');
    update();
  }

  List<ProductCollectionData> searchedCollectionList = [];

  searchCollectionList(String searchText) {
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
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  onPressedBack() {
    // for (var i = 0; i < collectionList.length; i++) {
    //   if (collectionList[i].isSelected!) {
    //     collectionList[i].isSelected = !collectionList[i].isSelected!;
    //   }
    // }
    Get.back();
  }

  onPressedProductQuantity() {
    Get.bottomSheet(const QuantityExpiryDateSheet(), isScrollControlled: true);
  }

  onPressedProductUnit() {
    Get.bottomSheet(const ProductUnitBottomsheet(), isScrollControlled: true);
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      if (type == 'Purchase Tax') {
        if (purchasePriceTaxStatus == TaxWith.withTax &&
            purchasePriceController.text.isNotEmpty &&
            (purchaseGSTTax.value == null && purchaseTaxList.isEmpty)) {
          return '$type is Required';
        }
      } else {
        return '$type is Required';
      }
    } else if (type == 'Selling Price' && double.parse(val) == 0) {
      return 'Price can\'t be 0';
    }
    /*else if (type == 'Selling Tax' &&
        sellingPriceTaxStatus == TaxWith.withTax &&
        sellingTaxController.text.isEmpty) {
      return 'Selling tax is Required';
    }*/
    else if (type == 'Quantity' &&
        BigInt.parse(val.toString()) == BigInt.zero &&
        data == null) {
      return 'Quantity can\'t be 0';
    }
    return null;
  }

  onSaveSelectedTax() {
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

    sellingTaxController.text = selectedSellingTaxWithValue
        .where((element) => element.isSelected == true)
        .toList()
        .map((e) => e.value)
        .toList()
        .join('%, ');
    if (sellingTaxController.text.isNotEmpty) {
      sellingTaxController.text = '${sellingTaxController.text}%';
    }
    calculateProductFinalAmount();
    Get.back();
  }

  onSavePurchaseSelectedTax() {
    selectedPurchaseTaxWithValue.clear();
    for (var element in purchaseTaxList) {
      if (element.isSelected == true) {
        selectedPurchaseTaxWithValue.add(element);
      }
    }
    for (var element in purchasegstDataList) {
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
    log('selectedPurchaseTaxWithValue :- ${jsonEncode(selectedPurchaseTaxWithValue)}');
    calculatePurchaseBasePrice(TaxWith.withTax);
    Get.back();
  }
}
