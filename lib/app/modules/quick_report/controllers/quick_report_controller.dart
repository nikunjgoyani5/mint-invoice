// import 'package:flutter_blue/flutter_blue.dart';
import '../../../utils/firebase_events.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

import '../../../../exports.dart';
import '../../../data/connectivity_check/connectivity.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/product_collection_response_model.dart';
import '../../../data/models/quick_bill_draft_model.dart';
import '../../../data/models/quick_bill_model.dart';
import '../../../data/models/table_model.dart';
import '../../../data/models/waiter_model.dart';
import '../../../data/repositories/quick_bill_repository.dart';
import '../../../data/repositories/table_repository.dart';
import '../../../data/repositories/waiter_repository.dart';
import '../../../theme/common_widget/common_app_dialogs.dart';
import '../../../theme/common_widget/common_draft_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../product_create_page/controllers/product_create_page_controller.dart';
import '../../quick_report_draft_screen/controllers/quick_report_draft_screen_controller.dart';
import '../views/widget/add_new_tax_bottomsheet.dart';
import '../views/widget/pos_bill_print_bottom_sheet.dart';
import '../views/widget/select_discount_type_bottomsheet.dart';
import '../views/widget/tax_bottomsheet.dart';

enum DiscountWith {
  inAmount('In Amt.'),
  inPurcentage('In Percentage');

  final String name;

  const DiscountWith(this.name);
}

class QuickReportController extends GetxController {
  TextEditingController waiterNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController tableNumberController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController taxController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  int selectedTab = 0;

  final _selectedPaymentMethod = 'Cash'.obs;

  String get selectedPaymentMethod => _selectedPaymentMethod.value;

  set selectedPaymentMethod(String value) =>
      _selectedPaymentMethod.value = value;

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _totalSubTotal = 0.0.obs;

  double get totalSubTotal => _totalSubTotal.value;

  set totalSubTotal(double value) => _totalSubTotal.value = value;

  final _finalGrandTotal = 0.0.obs;

  double get finalGrandTotal => _finalGrandTotal.value;

  set finalGrandTotal(double value) => _finalGrandTotal.value = value;

  final _totalSGST = 0.0.obs;

  double get totalSGST => _totalSGST.value;

  set totalSGST(double value) => _totalSGST.value = value;

  final _totalCGST = 0.0.obs;

  double get totalCGST => _totalCGST.value;

  set totalCGST(double value) => _totalCGST.value = value;

  final _totalDiscount = 0.0.obs;

  double get totalDiscount => _totalDiscount.value;

  set totalDiscount(double value) => _totalDiscount.value = value;

  final _selectedDiscountType = DiscountWith.inAmount.obs;

  DiscountWith get selectedDiscountType => _selectedDiscountType.value;

  set selectedDiscountType(DiscountWith value) =>
      _selectedDiscountType.value = value;

  final customTaxControllerList = <CustomTaxViewModel>[].obs;

  final _taxList = <ProductTax>[].obs;

  List<ProductTax> get taxList => _taxList;

  set taxList(List<ProductTax> value) => _taxList.value = value;

  final _selectedSellingTaxWithValue = ProductTax().obs;

  ProductTax get selectedSellingTaxWithValue =>
      _selectedSellingTaxWithValue.value;

  set selectedSellingTaxWithValue(ProductTax value) =>
      _selectedSellingTaxWithValue.value = value;

  final _discountWithWithoutList =
      <DiscountWith>[DiscountWith.inAmount, DiscountWith.inPurcentage].obs;

  List<DiscountWith> get discountWithWithoutList =>
      _discountWithWithoutList.value;

  set discountWithWithoutList(List<DiscountWith> value) =>
      _discountWithWithoutList.value = value;

  final _gstDataList = <ProductTax>[
    ProductTax(
      label: 'GST',
      value: 0.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'IGST',
      value: 0.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'GST',
      value: 0.25,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'IGST',
      value: 0.25,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'GST',
      value: 3.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'IGST',
      value: 3.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'GST',
      value: 5.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'IGST',
      value: 5.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'GST',
      value: 12.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'IGST',
      value: 12.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'GST',
      value: 18.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'IGST',
      value: 18.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'GST',
      value: 28.0,
      taxAmount: 0,
    ),
    ProductTax(
      label: 'IGST',
      value: 28.0,
      taxAmount: 0,
    ),
  ].obs;

  List get gstDataList => _gstDataList.value;

  set gstDataList(value) => _gstDataList.value = value;

  final _totalTax = 0.0.obs;

  double get totalTax => _totalTax.value;

  set totalTax(double value) => _totalTax.value = value;

  final _cartProductList = <Product>[].obs;

  List<Product> get cartProductList => _cartProductList.value;

  set cartProductList(List<Product> value) => _cartProductList.value = value;

  final _isWaiterListShow = true.obs;

  bool get isWaiterListShow => _isWaiterListShow.value;

  set isWaiterListShow(bool value) => _isWaiterListShow.value = value;

  final _isSelectedWaiterName = ''.obs;

  get isSelectedWaiterName => _isSelectedWaiterName.value;

  set isSelectedWaiterName(value) => _isSelectedWaiterName.value = value;

  final _isTableListShow = true.obs;

  bool get isTableListShow => _isTableListShow.value;

  set isTableListShow(bool value) => _isTableListShow.value = value;

  final _isSelectedTableNumber = ''.obs;

  get isSelectedTableNumber => _isSelectedTableNumber.value;

  set isSelectedTableNumber(value) => _isSelectedTableNumber.value = value;

  AllProductCollectionResponseModel? collectionData;
  bool isLoadCollection = false;
  List<ProductCollectionData> collectionList = [];
  List<WaiterData> waiterList = [];
  List<WaiterData> filteredWaiterList = [];
  List<TableData> tableList = [];
  List<TableData> filteredTableList = [];

  bool isParcelTypeSelected = false;
  bool isDineInTypeSelected = true;

  QuickBillDraftData? arg = Get.arguments;
  late QuickReportDraftScreenController quickReportDraftScreenController;

  void filterWaiter() {
    final query = waiterNameController.text.toLowerCase();
    filteredWaiterList = waiterList.where((waiter) {
      final nameLower = waiter.name!.toLowerCase();
      return nameLower.contains(query);
    }).toList();
    update();
  }

  void filterTable() {
    final query = tableNumberController.text.toLowerCase();
    filteredTableList = tableList.where((table) {
      final nameLower = table.name!.toLowerCase();
      return nameLower.contains(query);
    }).toList();
    update();
  }

  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('POS_bill_screen', {});
    if (networkConnectionServices.isNetworkConnected) {
      getAllCollectionOfProduct();
      getAllTable();
      getAllWaiter();
      setAllData();
      // scrollController.addListener(() {
      //   appController.closeKeyboard();
      // });
    }
    waiterNameController.addListener(filterWaiter);
    tableNumberController.addListener(filterTable);
    super.onInit();
  }

  @override
  void onClose() {
    waiterNameController.removeListener(filterWaiter);
    tableNumberController.removeListener(filterTable);
    super.onClose();
  }

  getAllWaiter() async {
    try {
      AllWaiterModel res = await WaiterRepository.getAllWaiter(
          businessId: appController.selectedBusiness?.id ??
              StorageService.getBusinessId());
      waiterList = res.data ?? [];
    } catch (e) {
      log(e.toString());
    }
  }

  getAllTable() async {
    try {
      AllTableModel res = await TableRepository.getAllTable(
          businessId: appController.selectedBusiness?.id ??
              StorageService.getBusinessId());
      tableList = res.data ?? [];
    } catch (e) {
      log(e.toString());
    }
  }

  setAllData() {
    if (arg != null) {
      quickReportDraftScreenController = Get.find();
      log('not Null');
      for (var element in collectionList) {
        for (var product in element.products!) {
          for (var argProduct in arg!.products!) {
            if (product.id == argProduct.product!) {
              log('TRUE');
              product.selectedQuantity = int.parse(argProduct.quantity!);
              bool isAvailable =
                  cartProductList.any((val) => val.id == product.id);
              if (!isAvailable) {
                cartProductList.add(product);
              }
            }
          }
        }
      }
      calculation();
    }
  }

  List<Product> searchProductList = [];

  searchProduct(String searchText,
      AllProductCollectionResponseModel allProductCollection) {
    try {
      if (searchText.isEmpty) {
        searchProductList = allProductCollection.data!.first.products!;
      } else {
        searchProductList = allProductCollection.data!.first.products!
            .where((element) =>
                element.title!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  Future<void> getAllCollectionOfProduct() async {
    isLoadCollection = true;
    try {
      AllProductCollectionResponseModel res =
          await QuickBillRepository.getEasyCollection(
              businessId: StorageService.getBusinessId());
      collectionData = res;
      searchProductList = collectionData?.data?.first.products ?? [];
      collectionList = res.data!;
      setAllData();
      isLoadCollection = false;
      update();
    } on DioException catch (e) {
      isLoadCollection = false;
      log('Quick PRODUCT-COLLECTION :: DIO ERROR :: ${e.response}');
    } catch (e) {
      isLoadCollection = false;
      log('Quick PRODUCT-COLLECTION ERROR :: $e');
    }
    update();
  }

  searchCollectionList(String searchText) {
    try {
      if (searchText.isEmpty) {
        collectionList = collectionData!.data!;
      } else {
        collectionList = collectionData!.data!
            .where((element) =>
                element.name!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  /// NEEL
  onChangeQtyFunc(int val, Product product) {
    if (cartProductList.isEmpty) {
      if (val > 0) {
        cartProductList.add(product);

        for (var element in cartProductList) {
          if (element.id == product.id) {
            element.selectedQuantity = val;
          }
        }
      }
    } else {
      if (cartProductList.any((element) => element.id == product.id)) {
        if (val <= 0) {
          cartProductList.removeWhere((element) => element.id == product.id);
        } else {
          for (var element in cartProductList) {
            if (element.id == product.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (val > 0) {
          cartProductList.add(product);

          for (var element in cartProductList) {
            if (element.id == product.id) {
              element.selectedQuantity = val;
            }
          }
        }
      }
    }
    log('Selected product List is Here :- $cartProductList');
    calculation();
    update();
  }

  void changeDiscountType() {
    Get.bottomSheet(
      const SelectDiscountTypeBottomsheet(),
      isScrollControlled: true,
    );
  }

  void onChangedDiscountValue(String value) {
    if (selectedDiscountType == DiscountWith.inAmount) {
      if (discountController.text.isNotEmpty) {
        log(value);
        if (totalSubTotal <
            double.parse('${value.trim().isEmpty ? 0 : value}')) {
          discountController.text = '$totalSubTotal';
        } else {
          discountController.text = value;
        }
      }
    } else {
      if (value.isNotEmpty) {
        if (double.parse(value) >= 100) {
          discountController.text = '100';
        }
      }
    }
    calculation();
  }

  void selectTax() {
    Get.bottomSheet(
      const TaxBottomsheet(),
      isScrollControlled: true,
    );
  }

  void addNewTaxPressed() async {
    Get.back();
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
      const AddQuickBillTaxBottomsheetView(),
      isScrollControlled: true,
    );
    selectTax();
  }

  void onPressedTotalTax() {
    totalTax = 0.0;
    /* for (var tax in taxList) {
      log('${double.parse(tax.value.toString())}');
      totalTax += double.parse(tax.value.toString());
    }
    if (gstTax.isNotEmpty) {
      totalTax += gstTax['value'];
    }*/
    totalTax = selectedSellingTaxWithValue.value ?? 0.0;
    taxController.text = selectedSellingTaxWithValue.value.toString();
    calculation();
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
          title: 'Tax!',
          message: 'Please enter tax name before adding new tax',
          bgColor: AppColors.red);
    } else if (customTaxControllerList.last.percentage.text.isEmpty) {
      showSnackBar(
          title: 'Tax!',
          message: 'Please enter tax percentage before adding new tax',
          bgColor: AppColors.red);
    } else {
      customTaxControllerList.add(CustomTaxViewModel(
        name: TextEditingController(),
        percentage: TextEditingController(),
      ));
    }
  }

  void onPressedContinue() async {
    for (CustomTaxViewModel element in customTaxControllerList) {
      if (element.name.text.isNotEmpty && element.percentage.text.isNotEmpty) {
        taxList.add(ProductTax(
          label: element.name.text,
          value: double.parse(element.percentage.text),
          taxAmount: 0,
        ));
      }
    }
    customTaxControllerList.clear();
    Get.back();
  }

  onPressedCartBack() {
    Get.back();
  }

  calculation() {
    totalSubTotal = 0.0;
    //subtotal
    for (var element in cartProductList) {
      totalSubTotal += double.parse(element.sellingPrice?.toString() ?? '0') *
          element.selectedQuantity!;
      // totalSubTotal += (double.parse(element.priceWithTax.toString()) != 0.0)
      //     ? element.priceWithTax!
      //     : element.priceWithoutTax! * element.selectedQuantity!;
      // log('SUBTOTAL :- ${(double.parse(element.priceWithTax.toString()) != 0.0) ? element.priceWithTax! : element.priceWithoutTax!}');
    }

    //tax
    totalCGST = (totalSubTotal * (totalTax / 2 / 100));
    totalSGST = (totalSubTotal * (totalTax / 2 / 100));

    //discount
    if (selectedDiscountType == DiscountWith.inAmount) {
      totalDiscount = (discountController.text.isEmpty)
          ? 0.0
          : double.parse(discountController.text);
    } else {
      totalDiscount = (discountController.text.isEmpty)
          ? 0.0
          : totalSubTotal * (double.parse(discountController.text) / 100);
    }

    finalGrandTotal = totalSubTotal + totalCGST + totalSGST - totalDiscount;
    update();
    log('SubTotalCalculation :- $totalSubTotal');
  }

  onPressedQuickBillBack() async {
    cartProductList.clear();
    descriptionController.clear();
    discountController.clear();
    taxController.clear();
    selectedDiscountType = DiscountWith.inAmount;
    waiterNameController.clear();
    tableNumberController.clear();
    totalCGST = 0.0;
    totalSGST = 0.0;
    totalDiscount = 0.0;
    totalSubTotal = 0.0;
    finalGrandTotal = 0.0;
    update();
    onPressedBackRapidBills();
    // Get.back();
  }

  void onPressedBackRapidBills() async {
    HomePageController controller = Get.find();
    controller.selectedType = Types.deliveryNote;
    controller.selectedDeliveryNoteFilter = DeliveryNoteFilter.all;
    controller.update();
    Get.back();
  }

  addWaiterAndTable(String page, ProgressLoader pl) async {
    if (page == 'Waiter') {
      if (waiterNameController.text.isEmpty) {
        showSnackBar(
            title: 'Waiter',
            message: 'Please enter waiter name.',
            bgColor: AppColors.red);
      } else {
        try {
          await pl.show();
          Response? res = await WaiterRepository.createWaiter(data: {
            'business': appController.selectedBusiness?.id ??
                StorageService.getBusinessId(),
            'name': waiterNameController.text,
          });
          await getAllWaiter();
          await pl.hide();
          isWaiterListShow = true;
          waiterNameController.clear();
          update();
          Get.back();
          if (res?.data['message'] != null) {
            showSnackBar(
                title: 'Waiter',
                message: res?.data['message'] ?? 'Waiter Created Successfully');
          }
        } catch (e) {
          await pl.hide();
          log(e.toString());
        }
      }
    } else {
      if (tableNumberController.text.isEmpty) {
        showSnackBar(
            title: 'Table',
            message: 'Please enter table number.',
            bgColor: AppColors.red);
      } else {
        try {
          await pl.show();
          Response? res = await TableRepository.createTable(data: {
            'business': appController.selectedBusiness?.id ??
                StorageService.getBusinessId(),
            'name': tableNumberController.text,
          });
          await getAllTable();
          await pl.hide();
          isTableListShow = true;
          tableNumberController.clear();
          update();
          Get.back();
          if (res?.data['message'] != null) {
            showSnackBar(
                title: 'Table',
                message: res?.data['message'] ?? 'Table Created Successfully');
          }
        } catch (e) {
          await pl.hide();
          log(e.toString());
        }
      }
    }
  }

  deleteWaiterAndTable(String id, String page, ProgressLoader pl) async {
    await pl.show();
    if (page == 'Waiter') {
      try {
        Response? res = await WaiterRepository.deleteWaiter(waiterId: id);
        await getAllWaiter();
        isWaiterListShow = true;
        await pl.hide();
        Get.back();
        waiterNameController.clear();
        update();
        if (res?.data['message'] != null) {
          showSnackBar(
              title: 'Waiter',
              message: res?.data['message'] ?? 'Waiter Deleted Successfully');
        }
      } catch (e) {
        await pl.hide();
        log(e.toString());
      }
    } else {
      try {
        Response? res = await TableRepository.deleteTable(tableId: id);
        await getAllTable();
        isTableListShow = true;
        await pl.hide();
        tableNumberController.clear();
        Get.back();
        update();
        if (res?.data['message'] != null) {
          showSnackBar(
              title: 'Table',
              message: res?.data['message'] ?? 'Table Deleted Successfully');
        }
      } catch (e) {
        await pl.hide();
        log(e.toString());
      }
    }
  }

  onAfterCreateQuickBillBack() {
    cartProductList.clear();
    descriptionController.clear();
    discountController.clear();
    taxController.clear();
    selectedDiscountType = DiscountWith.inAmount;
    waiterNameController.clear();
    tableNumberController.clear();
    totalCGST = 0.0;
    totalSGST = 0.0;
    totalDiscount = 0.0;
    totalSubTotal = 0.0;
    finalGrandTotal = 0.0;
    getAllCollectionOfProduct();
    update();
  }

  createQuickBill(BuildContext context, ProgressLoader pl) async {
    if (taxController.text.isEmpty) {
      showSnackBar(
          title: 'Tax',
          message: 'Please enter total tax amount',
          bgColor: AppColors.red);
    } else if (cartProductList.isEmpty) {
      showSnackBar(
          title: 'Cart',
          message: 'Please add product to cart',
          bgColor: AppColors.red);
    } else {
      await pl.show();
      List<Map<String, dynamic>> product = [];
      for (var i = 0; i < cartProductList.length; i++) {
        product.add({
          'product': cartProductList[i].id!,
          'price': cartProductList[i].sellingPrice,
          'quantity': cartProductList[i].selectedQuantity
        });
      }
      try {
        if (StorageService.getBusinessId() == '') return;
        final res = await QuickBillRepository.createQuickBill(
          businessDetail: appController.selectedBusiness?.id.toString(),
          note: (descriptionController.text.isEmpty)
              ? null
              : descriptionController.text,
          productItems: product,
          discountType: DiscountWith.inAmount == selectedDiscountType
              ? 'fixed'
              : 'percentage',
          discountValue: (discountController.text.isEmpty)
              ? null
              : double.parse(discountController.text),
          taxLabel: selectedSellingTaxWithValue.label,
          taxValue: selectedSellingTaxWithValue.value,
          items: cartProductList.length,
          orderType: isDineInTypeSelected ? 'Dine-In' : 'Parcel',
          subtotal: totalSubTotal,
          total: finalGrandTotal,
          paidBy: selectedPaymentMethod.toString(),
          tableNumber: (tableNumberController.text.isEmpty)
              ? null
              : tableNumberController.text.toString(),
          waiterName: (waiterNameController.text.isEmpty)
              ? null
              : waiterNameController.text.toString(),
        );
        QuickBillModel quickBillModel = QuickBillModel.fromJson(res?.data);
        if (quickBillModel.data != null) {
          await pl.hide();
          if (Platform.isAndroid) {
            if (quickBillModel.data!.reciptUrl != null &&
                quickBillModel.data!.reciptUrl!.isNotEmpty) {
              await FileStoreLocalStorageUtils.openDownloadedFile(
                  context, quickBillModel.data!.reciptUrl!, pl,
                  btnType: 'QuickBill', isOpen: false);
            }
          }
          printBill(type: quickBillModel.type!, newBill: quickBillModel.data!);
        }
        appController.update();
      } on DioException {
        await pl.hide();
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  bool isBluetoothPermissionGranted = false;
  bool isNearByDevicePermissionGranted = false;

  Future<void> checkBluetoothPermission() async {
    var status = await Permission.bluetooth.status;
    var statusBTConnect = await Permission.bluetoothConnect.status;
    var statusBTScan = await Permission.bluetoothScan.status;
    if (!status.isGranted ||
        !statusBTConnect.isGranted ||
        !statusBTScan.isGranted) {
      await _requestBluetoothPermission();
    } else {
      isBluetoothPermissionGranted = true;
      update();
    }
    update();
  }

  Future<void> _requestBluetoothPermission() async {
    var status = await Permission.bluetooth.request();
    var statusBTConnect = await Permission.bluetoothConnect.request();
    var statusBTScan = await Permission.bluetoothScan.request();
    if (status.isGranted ||
        statusBTConnect.isGranted ||
        !statusBTScan.isGranted) {
      isBluetoothPermissionGranted = true;
      update();
      log('====== Bluetooth permission granted');
    } else {
      openAppSettings();
      log('====== Bluetooth permission denied');
    }
    update();
  }

  Future<void> checkNearbyDevicePermission() async {
    if (Platform.isAndroid) {
      if (Platform.version.compareTo('10') >= 0) {
        var status = await Permission.location.request();
        if (status.isGranted) {
          isNearByDevicePermissionGranted = true;
          update();
          await checkBluetoothPermission();
        } else {
          await _requestNearbyDevicePermission();
        }
      } else {
        await Permission.nearbyWifiDevices.request();
        var status = await Permission.nearbyWifiDevices.status;
        if (status.isGranted) {
          isNearByDevicePermissionGranted = true;
          update();
          await checkBluetoothPermission();
        } else {
          await _requestNearbyDevicePermission();
        }
      }
    }
    update();
  }

  Future<void> _requestNearbyDevicePermission() async {
    /// NEEL
    if (Platform.isAndroid) {
      if (Platform.version.compareTo('10') >= 0) {
        var status = await Permission.location.request();
        if (status.isGranted) {
          isNearByDevicePermissionGranted = true;
          update();
        } else {
          var status = await Permission.location.request();
          if (status.isDenied) {
            log('Nearby device permission denied in ANDROID 10');
            _requestNearbyDevicePermission();
          } else if (status.isPermanentlyDenied) {
            log('Nearby device permission permanently denied in ANDROID 10');
            showPermissionAlert(
              title: 'Nearby device permission denied',
              message:
                  'Your device nearby devices permission permanently denied.\n Please turn it on manually.',
              iconName: Assets.icons.icLocationPermission.svg(),
            );
          }
        }
      } else {
        var status = await Permission.nearbyWifiDevices.request();
        if (status.isGranted) {
          isNearByDevicePermissionGranted = true;
          update();
        } else {
          var status = await Permission.nearbyWifiDevices.request();
          if (status.isDenied) {
            log('Nearby device permission denied');
            _requestNearbyDevicePermission();
          } else if (status.isPermanentlyDenied) {
            log('Nearby device permission permanently denied in ANDROID 10');
            showPermissionAlert(
              title: 'Nearby device permission denied',
              message:
                  'Your device nearby devices permission permanently denied.\n Please turn it on manually.',
              iconName: Assets.icons.icLocationPermission.svg(),
            );
          }
        }
      }
      update();
    }

    /// ORIGINAL
    // var status = await Permission.nearbyWifiDevices.request();
    // if (status.isGranted) {
    //   isPermissionGranted = true;
    //   update();
    //   log('Nearby device permission granted');
    // } else {
    //   log('Nearby device permission denied');
    // }
  }

  // FlutterBlue flutterBlue = FlutterBlue.instance;
  bool isBluetoothOn = false;
  BluetoothAdapterState? adapterState;

  Future<void> checkBluetoothStatus() async {
    try {
      FlutterBluePlus.adapterState.listen((state) {
        adapterState = state;
        isBluetoothOn = adapterState == BluetoothAdapterState.on;
        update();
      });
      if (!isBluetoothOn) {
        if (Platform.isAndroid) {
          await FlutterBluePlus.turnOn();
        }
      }
    } on FlutterBluePlusException catch (e) {
      log('Bluetooth Status Error: ## ${e.code}');
    } catch (e) {
      log('Bluetooth Status Error: $e');
    }
  }

  void printBill({required String type, required QuickBillData newBill}) {
    getBluetooth();
    Get.bottomSheet(
      isDismissible: false,
      CommonBottomSheet(
        child: PosBillPrintBottomSheet(newBill),
      ),
      isScrollControlled: true,
    );
  }

  //// POS PRINT ////////////////////////////////////////////////////////////////

  String selectedMacAd = '';
  String info = '';
  String msj = '';
  bool connected = false;
  List<BluetoothInfo> items = [];
  final List<String> optionss = [
    'permission bluetooth granted',
    'bluetooth enabled',
    'connection status',
    'update info'
  ];

  String selectSize = '2';
  final txtText = TextEditingController(text: 'Hello developer');
  bool progress = false;
  String msjprogress = '';

  String optionprinttype = '58 mm';
  List<String> options = ['58 mm', '80 mm'];

  Future<void> initPlatformState() async {
    String platformVersion;
    int porcentbatery = 0;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      platformVersion = await PrintBluetoothThermal.platformVersion;
      //log("patformversion: $platformVersion");
      porcentbatery = await PrintBluetoothThermal.batteryLevel;
    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }

    final bool result = await PrintBluetoothThermal.bluetoothEnabled;
    log('bluetooth enabled: $result');
    if (result) {
      msj = 'Bluetooth enabled, please search and connect';
    } else {
      msj = 'Bluetooth not enabled';
    }

    info = '$platformVersion ($porcentbatery% battery)';
    update();
  }

  Future<void> getBluetooth() async {
    progress = true;
    msjprogress = 'Wait';
    items = [];
    update();
    try {
      final List<BluetoothInfo> listResult =
          await PrintBluetoothThermal.pairedBluetooths;
      if (listResult.isEmpty) {
        msj =
            'There are no bluetooth linked, go to settings and link the printer';
      } else {
        msj = 'Touch an item in the list to connect';
      }
      items = listResult;
    } catch (e) {
      log('BL ==== ${e.toString()}');
    }
    progress = false;
    update();

    update();
  }

  Future<void> connect(String mac) async {
    progress = true;
    msjprogress = 'Connecting...';
    connected = false;
    update();

    final bool result =
        await PrintBluetoothThermal.connect(macPrinterAddress: mac);
    log('state conected $result');
    if (result) connected = true;
    progress = false;
    update();
  }

  Future<void> disconnect() async {
    final bool status = await PrintBluetoothThermal.disconnect;

    connected = false;
    update();
    log('status disconnect $status');
  }

  Future<List<int>> createDineInBillReceipt(
      {required QuickBillData data}) async {
    List<int> bytes = [];
    final profile = await CapabilityProfile.load();
    final generator = Generator(
        optionprinttype == '58 mm' ? PaperSize.mm58 : PaperSize.mm80, profile);
    // final ByteData data = await rootBundle.load('assets/images/test_bill.jpg');
    // final ByteData data =
    //     await NetworkAssetBundle(Uri.parse('https://doc.sambapos.org/lib/exe/fetch.php/en/tips/ticketsamples/tarama.jpg?cache=')).load("");
    // final Uint8List bytesData = data.buffer.asUint8List();
    // final img.Image? image = decodeImage(bytesData);
    // generator.image(image!);
    totalCGST = ((data.taxes?.value ?? 0) / 2);
    totalSGST = (((data.taxes?.value ?? 0) / 2));
    num discount = data.subTotal ??
        0 * (double.parse(data.discount!.value.toString()) / 100);
    num totalCGSTAMT =
        ((data.subTotal ?? 0) * ((data.taxes?.value ?? 0) / 2 / 100));
    num totalSGSTAMT =
        ((data.subTotal ?? 0) * ((data.taxes?.value ?? 0) / 2 / 100));
    String orderDate =
        data.date != null ? DateFormat('dd/MM/yy').format(data.date!) : 'Date';

    bytes +=
        generator.text(appController.selectedBusiness?.name ?? 'Mint Invoices',
            styles: const PosStyles(
              align: PosAlign.center,
              height: PosTextSize.size1,
              width: PosTextSize.size1,
            ),
            linesAfter: 1);
    bytes += generator.text(
        appController.selectedBusiness?.address?.street ?? 'Address',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text(
        'TIN : ${appController.selectedBusiness?.tinNumber ?? 'TIN'}',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text(
        'GSTIN : ${appController.selectedBusiness?.gstinNumber ?? 'GSTIN'}',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text(
        'FSSAI : ${appController.selectedBusiness?.fssaiNumber ?? 'FSSAI'}',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.feed(1);
    bytes += generator.text('Date: $orderDate',
        styles: const PosStyles(align: PosAlign.left));
    bytes += generator.text('Order No: ${data.orderNumber}',
        styles: const PosStyles(align: PosAlign.left));
    if (isParcelTypeSelected) {
      bytes += generator.text('Token No: ${data.tokenNumber}',
          styles: const PosStyles(align: PosAlign.left));
    }
    if (data.waiterName != null) {
      bytes += generator.text('Waiter : ${data.waiterName ?? ""}',
          styles: const PosStyles(align: PosAlign.left));
    }
    if (data.tableNumber != null) {
      bytes += generator.text('Table : ${data.tableNumber ?? ""}',
          styles: const PosStyles(align: PosAlign.left));
    }
    bytes += generator.text('Paid By: ${data.paidBy}',
        styles: const PosStyles(align: PosAlign.left));
    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(text: 'Name', width: 6),
      PosColumn(
          text: 'MRP',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: 'Qty',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: 'Amt',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.hr();
    if (data.products != null && data.products!.isNotEmpty) {
      for (var element in data.products!) {
        num total = double.parse(element.price ?? '0.0') *
            int.parse(element.quantity ?? '0.0');
        bytes += generator.row([
          PosColumn(text: element.title ?? 'Product', width: 6),
          PosColumn(
              text: double.parse(element.price.toString()).toStringAsFixed(1),
              width: 2,
              styles: const PosStyles(align: PosAlign.right)),
          PosColumn(
              text: '${element.quantity}',
              width: 2,
              styles: const PosStyles(align: PosAlign.right)),
          PosColumn(
              text: double.parse(total.toString()).toStringAsFixed(1),
              width: 2,
              styles: const PosStyles(align: PosAlign.right)),
        ]);
      }
    }

    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(
          text: 'Qty : ${data.items}',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text: data.subTotal!.toStringAsFixed(2),
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'CGST : $totalCGST%',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text: totalCGSTAMT.toStringAsFixed(1),
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'SGST: $totalSGST%',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text: totalSGSTAMT.toStringAsFixed(1),
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.row([
      PosColumn(
          text:
              'Discount: ${data.discount?.type == 'fixed' ? "" : "${data.discount?.value ?? "0"}%"}',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text:
              '${data.discount!.type != 'fixed' ? totalDiscount : data.discount!.value}',
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(
          text: 'ITEMS : ${data.items}',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text: data.total!.toStringAsFixed(2),
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    if (data.note != null || data.note != '') {
      bytes += generator.feed(1);
      bytes += generator.text('Note: ${data.note ?? ""}',
          styles: const PosStyles(align: PosAlign.left));
    }
    bytes += generator.feed(1);
    bytes += generator.text('Pay : ${data.total!.toStringAsFixed(2)}',
        styles: const PosStyles(
          align: PosAlign.center,
          height: PosTextSize.size2,
          width: PosTextSize.size2,
        ),
        linesAfter: 1);
    bytes += generator.text('*Printed by Mint Invoices',
        styles: const PosStyles(
          align: PosAlign.right,
        ));
    bytes += generator.feed(2);
    return bytes;
  }

  Future<List<int>> createTokenBillReceipt(
      {required QuickBillData data}) async {
    totalCGST = ((data.taxes?.value ?? 0) / 2);
    totalSGST = (((data.taxes?.value ?? 0) / 2));
    String orderDate =
        data.date != null ? DateFormat('dd/MM/yy').format(data.date!) : 'Date';
    String orderTime =
        data.date != null ? DateFormat.jms().format(data.date!) : 'Date';
    List<int> bytes = [];
    final profile = await CapabilityProfile.load();
    final generator = Generator(
        optionprinttype == '58 mm' ? PaperSize.mm58 : PaperSize.mm80, profile);
    // final ByteData data = await rootBundle.load('assets/images/test_bill.jpg');
    // final ByteData data =
    //     await NetworkAssetBundle(Uri.parse('https://doc.sambapos.org/lib/exe/fetch.php/en/tips/ticketsamples/tarama.jpg?cache=')).load("");
    // final Uint8List bytesData = data.buffer.asUint8List();
    // final img.Image? image = decodeImage(bytesData);
    // generator.image(image!);
    bytes +=
        generator.text(appController.selectedBusiness?.name ?? 'Mint Invoices',
            styles: const PosStyles(
              align: PosAlign.center,
              height: PosTextSize.size1,
              width: PosTextSize.size1,
            ),
            linesAfter: 1);
    bytes += generator.text('Token No: ${data.tokenNumber}',
        styles: const PosStyles(
          align: PosAlign.center,
          height: PosTextSize.size2,
          width: PosTextSize.size2,
        ),
        linesAfter: 1);
    bytes += generator.feed(1);
    bytes += generator.text('Date: $orderDate',
        styles: const PosStyles(align: PosAlign.left));
    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(text: 'Name', width: 8),
      PosColumn(
          text: 'Qty',
          width: 4,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.hr();
    if (data.products != null && data.products!.isNotEmpty) {
      for (var element in data.products!) {
        bytes += generator.row([
          PosColumn(text: element.title ?? 'Product', width: 8),
          PosColumn(
              text: '${element.quantity}',
              width: 4,
              styles: const PosStyles(align: PosAlign.right)),
        ]);
      }
    }
    bytes += generator.hr();
    bytes += generator.text('*Printed by Mint Invoices',
        styles: const PosStyles(
          align: PosAlign.right,
        ));
    bytes += generator.feed(2);
    return bytes;
  }

  Future<List<int>> createParcelBillReceipt(
      {required QuickBillData data}) async {
    //tax
    totalCGST = ((data.taxes?.value ?? 0) / 2);
    totalSGST = (((data.taxes?.value ?? 0) / 2));
    num totalCGSTAMT =
        ((data.subTotal ?? 0) * ((data.taxes?.value ?? 0) / 2 / 100));
    num totalSGSTAMT =
        ((data.subTotal ?? 0) * ((data.taxes?.value ?? 0) / 2 / 100));
    String orderDate =
        data.date != null ? DateFormat('dd/MM/yy').format(data.date!) : 'Date';
    List<int> bytes = [];
    final profile = await CapabilityProfile.load();
    final generator = Generator(
        optionprinttype == '58 mm' ? PaperSize.mm58 : PaperSize.mm80, profile);
    // final ByteData data = await rootBundle.load('assets/images/test_bill.jpg');
    // final ByteData data =
    //     await NetworkAssetBundle(Uri.parse('https://doc.sambapos.org/lib/exe/fetch.php/en/tips/ticketsamples/tarama.jpg?cache=')).load("");
    // final Uint8List bytesData = data.buffer.asUint8List();
    // final img.Image? image = decodeImage(bytesData);
    // generator.image(image!);
    bytes +=
        generator.text(appController.selectedBusiness?.name ?? 'Mint Invoices',
            styles: const PosStyles(
              align: PosAlign.center,
              height: PosTextSize.size1,
              width: PosTextSize.size1,
            ),
            linesAfter: 1);
    bytes += generator.text(
        appController.selectedBusiness?.address?.street ?? 'Address',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text(
        'TIN : ${appController.selectedBusiness?.tinNumber ?? 'TIN'}',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text(
        'GSTIN : ${appController.selectedBusiness?.gstinNumber ?? 'GSTIN'}',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text(
        'FSSAI : ${appController.selectedBusiness?.fssaiNumber ?? 'FSSAI'}',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.feed(1);
    bytes += generator.text('Date: $orderDate',
        styles: const PosStyles(align: PosAlign.left));
    bytes += generator.text('Order No: ${data.orderNumber}',
        styles: const PosStyles(align: PosAlign.left));
    bytes += generator.text('Token No: ${data.tokenNumber}',
        styles: const PosStyles(align: PosAlign.left));
    bytes += generator.text('Paid: ${data.paidBy}',
        styles: const PosStyles(align: PosAlign.left));

    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(text: 'Name', width: 6),
      PosColumn(
          text: 'MRP ',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: 'Qty',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: 'Amt',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.hr();
    if (data.products != null && data.products!.isNotEmpty) {
      for (var element in data.products!) {
        num total = double.parse(element.price?.toString() ?? '0') *
            int.parse(element.quantity ?? '0');
        bytes += generator.row([
          PosColumn(text: element.title ?? 'Product', width: 6),
          PosColumn(
              text: '${element.price}',
              width: 2,
              styles: const PosStyles(align: PosAlign.right)),
          PosColumn(
              text: '${element.quantity}',
              width: 2,
              styles: const PosStyles(align: PosAlign.right)),
          PosColumn(
              text: '$total',
              width: 2,
              styles: const PosStyles(align: PosAlign.right)),
        ]);
      }
    }
    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(
          text: 'Qty : ${data.items}',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text: ' ${data.subTotal!.toStringAsFixed(2)}',
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'CGST : $totalCGST%',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text: totalCGSTAMT.toStringAsFixed(1),
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'SGST: $totalSGST%',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text: totalSGSTAMT.toStringAsFixed(1),
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.row([
      PosColumn(
          text:
              'Discount: ${(data.discount!.type == 'fixed' || data.discount!.value == null) ? "" : "${data.discount?.value ?? '0'}%"}',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text:
              '${data.discount!.type != 'fixed' ? totalDiscount : data.discount!.value}',
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(
          text: 'ITEMS : ${data.items}',
          width: 6,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(
          text: data.total!.toStringAsFixed(2),
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += generator.feed(1);
    if (data.note != null) {
      bytes += generator.text('Note: ${data.note ?? ''}',
          styles: const PosStyles(align: PosAlign.left));
    }
    bytes += generator.feed(2);
    bytes += generator.text('Pay : ${data.total!.toStringAsFixed(2)}',
        styles: const PosStyles(
          align: PosAlign.center,
          height: PosTextSize.size2,
          width: PosTextSize.size2,
        ),
        linesAfter: 1);
    bytes += generator.text('*Printed by Mint Invoices',
        styles: const PosStyles(
          align: PosAlign.right,
        ));
    bytes += generator.feed(2);
    return bytes;
  }

  Future<void> printRapidBill(
      {required String billType,
      required bool isReport,
      required QuickBillData data}) async {
    bool result = false;
    if (Platform.isIOS) {
      if (billType == 'Dine-In') {
        List<int> ticket = await createDineInBillReceipt(data: data);

        result = await PrintBluetoothThermal.writeBytes(ticket);
      } else {
        if (isReport) {
          List<int> ticket = await createTokenBillReceipt(data: data);
          result = await PrintBluetoothThermal.writeBytes(ticket);
        } else {
          List<int> ticket = await createParcelBillReceipt(data: data);
          result = await PrintBluetoothThermal.writeBytes(ticket);
        }
      }
      log('print test result:  $result');
      update();
    } else {
      bool conexionStatus = await PrintBluetoothThermal.connectionStatus;
      if (conexionStatus) {
        if (billType == 'Dine-In') {
          List<int> ticket = await createDineInBillReceipt(data: data);
          result = await PrintBluetoothThermal.writeBytes(ticket);
        } else {
          if (isReport) {
            List<int> ticket = await createTokenBillReceipt(data: data);
            result = await PrintBluetoothThermal.writeBytes(ticket);
          } else {
            List<int> ticket = await createParcelBillReceipt(data: data);
            result = await PrintBluetoothThermal.writeBytes(ticket);
          }
        }
        log('print test result:  $result');
      } else {
        log('print test conexionStatus: $conexionStatus');
        disconnect();
        update();
      }
    }
  }

  //// POS PRINT //////////////////////////////////////////////////

  draftQuickBill(ProgressLoader pl) async {
    if (cartProductList.isEmpty) {
      showSnackBar(
          title: 'Cart',
          message: 'Please add product to cart',
          bgColor: AppColors.red);
    } else {
      await pl.show();
      List<Map<String, dynamic>> product = [];
      for (var i = 0; i < cartProductList.length; i++) {
        product.add({
          'product': cartProductList[i].id!,
          'price': cartProductList[i].sellingPrice?.toString() ?? '0',
          // 'price': cartProductList[i].priceWithTax == null
          //     ? cartProductList[i].priceWithoutTax.toString()
          //     : cartProductList[i].priceWithTax.toString(),
          'quantity': cartProductList[i].selectedQuantity.toString()
        });
      }

      try {
        if (StorageService.getBusinessId() == '') return;
        final res = await QuickBillRepository.draftQuickBill(
          businessDetail: appController.selectedBusiness?.id.toString(),
          note: (descriptionController.text.isEmpty)
              ? null
              : descriptionController.text,
          productItems: product,
          discountType: DiscountWith.inAmount == selectedDiscountType
              ? 'fixed'
              : 'percentage',
          discountValue: (discountController.text.isEmpty)
              ? null
              : discountController.text,
          taxLabel: selectedSellingTaxWithValue.label,
          taxValue: selectedSellingTaxWithValue.value.toString(),
          items: cartProductList.length.toString(),
          orderType: isDineInTypeSelected ? 'Dine-In' : 'Parcel',
          subtotal: totalSubTotal.toString(),
          total: finalGrandTotal.toString(),
        );
        Get.back();
        await pl.hide();
        appController.update();
        showSnackBar(
          title: 'Quick Bill',
          message:
              res?.data['message'] ?? 'Quick Bill Draft create successfully!',
        );
      } on DioException {
        await pl.hide();
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  updateDraftQuickBill(ProgressLoader pl) async {
    if (cartProductList.isEmpty) {
      showSnackBar(
          title: 'Cart',
          message: 'Please add product to cart',
          bgColor: AppColors.red);
    } else {
      await pl.show();
      List<Map<String, dynamic>> product = [];
      for (var i = 0; i < cartProductList.length; i++) {
        product.add({
          'product': cartProductList[i].id!,
          'price': cartProductList[i].sellingPrice?.toString() ?? '0',
          // 'price': cartProductList[i].priceWithTax == null
          //     ? cartProductList[i].priceWithoutTax.toString()
          //     : cartProductList[i].priceWithTax.toString(),
          'quantity': cartProductList[i].selectedQuantity.toString()
        });
      }

      try {
        if (StorageService.getBusinessId() == '') return;
        final res = await QuickBillRepository.updateDraftQuickBill(
          billId: arg!.id,
          businessDetail: appController.selectedBusiness?.id.toString(),
          note: (descriptionController.text.isEmpty)
              ? null
              : descriptionController.text,
          productItems: product,
          discountType: DiscountWith.inAmount == selectedDiscountType
              ? 'fixed'
              : 'percentage',
          discountValue: (discountController.text.isEmpty)
              ? null
              : discountController.text,
          taxLabel: selectedSellingTaxWithValue.label,
          taxValue: selectedSellingTaxWithValue.value.toString(),
          items: cartProductList.length.toString(),
          orderType: isDineInTypeSelected ? 'Dine-In' : 'Parcel',
          subtotal: totalSubTotal.toString(),
          total: finalGrandTotal.toString(),
        );
        await pl.hide();
        await quickReportDraftScreenController.getAllCollectionOfProduct();
        Get.back();
        appController.update();
        showSnackBar(
          title: 'Quick Bill',
          message:
              res?.data['message'] ?? 'Quick Bill Draft update successfully!',
        );
      } on DioException {
        await pl.hide();
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  showDraftBottomsheet(ProgressLoader pl, BuildContext context) {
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
          onDiscard: () async {
            Get.back();
          },
          onDraft: () async {
            if (arg != null) {
              await updateDraftQuickBill(pl);
            } else {
              await draftQuickBill(pl);
            }
            await getAllCollectionOfProduct();
          },
        ),
      ),
    );
  }

  Future clearProductCart() async {
    await getAllCollectionOfProduct();
    cartProductList.clear();
    descriptionController.clear();
    discountController.clear();
    taxController.clear();
    selectedDiscountType = DiscountWith.inAmount;
    waiterNameController.clear();
    tableNumberController.clear();
    totalCGST = 0.0;
    totalSGST = 0.0;
    totalDiscount = 0.0;
    totalSubTotal = 0.0;
    finalGrandTotal = 0.0;
    update();
  }

  showDiscardWarningDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(0.r))),
        content: CommonDraftBottomSheet(
          btn1: 'No',
          btn2: 'Yes',
          title: 'Discard Order',
          subtitle: 'Do you want to discard order?',
          onClose: () {
            Get.back();
          },
          onDiscard: () {
            Get.back();
          },
          onDraft: () async {
            await getAllCollectionOfProduct();
            cartProductList.clear();
            descriptionController.clear();
            discountController.clear();
            taxController.clear();
            selectedDiscountType = DiscountWith.inAmount;
            waiterNameController.clear();
            tableNumberController.clear();
            totalCGST = 0.0;
            totalSGST = 0.0;
            totalDiscount = 0.0;
            totalSubTotal = 0.0;
            finalGrandTotal = 0.0;
            update();
            Get.back();
          },
        ),
      ),
    );
  }

  saveProductQuantity(int index, int quantity, Product product) {
    // searchProductList[index].selectedQuantity = quantity;
    for (ProductCollectionData collection in collectionList) {
      collection.products?.forEach(
        (productt) {
          if (productt.id == product.id) {
            productt.selectedQuantity = quantity;
          }
        },
      );
    }
    update();
  }
}
