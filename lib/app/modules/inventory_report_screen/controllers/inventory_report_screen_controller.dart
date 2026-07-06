import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/inventory_report_model.dart';
import '../../../data/repositories/reports/inventory_report_repository.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_export_report_bottomSheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../sales_report_page/views/common_report_action_bottom_sheet.dart';
import '../views/create_inventory_screen.dart';
import '../views/edit_inventory_bottom_sheet.dart';

class InventoryReportScreenController extends GetxController {
  TextEditingController inventoryReportNameController = TextEditingController();
  TextEditingController productsController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController businessSearchController = TextEditingController();
  TextEditingController itemsFromDateController = TextEditingController();
  TextEditingController itemsToDateController = TextEditingController();
  TextEditingController reportTypeController = TextEditingController();

  // TextEditingController InventoryNameController = TextEditingController();

  final _filteredProduct = <Product>[].obs;

  List<Product> get filteredProduct => _filteredProduct.value;

  set filteredProduct(List<Product> value) => _filteredProduct.value = value;

  final _selectedProducts = <Product>[].obs;

  List<Product> get selectedProducts => _selectedProducts;

  set selectedProducts(List<Product> value) => _selectedProducts.value = value;

  final _selectedProductId = Rx<String?>(null);

  get selectedProductId => _selectedProductId.value;

  set selectedProductId(value) => _selectedProductId.value = value;

  final _isOpenAllProducts = false.obs;

  bool get isOpenAllProducts => _isOpenAllProducts.value;

  set isOpenAllProducts(bool value) => _isOpenAllProducts.value = value;

  final _itemsReportNumber = ''.obs;

  String get itemsReportNumber => _itemsReportNumber.value;

  set itemsReportNumber(String value) => _itemsReportNumber.value = value;

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _isOpenDropDown = false.obs;

  bool get isOpenDropDown => _isOpenDropDown.value;

  set isOpenDropDown(bool value) => _isOpenDropDown.value = value;

  final _itemsFromDate = Rx<DateTime?>(null);

  DateTime? get itemsFromDate => _itemsFromDate.value;

  set itemsFromDate(DateTime? value) => _itemsFromDate.value = value;

  final _itemsToDate = Rx<DateTime?>(null);

  DateTime? get itemsToDate => _itemsToDate.value;

  set itemsToDate(DateTime? value) => _itemsToDate.value = value;

  final _saveLocalPath = ''.obs;

  get saveLocalPath => _saveLocalPath.value;

  set saveLocalPath(value) => _saveLocalPath.value = value;

  final _reportTypeList = <String>[].obs;

  List<String> get reportTypeList => _reportTypeList.value;

  set reportTypeList(List<String> value) => _reportTypeList.value = value;

  // final _selectedInventoryId = Rx<String?>(null);
  // get selectedInventoryId => _selectedInventoryId.value;
  // set selectedInventoryId(value) => _selectedInventoryId.value = value;

/*
  final bool _isDropDown = false;
  bool get isDropDown => _isDropDown;
*/

/*  final _isSelectedInventoryNoSale = false.obs;
  bool get isSelectedInventoryNoSale => _isSelectedInventoryNoSale.value;
  set isSelectedInventoryNoSale(bool value) => _isSelectedInventoryNoSale.value = value;*/

/*  final _filteredInventorys = <BusinessInventory>[].obs;
  List<BusinessInventory> get filteredInventorys => _filteredInventorys.value;
  set filteredInventorys(List<BusinessInventory> value) => _filteredInventorys.value = value;

  final _selectedInventory = <BusinessInventory>[].obs;
  List<BusinessInventory> get selectedInventory => _selectedInventory.value;
  set selectedInventory(List<BusinessInventory> value) => _selectedInventory.value = value;*/

  // final _isInventorySelected = false.obs;
  // bool get isInventorySelected => _isInventorySelected.value;
  // set isInventorySelected(bool value) => _isInventorySelected.value = value;

  final _selectedreportExportsType = ''.obs;

  get selectedreportExportsType => _selectedreportExportsType.value;

  set selectedreportExportsType(value) =>
      _selectedreportExportsType.value = value;

  final _taskId = ''.obs;

  get taskId => _taskId.value;

  set taskId(value) => _taskId.value = value;

  Future<DateTime?> pickDate(
      {DateTime? initialDate, DateTime? firstDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(2000),
      lastDate: DateTime.now(),
    );
  }

  Future<void> pickItemFromDate() async {
    isOpenDropDown = false;
    DateTime? fromDate;
    fromDate = await pickDate(initialDate: itemsFromDate);
    if (fromDate != null) {
      itemsToDate = null;
      itemsToDateController.clear();
      itemsFromDate = fromDate;
      itemsFromDateController.text =
          DateFormat('yMMMMd').format(itemsFromDate ?? DateTime.now());
    }
    calculateReportTypes(itemsFromDate, itemsToDate);
  }

  Future<void> pickitemsToDate() async {
    isOpenDropDown = false;
    DateTime? toDate;
    toDate = await pickDate(
        initialDate: itemsToDate, firstDate: (itemsFromDate ?? DateTime.now()));
    if (toDate != null) {
      itemsToDate = toDate;
      itemsToDateController.text = DateFormat('yMMMMd').format(itemsToDate!);
    }
    calculateReportTypes(itemsFromDate, itemsToDate);
  }

  List<String>? calculateReportTypes(DateTime? startDate, DateTime? endDate) {
    reportTypeList.clear();
    reportTypeController.clear();
    isOpenDropDown = false;
    update();
    if (startDate != null && endDate != null) {
      // Calculate duration between start and end dates
      Duration difference = endDate.difference(startDate);
      // Determine report types based on duration
      if (difference.inDays >= 1) {
        reportTypeList.add('Daily');
      }
      if (difference.inDays >= 7) {
        reportTypeList.add('Weekly');
      }
      if (difference.inDays >= 30) {
        reportTypeList.add('Monthly');
      }
      if (difference.inDays >= 365) {
        reportTypeList.add('Yearly');
      }
      log(reportTypeList.toString());
      return reportTypeList;
    }
    return null;
  }

  // void filterInventorys() {
  //   final query = InventoryNameController.text.toLowerCase();
  //   filteredInventorys = appController.businessInventorys.where((items) {
  //     final nameLower = items.name!.toLowerCase();
  //     final numberLower = items.mobileNumber!.toLowerCase();
  //     return nameLower.contains(query) || numberLower.contains(query);
  //   }).toList();
  //
  //   // update();
  // }

  onPressedSaveReportName() {
    itemsReportNumber = inventoryReportNameController.text;
    update();
    Get.back();
  }

  openEditItemReportNameBottomSheet() {
    isOpenDropDown = false;
    Get.bottomSheet(const EditInventoryBottomSheet(), isScrollControlled: true);
  }

  onPressedCreateItemBack() {
    itemsFromDateController.clear();
    itemsToDateController.clear();
    businessSearchController.clear();
    reportTypeController.clear();
    inventoryReportNameController.clear();
    // selectedValue = <String>[];
    itemsFromDate = null;
    itemsToDate = null;
    searchController.clear();
    // InventoryNameController.clear();
    reportTypeList.clear();
    itemsReportNumber = '';
    isSearchEnable = false;
    isOpenDropDown = false;
    update();
    Get.back();
  }

  void filterProducts() {
    final query = productsController.text.toLowerCase();
    filteredProduct = appController.businessProducts.where((product) {
      final nameLower = product.title?.toLowerCase() ?? '';
      return nameLower.contains(query);
    }).toList();
    update();
  }

  StreamController<InventoryReportModel> streamController =
      StreamController<InventoryReportModel>();

  Stream<InventoryReportModel> get itemReportDataStream =>
      streamController.stream;

  List<InventoryReportData> itemReports = [];

  Future getAllReports() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await InventoryReportRepository.getAllInventoryReport(
        id: StorageService.getBusinessId(),
      );
      itemReports = res?.data ?? [];
      itemReportList = itemReports;
      streamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  List<InventoryReportData> itemReportList = [];

  searchItemsReportList(
      String searchText, List<InventoryReportData> inventoryReportData) {
    try {
      if (searchText.isEmpty) {
        itemReportList = inventoryReportData;
      } else {
        itemReportList = inventoryReportData
            .where((element) => element.reportName!
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  openActionSheet(InventoryReportData inventoryReportData, ProgressLoader pl) {
    Get.bottomSheet(
      CommonReportActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(() => CreateInventoryScreen(argData: inventoryReportData));
        },
        onDelete: () async {
          Get.back();
          Get.bottomSheet(
            CommonDeleteWarningBottomSheet(
              onCancel: () {
                Get.back();
              },
              onClose: () {
                Get.back();
              },
              onDelete: () async {
                Get.back();
                await deleteInventoryReport(inventoryReportData.id!, pl);
              },
            ),
          );
        },
        onOpenIn: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Inventory Report',
                report: inventoryReportData,
                btn: 'Open in',
              ),
              isScrollControlled: true);
        },
        onShare: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Inventory Report',
                report: inventoryReportData,
                btn: 'Share',
              ),
              isScrollControlled: true);
        },
        onDownload: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Inventory Report',
                report: inventoryReportData,
                btn: 'Download',
              ),
              isScrollControlled: true);
        },
      ),
      isScrollControlled: true,
    );
  }

  deleteInventoryReport(String inventoryReportId, ProgressLoader pl) async {
    await pl.show();
    try {
      await InventoryReportRepository.deleteInventoryReport(
          inventoryReportId: inventoryReportId, pl: pl);
      await getAllReports();
      await pl.hide();
      appController.showToast('Item Report deleted successfully');
      // showSnackBar(
      //     title: 'Item Reports', message: 'Item Report deleted successfully.');
    } on DioException catch (e) {
      log('DELETE Item :: DIO EXCEPTION => $e');
    } catch (e) {
      log('DELETE Item :: ERROR $e');
    }
  }

  openExportReportBottomSheet(String? reportId) {
    // if (itemsReportNumber == '') {
    //   Get.snackbar('Item Report', 'Please Enter items report name.');
    // }
    // else if (selectedInventoryId == null && selectedProducts.isEmpty) {
    //   Get.snackbar('Item Report', 'Inventory name or Item name feild is required');
    // }
    /*else*/

    if (selectedProducts.isEmpty) {
      showSnackBar(
        title: 'Item Report',
        message: 'Please Select Item',
        bgColor: AppColors.red,
      );
    } else if (itemsFromDate == null) {
      showSnackBar(
        title: 'Item Report',
        message: 'Please select from date.',
        bgColor: AppColors.red,
      );
    } else if (itemsToDate == null) {
      showSnackBar(
        title: 'Item Report',
        message: 'Please select to date.',
        bgColor: AppColors.red,
      );
    } else if (reportTypeController.text == '') {
      showSnackBar(
        title: 'Item Report',
        message: 'Please select Report type.',
        bgColor: AppColors.red,
      );
    } else {
      isOpenDropDown = false;
      Get.bottomSheet(
          CommonExportReportBottomsheet(
            type: 'Inventory Report',
            reportId: reportId,
          ),
          isScrollControlled: true);
    }
  }

  Future<void> createReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType) async {
    List<String> product =
        selectedProducts.map((element) => element.id!).toList();

    await pl.show();

    selectedreportExportsType = selectedreportExportType;

    // try {
    final res = await InventoryReportRepository.createInventoryReport(
      data: {
        'business': StorageService.getBusinessId(),
        if (itemsReportNumber.isNotEmpty)
          'reportName': itemsReportNumber.toString(),
        'reportName': itemsReportNumber.toString(),
        if (product.isNotEmpty) 'product': product,
        'fromDate': itemsFromDateController.text,
        'endDate': itemsToDateController.text,
        'reportType': reportTypeController.text.toString(),
      },
      reportType: selectedreportExportType,
    );
    if (res?.data['pdfFileUrl'] != null || res?.data['csvFileUrl'] != null) {
      if (selectedreportExportType == 'pdf') {
        await FileStoreLocalStorageUtils.openDownloadedFile(
            context, res?.data['pdfFileUrl'], pl);
      } else {
        await FileStoreLocalStorageUtils.openDownloadedFile(
            context, res?.data['csvFileUrl'], pl);
      }
    }
    //  if (selectedreportExportType == 'pdf') {
    //   await FileStoreLocalStorageUtils.openDownloadedFile(
    //       context, res.data['pdfFileUrl'], pl);
    // } else {
    //   await FileStoreLocalStorageUtils.openDownloadedFile(
    //       context, res.data['csvFileUrl'], pl);
    // }
    await pl.hide();
    await getAllReports();
    onPressedCreateItemBack();
    Get.back(closeOverlays: true);
    showSnackBar(
        title: 'Inventory Report',
        message: 'Inventory Report created successfully');
    // } on DioError catch (e) {
    //   await pl.hide();
    //   log('CREATE Inventory Report :: DIO EXCEPTION => $e');
    // } catch (e) {
    //   await pl.hide();
    //   log('CREATE Inventory Report :: ERROR => $e');
    // }
  }

  updateReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType, String inventoryReportId) async {
    List<String> product =
        selectedProducts.map((element) => element.id!).toList();
    selectedreportExportsType = selectedreportExportType;
    await pl.show();
    // try {
    final res = await InventoryReportRepository.updateInventoryReport(
      inventoryReportId: inventoryReportId,
      data: {
        'business': StorageService.getBusinessId(),
        'reportName': itemsReportNumber.toString(),
        'product': product,
        'fromDate': itemsFromDateController.text,
        'endDate': itemsToDateController.text,
        'reportType': reportTypeController.text.toString(),
      },
      reportType: selectedreportExportType,
    );
    log(res.toString());
    if (res?.data['pdfFileUrl'] != null || res?.data['csvFileUrl'] != null) {
      if (selectedreportExportType == 'pdf') {
        await FileStoreLocalStorageUtils.openDownloadedFile(
            context, res?.data['pdfFileUrl'], pl);
      } else {
        await FileStoreLocalStorageUtils.openDownloadedFile(
            context, res?.data['csvFileUrl'], pl);
      }
    }
    // if (selectedreportExportType == 'pdf') {
    //   await FileStoreLocalStorageUtils.openDownloadedFile(
    //       context, res.data['pdfFileUrl'], pl);
    // } else {
    //   await FileStoreLocalStorageUtils.openDownloadedFile(
    //       context, res.data['csvFileUrl'], pl);
    // }
    await getAllReports();
    await pl.hide();
    onPressedCreateItemBack();
    Get.back(closeOverlays: true);
    showSnackBar(
        title: 'Inventory Report',
        message: 'Inventory Report updated successfully');
    // } on DioException catch (e) {
    //   await pl.hide();
    //   log('CREATE Inventory Report :: DIO EXCEPTION => $e');
    // } catch (e) {
    //   await pl.hide();
    //   log('CREATE Inventory Report :: ERROR => $e');
    // }
  }

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('inventory_report_screen', {});
    appController.getAllProductsOfCurrentBusiness('');
    filteredProduct = appController.businessProducts;
    productsController.addListener(filterProducts);

    // filteredInventorys = appController.businessInventorys;
    // InventoryNameController.addListener(filterInventorys);
    super.onInit();
  }

  void setAllItemsReportData(InventoryReportData itemReportData) {
    itemsFromDateController.text =
        DateFormat('yMMMMd').format(itemReportData.fromDate ?? DateTime.now());
    itemsToDateController.text =
        DateFormat('yMMMMd').format(itemReportData.endDate ?? DateTime.now());
    itemsFromDate = itemReportData.fromDate ?? DateTime.now();
    itemsToDate = itemReportData.endDate ?? DateTime.now();
    itemsReportNumber = itemReportData.reportName ?? '';
    inventoryReportNameController.text = itemReportData.reportName ?? '';
    reportTypeController.text = itemReportData.reportType ?? '';
    // selectedInventoryId = (itemReportData.Inventory == null) ? null : itemReportData.Inventory!.id!;
    // InventoryNameController.text = (itemReportData.Inventory == null) ? '' : itemReportData.Inventory!.name!;
    // isInventorySelected = true;
    selectedProducts = itemReportData.product!;
    reportTypeList.clear();
    if (itemReportData.fromDate != null && itemReportData.endDate != null) {
      // Calculate duration between start and end dates
      Duration difference =
          itemReportData.endDate!.difference(itemReportData.fromDate!);
      // Determine report types based on duration
      if (difference.inDays >= 1) {
        reportTypeList.add('Daily');
      }
      if (difference.inDays >= 7) {
        reportTypeList.add('Weekly');
      }
      if (difference.inDays >= 30) {
        reportTypeList.add('Monthly');
      }
      if (difference.inDays >= 365) {
        reportTypeList.add('Yearly');
      }
    }

    /// = = = = = ORIGINAL = = = = =
    // itemsFromDateController.text = DateFormat('yMMMMd').format(itemReportData.fromDate!);
    // itemsToDateController.text = DateFormat('yMMMMd').format(itemReportData.endDate!);
    // itemsFromDate = itemReportData.fromDate;
    // itemsToDate = itemReportData.endDate;
    // itemsReportNumber = itemReportData.reportName.toString();
    // inventoryReportNameController.text = itemReportData.reportName.toString();
    // reportTypeController.text = itemReportData.reportType!;
    // // selectedInventoryId = (itemReportData.Inventory == null) ? null : itemReportData.Inventory!.id!;
    // // InventoryNameController.text = (itemReportData.Inventory == null) ? '' : itemReportData.Inventory!.name!;
    // // isInventorySelected = true;
    // selectedProducts = itemReportData.product!;
    // reportTypeList.clear();
    // if (itemReportData.fromDate != null && itemReportData.endDate != null) {
    //   // Calculate duration between start and end dates
    //   Duration difference = itemReportData.endDate!.difference(itemReportData.fromDate!);
    //   // Determine report types based on duration
    //   if (difference.inDays >= 1) {
    //     reportTypeList.add('Daily');
    //   }
    //   if (difference.inDays >= 7) {
    //     reportTypeList.add('Weekly');
    //   }
    //   if (difference.inDays >= 30) {
    //     reportTypeList.add('Monthly');
    //   }
    //   if (difference.inDays >= 365) {
    //     reportTypeList.add('Yearly');
    //   }
    // }
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Item' && selectedProducts.isEmpty) {
      return 'Product is Required';
    }
    return null;
  }
}
