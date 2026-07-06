import 'dart:ui';
import '../../../../exports.dart';
import '../../../data/models/sales_report_model.dart';
import '../../../data/repositories/reports/sales_report_repository.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_export_report_bottomSheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../../utils/firebase_events.dart';
import '../views/common_report_action_bottom_sheet.dart';
import '../views/create_sales_report_view.dart';
import '../views/edit_sales_report_name_bottomsheet.dart';

class SalesReportPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController salesReportNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController businesssearchController = TextEditingController();
  TextEditingController salesFromDateController = TextEditingController();
  TextEditingController salesToDateController = TextEditingController();
  TextEditingController reportTypeController = TextEditingController();

  final _salesReportNumber = ''.obs;
  String get salesReportNumber => _salesReportNumber.value;
  set salesReportNumber(String value) => _salesReportNumber.value = value;

  final _isSearchEnable = false.obs;
  bool get isSearchEnable => _isSearchEnable.value;
  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _isOpenDropDown = false.obs;
  bool get isOpenDropDown => _isOpenDropDown.value;
  set isOpenDropDown(bool value) => _isOpenDropDown.value = value;

  final _salesFromDate = Rx<DateTime?>(null);
  DateTime? get salesFromDate => _salesFromDate.value;
  set salesFromDate(DateTime? value) => _salesFromDate.value = value;

  final _salesToDate = Rx<DateTime?>(null);
  DateTime? get salesToDate => _salesToDate.value;
  set salesToDate(DateTime? value) => _salesToDate.value = value;

  final _isbusinessSelected = true.obs;
  bool get isbusinessSelected => _isbusinessSelected.value;
  set isbusinessSelected(bool value) => _isbusinessSelected.value = value;

  final _saveLocalPath = ''.obs;
  get saveLocalPath => _saveLocalPath.value;
  set saveLocalPath(value) => _saveLocalPath.value = value;

  final _businessName = <String>[
    'Stationary',
    'Medical',
    'Super Store',
  ].obs;
  List<String> get businessName => _businessName.value;
  set businessName(List<String> value) => _businessName.value = value;

  final _reportTypeList = <String>[
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ].obs;
  List<String> get reportTypeList => _reportTypeList.value;
  set reportTypeList(List<String> value) => _reportTypeList.value = value;

  final bool _isDropDown = false;
  bool get isDropDown => _isDropDown;

  final _selectedValue = <String>[].obs;
  List<String> get selectedValue => _selectedValue.value;
  set selectedValue(List<String> value) => _selectedValue.value = value;

  final _filteredBusiness = <String>[].obs;
  List<String> get filteredBusiness => _filteredBusiness.value;
  set filteredBusiness(List<String> value) => _filteredBusiness.value = value;

  final _selectedBusinessList = <String>[].obs;
  List<String> get selectedBusinessList => _selectedBusinessList.value;
  set selectedBusinessList(List<String> value) =>
      _selectedBusinessList.value = value;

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

  Future<void> pickSalesFromDate() async {
    isOpenDropDown = false;
    DateTime? fromDate;
    fromDate = await pickDate(initialDate: salesFromDate);
    if (fromDate != null) {
      salesToDate = null;
      salesToDateController.clear();
      salesFromDate = fromDate;
      salesFromDateController.text =
          DateFormat('yMMMMd').format(salesFromDate ?? DateTime.now());
    }
    calculateReportTypes(salesFromDate, salesToDate);
  }

  Future<void> pickSalesToDate() async {
    isOpenDropDown = false;
    DateTime? toDate;
    toDate = await pickDate(
        initialDate: salesToDate, firstDate: (salesFromDate ?? DateTime.now()));
    if (toDate != null) {
      salesToDate = toDate;
      salesToDateController.text = DateFormat('yMMMMd').format(salesToDate!);
    }
    calculateReportTypes(salesFromDate, salesToDate);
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

  void filterBusinesses() {
    final query = businesssearchController.text.toLowerCase();
    filteredBusiness = businessName.where((business) {
      final nameLower = business.toLowerCase();
      final numberLower = business.toLowerCase();
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();
    update();
  }

  StreamController<SalesReportModel> streamController =
      StreamController<SalesReportModel>();
  Stream<SalesReportModel> get salesReportDataStream => streamController.stream;

  List<SalesReportData> salesReports = [];
  Future getAllReports() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await SalesReportRepository.getAllSalesReport(
        id: StorageService.getBusinessId(),
      );
      salesReports = res?.data ?? [];
      salesReportList = salesReports;
      streamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  List<SalesReportData> salesReportList = [];

  searchSalesReportList(String searchText, List<SalesReportData> salesReport) {
    try {
      if (searchText.isEmpty) {
        salesReportList = salesReport;
      } else {
        salesReportList = salesReport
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

  deleteSalesReport(String salesReportId, ProgressLoader pl) async {
    await pl.show();
    try {
      await SalesReportRepository.deleteSalesReport(
          salesReportId: salesReportId, pl: pl);
      await getAllReports();
      await pl.hide();
      appController.showToast('SalesReport deleted successfully');
      // showSnackBar(
      //     title: 'SalesReports', message: 'SalesReport deleted successfully');
    } on DioException catch (e) {
      log('DELETE CLIENT :: DIO EXCEPTION => $e');
    } catch (e) {
      log('DELETE CLIENT :: ERROR $e');
    }
  }

  setAllSalesReportData(SalesReportData salesReport) {
    /// NEEL
    salesFromDateController.text =
        DateFormat('yMMMMd').format(salesReport.fromDate ?? DateTime.now());
    salesToDateController.text =
        DateFormat('yMMMMd').format(salesReport.endDate ?? DateTime.now());
    salesFromDate = salesReport.fromDate ?? DateTime.now();
    salesToDate = salesReport.endDate ?? DateTime.now();
    salesReportNumber = salesReport.reportName ?? '';
    salesReportNameController.text = salesReport.reportName ?? '';
    reportTypeController.text = salesReport.reportType ?? '';
    reportTypeList.clear();
    if (salesReport.fromDate != null && salesReport.endDate != null) {
      // Calculate duration between start and end dates
      Duration difference =
          salesReport.endDate!.difference(salesReport.fromDate!);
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
    // salesFromDateController.text = DateFormat('yMMMMd').format(salesReport.fromDate!);
    // salesToDateController.text = DateFormat('yMMMMd').format(salesReport.endDate!);
    // salesFromDate = salesReport.fromDate;
    // salesToDate = salesReport.endDate;
    // salesReportNumber = salesReport.reportName.toString();
    // salesReportNameController.text = salesReport.reportName.toString();
    // reportTypeController.text = salesReport.reportType!;
    // reportTypeList.clear();
    // if (salesReport.fromDate != null && salesReport.endDate != null) {
    //   // Calculate duration between start and end dates
    //   Duration difference = salesReport.endDate!.difference(salesReport.fromDate!);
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

  openActionSheet(SalesReportData salesReport, ProgressLoader pl) {
    Get.bottomSheet(
      CommonReportActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(() => CreateSalesReportView(argData: salesReport));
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
                await deleteSalesReport(salesReport.id!, pl);
              },
            ),
          );
        },
        onOpenIn: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Sales Report',
                report: salesReport,
                btn: 'Open In',
              ),
              isScrollControlled: true);
        },
        onShare: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Sales Report',
                report: salesReport,
                btn: 'Share',
              ),
              isScrollControlled: true);
        },
        onDownload: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Sales Report',
                report: salesReport,
                btn: 'Download',
              ),
              isScrollControlled: true);
        },
      ),
      isScrollControlled: true,
    );
  }

  @pragma('vm:entry-point')
  static void downloadCallback(String id, int status, int progress) {
    final send = IsolateNameServer.lookupPortByName('downloader_send_port');
    send!.send([id, status, progress]);
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('sales_report_screen', {});
    filteredBusiness = businessName;
    businesssearchController.addListener(filterBusinesses);
    super.onInit();
  }

  onPressedCreateSalesBack() {
    salesFromDateController.clear();
    salesToDateController.clear();
    businesssearchController.clear();
    reportTypeController.clear();
    salesReportNameController.clear();
    selectedValue = <String>[];
    salesReportNumber = '';
    salesFromDate = null;
    salesToDate = null;
    update();
    Get.back();
  }

  onPressedSaveReportName() {
    salesReportNumber = salesReportNameController.text;
    update();
    Get.back();
  }

  openEditSalesReportNameBottomSheet() {
    isOpenDropDown = false;
    Get.bottomSheet(const EditSalesReportNameBottomsheet(),
        isScrollControlled: true);
  }

  openExportReportBottomSheet(String? reportId) {
    /* if (salesReportNumber == '') {
      Get.snackbar('Sales Report', 'Please Enter sales report name.');
    } else*/
    /*if (salesFromDate == null) {
      showSnackBar(
          title: 'Sales Report',
          message: 'Please select Sales from date.',
          bgColor: AppColors.red);
    } else if (salesToDate == null) {
      showSnackBar(
          title: 'Sales Report',
          message: 'Please select Sales to date.',
          bgColor: AppColors.red);
    } else if (reportTypeController.text == '') {
      showSnackBar(
          title: 'Sales Report',
          message: 'Please select Report type.',
          bgColor: AppColors.red);
    } else {*/
    isOpenDropDown = false;
    Get.bottomSheet(
        CommonExportReportBottomsheet(
          type: 'Sales Report',
          reportId: reportId,
        ),
        isScrollControlled: true);
    // }
  }

  createReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType) async {
    await pl.show();
    selectedreportExportsType = selectedreportExportType;
    try {
      final res = await SalesReportRepository.createSalesReport(
        data: {
          'business': StorageService.getBusinessId(),
          if (salesReportNumber.isNotEmpty)
            'reportName': salesReportNumber.toString(),
          'fromDate': salesFromDate.toString(),
          'endDate': salesToDate.toString(),
          'reportType': reportTypeController.text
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
      await getAllReports();
      await pl.hide();
      onPressedCreateSalesBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Sales Report', message: 'Sales Report created successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Sales Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Sales Report :: ERROR => $e');
    }
  }

  updateReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType, String salesReportId) async {
    selectedreportExportsType = selectedreportExportType;
    await pl.show();
    try {
      final res = await SalesReportRepository.updateReport(
        salesReportId: salesReportId,
        data: {
          'business': StorageService.getBusinessId(),
          'reportName': salesReportNumber.toString(),
          'fromDate': salesFromDate.toString(),
          'endDate': salesToDate.toString(),
          'reportType': reportTypeController.text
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
      await getAllReports();
      await pl.hide();
      onPressedCreateSalesBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Sales Report', message: 'Sales Report updated successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Sales Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Sales Report :: ERROR => $e');
    }
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    }
    return null;
  }
}
