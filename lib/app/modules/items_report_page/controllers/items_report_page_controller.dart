import '../../../../exports.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/item_report_model.dart';
import '../../../data/repositories/reports/item_report_repository.dart';
import '../../../theme/common_widget/common_client_dialoge.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_export_report_bottomSheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../../utils/firebase_events.dart';
import '../../sales_report_page/views/common_report_action_bottom_sheet.dart';
import '../views/items_report_page_view.dart';

class ItemsReportPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController itemsReportNameController = TextEditingController();
  TextEditingController productsController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController businesssearchController = TextEditingController();
  TextEditingController itemsFromDateController = TextEditingController();
  TextEditingController itemsToDateController = TextEditingController();
  TextEditingController reportTypeController = TextEditingController();
  TextEditingController clientNameController = TextEditingController();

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

  final _selectedClientId = Rx<String?>(null);
  get selectedClientId => _selectedClientId.value;
  set selectedClientId(value) => _selectedClientId.value = value;

  final bool _isDropDown = false;
  bool get isDropDown => _isDropDown;

  final _isSelectedClientNoSale = false.obs;
  bool get isSelectedClientNoSale => _isSelectedClientNoSale.value;
  set isSelectedClientNoSale(bool value) =>
      _isSelectedClientNoSale.value = value;

  final _selectedValue = <String>[].obs;
  List<String> get selectedValue => _selectedValue.value;
  set selectedValue(List<String> value) => _selectedValue.value = value;

  final _filteredClients = <BusinessClient>[].obs;
  List<BusinessClient> get filteredClients => _filteredClients.value;
  set filteredClients(List<BusinessClient> value) =>
      _filteredClients.value = value;

  final _selectedClient = <BusinessClient>[].obs;
  List<BusinessClient> get selectedClient => _selectedClient.value;
  set selectedClient(List<BusinessClient> value) =>
      _selectedClient.value = value;

  final _isclientSelected = false.obs;
  bool get isclientSelected => _isclientSelected.value;
  set isclientSelected(bool value) => _isclientSelected.value = value;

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
          DateFormat('yMMMMd').format(itemsFromDate!);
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

  void filterClients() {
    final query = clientNameController.text.toLowerCase();
    filteredClients = appController.businessClients.where((items) {
      final nameLower = items.name?.toLowerCase() ?? '';
      final numberLower = items.mobileNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();

    // update();
  }

  onPressedSaveReportName() {
    itemsReportNumber = itemsReportNameController.text;
    update();
    Get.back();
  }

  openEditItemReportNameBottomSheet() {
    isOpenDropDown = false;
    Get.bottomSheet(const EditItemsReportNameBottomsheet(),
        isScrollControlled: true);
  }

  onPressedCreateItemBack() {
    itemsFromDateController.clear();
    itemsToDateController.clear();
    businesssearchController.clear();
    reportTypeController.clear();
    itemsReportNameController.clear();
    selectedValue = <String>[];
    itemsFromDate = null;
    itemsToDate = null;
    searchController.clear();
    clientNameController.clear();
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

  StreamController<ItemReportModel> streamController =
      StreamController<ItemReportModel>();
  Stream<ItemReportModel> get itemReportDataStream => streamController.stream;

  List<ItemReportData> itemReports = [];
  Future getAllReports() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await ItemReportRepository.getAllItemReport(
        id: StorageService.getBusinessId(),
      );
      itemReports = res?.data ?? [];
      itemReportList = itemReports;
      streamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  List<ItemReportData> itemReportList = [];

  searchItemsReportList(
      String searchText, List<ItemReportData> itemReportData) {
    try {
      if (searchText.isEmpty) {
        itemReportList = itemReportData;
      } else {
        itemReportList = itemReportData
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

  openActionSheet(ItemReportData itemReportData, ProgressLoader pl) {
    Get.bottomSheet(
      CommonReportActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(() => CreateItemsReportView(argData: itemReportData));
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
                await deleteItemReport(itemReportData.id!, pl);
              },
            ),
          );
        },
        onOpenIn: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Item Report',
                report: itemReportData,
                btn: 'Open in',
              ),
              isScrollControlled: true);
        },
        onShare: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Item Report',
                report: itemReportData,
                btn: 'Share',
              ),
              isScrollControlled: true);
        },
        onDownload: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Item Report',
                report: itemReportData,
                btn: 'Download',
              ),
              isScrollControlled: true);
        },
      ),
      isScrollControlled: true,
    );
  }

  deleteItemReport(String clientReportId, ProgressLoader pl) async {
    await pl.show();
    try {
      await ItemReportRepository.deleteItemReport(
          itemReportId: clientReportId, pl: pl);
      await getAllReports();
      await pl.hide();
      appController.showToast('Item Report deleted successfully');
      // showSnackBar(
      //     title: 'Item Report', message: 'Item Report deleted successfully');
    } on DioException catch (e) {
      log('DELETE Item :: DIO EXCEPTION => $e');
    } catch (e) {
      log('DELETE Item :: ERROR $e');
    }
  }

  openExportReportBottomSheet(String? reportId) {
    /*if (itemsReportNumber == '') {
      Get.snackbar('Item Report', 'Please Enter items report name.');
    } else*/
    if (selectedClientId == null && selectedProducts.isEmpty) {
      showSnackBar(
          title: 'Item Report', message: 'Item Report deleted successfully');
      showSnackBar(
          title: 'Item Report',
          message: 'Client name or Item name filed is required',
          bgColor: AppColors.red);
    } else if (itemsFromDate == null) {
      showSnackBar(
          title: 'Item Report',
          message: 'Please select from date.',
          bgColor: AppColors.red);
    } else if (itemsToDate == null) {
      showSnackBar(
          title: 'Item Report',
          message: 'Please select to date..',
          bgColor: AppColors.red);
    } else if (reportTypeController.text == '') {
      showSnackBar(
          title: 'Item Report',
          message: 'Please select Report type.',
          bgColor: AppColors.red);
    } else {
      isOpenDropDown = false;
      Get.bottomSheet(
          CommonExportReportBottomsheet(
            type: 'Item Report',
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

    try {
      final res = await ItemReportRepository.createItemReport(
        data: {
          'business': StorageService.getBusinessId(),
          if (itemsReportNumber.isNotEmpty)
            'reportName': itemsReportNumber.toString(),
          if (selectedClientId != null) 'client': selectedClientId,
          if (product.isNotEmpty) 'product': product,
          'fromDate': itemsFromDateController.text,
          'endDate': itemsToDateController.text,
          'reportType': reportTypeController.text.toString(),
        },
        reportType: selectedreportExportType,
      );
      if (res?.data['pdfFileUrl'] != null || res?.data['csvFileUrl']) {
        if (selectedreportExportType == 'pdf') {
          await FileStoreLocalStorageUtils.openDownloadedFile(
              context, res?.data['pdfFileUrl'], pl);
        } else {
          await FileStoreLocalStorageUtils.openDownloadedFile(
              context, res?.data['csvFileUrl'], pl);
        }
      }
      await pl.hide();
      await getAllReports();
      onPressedCreateItemBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Item Report', message: 'Item Report created successfully');
    } on DioError catch (e) {
      await pl.hide();
      log('CREATE Item Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Item Report :: ERROR => $e');
    }
    // } on DioError catch (e) {
    //   pl.hide();
    //   log('CREATE Item Report :: DIO EXCEPTION => $e');
    // } catch (e) {
    //   pl.hide();
    //   log('CREATE Item Report :: ERROR => $e');
    // }
  }

  updateReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType, String clientReportId) async {
    List<String> product =
        selectedProducts.map((element) => element.id!).toList();
    selectedreportExportsType = selectedreportExportType;
    await pl.show();
    try {
      final res = await ItemReportRepository.updateReport(
        itemReportId: clientReportId,
        data: {
          'business': StorageService.getBusinessId(),
          'reportName': itemsReportNumber.toString(),
          'client': selectedClientId,
          'product': product,
          'fromDate': itemsFromDateController.text,
          'endDate': itemsToDateController.text,
          'reportType': reportTypeController.text.toString(),
        },
        reportType: selectedreportExportType,
      );
      log(res.toString());

      if (res?.data['pdfFileUrl'] != null || res?.data['csvFileUrl']) {
        if (selectedreportExportType == 'pdf') {
          await FileStoreLocalStorageUtils.openDownloadedFile(
              context, res?.data['pdfFileUrl'], pl);
        } else {
          await FileStoreLocalStorageUtils.openDownloadedFile(
              context, res?.data['csvFileUrl'], pl);
        }
      }
      await getAllReports();
      await pl.hide();
      onPressedCreateItemBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Client Report',
          message: 'Client Report updated successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Client Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Client Report :: ERROR => $e');
    }
  }

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('item_report_screen', {});

    appController.getAllProductsOfCurrentBusiness('');
    filteredProduct = appController.businessProducts;
    productsController.addListener(filterProducts);

    filteredClients = appController.businessClients;
    clientNameController.addListener(filterClients);
    super.onInit();
  }

  void setAllItemsReportData(ItemReportData itemReportData) {
    itemsFromDateController.text =
        DateFormat('yMMMMd').format(itemReportData.fromDate!);
    itemsToDateController.text =
        DateFormat('yMMMMd').format(itemReportData.endDate!);
    itemsFromDate = itemReportData.fromDate ?? DateTime.now();
    itemsToDate = itemReportData.endDate ?? DateTime.now();
    itemsReportNumber = itemReportData.reportName.toString();
    itemsReportNameController.text = itemReportData.reportName ?? '';
    reportTypeController.text = itemReportData.reportType ?? '';
    selectedClientId =
        (itemReportData.client == null) ? null : itemReportData.client!.id!;
    clientNameController.text =
        (itemReportData.client == null) ? '' : itemReportData.client!.name!;
    isclientSelected = true;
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

    /// ORIGINAL
    // itemsFromDateController.text = DateFormat('yMMMMd').format(itemReportData.fromDate!);
    // itemsToDateController.text = DateFormat('yMMMMd').format(itemReportData.endDate!);
    // itemsFromDate = itemReportData.fromDate;
    // itemsToDate = itemReportData.endDate;
    // itemsReportNumber = itemReportData.reportName.toString();
    // itemsReportNameController.text = itemReportData.reportName.toString();
    // reportTypeController.text = itemReportData.reportType!;
    // selectedClientId = (itemReportData.client == null) ? null : itemReportData.client!.id!;
    // clientNameController.text = (itemReportData.client == null) ? '' : itemReportData.client!.name!;
    // isclientSelected = true;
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

  String? validator(String? val, String type) {
    if (type != 'Client' && type != 'Item') {
      if (val!.isEmpty) {
        return '$type is Required';
      }
    } else {
      if (val!.isEmpty && selectedProducts.isEmpty) {
        return 'Client / Item is Required';
      }
    }
    return null;
  }

  openClientSheet() {
    Get.bottomSheet(
      const CommonClientSelectionSheet(page: 'ItemReport'),
      isScrollControlled: true,
    );
  }
}
