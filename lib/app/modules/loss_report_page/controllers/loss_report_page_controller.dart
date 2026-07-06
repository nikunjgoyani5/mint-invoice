import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/loss_report_model.dart';
import '../../../data/repositories/reports/loss_report_repository.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_export_report_bottomSheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../sales_report_page/views/common_report_action_bottom_sheet.dart';
import '../views/create_loss_report_view.dart';
import '../views/edit_loss_report_name_bottomsheet.dart';

class LossReportPageController extends GetxController {
  TextEditingController lossReportNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController businesssearchController = TextEditingController();
  TextEditingController lossFromDateController = TextEditingController();
  TextEditingController lossToDateController = TextEditingController();
  TextEditingController reportTypeController = TextEditingController();

  final _lossReportNumber = ''.obs;
  String get lossReportNumber => _lossReportNumber.value;
  set lossReportNumber(String value) => _lossReportNumber.value = value;

  final _isSearchEnable = false.obs;
  bool get isSearchEnable => _isSearchEnable.value;
  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _isOpenDropDown = false.obs;
  bool get isOpenDropDown => _isOpenDropDown.value;
  set isOpenDropDown(bool value) => _isOpenDropDown.value = value;

  final _lossFromDate = Rx<DateTime?>(null);
  DateTime? get lossFromDate => _lossFromDate.value;
  set lossFromDate(DateTime? value) => _lossFromDate.value = value;

  final _lossToDate = Rx<DateTime?>(null);
  DateTime? get lossToDate => _lossToDate.value;
  set lossToDate(DateTime? value) => _lossToDate.value = value;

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

  final _reportTypeList = <String>[].obs;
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

  Future<void> pickLossFromDate() async {
    isOpenDropDown = false;
    DateTime? fromDate;
    fromDate = await pickDate(initialDate: lossFromDate);
    if (fromDate != null) {
      lossToDate = null;
      lossToDateController.clear();
      lossFromDate = fromDate;
      lossFromDateController.text = DateFormat('yMMMMd').format(lossFromDate!);
    }
    calculateReportTypes(lossFromDate, lossToDate);
  }

  Future<void> pickLossToDate() async {
    isOpenDropDown = false;
    DateTime? toDate;
    toDate = await pickDate(
        initialDate: lossToDate, firstDate: (lossFromDate ?? DateTime.now()));
    if (toDate != null) {
      lossToDate = toDate;
      lossToDateController.text = DateFormat('yMMMMd').format(lossToDate!);
    }
    calculateReportTypes(lossFromDate, lossToDate);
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

  StreamController<LossReportModel> streamController =
      StreamController<LossReportModel>();
  Stream<LossReportModel> get lossReportDataStream => streamController.stream;

  List<LossReportData> lossReports = [];
  Future getAllReports() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await LossReportRepository.getAllLossReport(
        id: StorageService.getBusinessId(),
      );
      lossReports = res?.data ?? [];
      lossReportList = lossReports;
      streamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  List<LossReportData> lossReportList = [];

  searchLossReportList(String searchText, List<LossReportData> lossReport) {
    try {
      if (searchText.isEmpty) {
        lossReportList = lossReport;
      } else {
        lossReportList = lossReport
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

  deleteLossReport(String lossReportId, ProgressLoader pl) async {
    await pl.show();
    try {
      await LossReportRepository.deleteLossReport(
          lossReportId: lossReportId, pl: pl);
      await getAllReports();
      await pl.hide();
      appController.showToast('LossReport deleted successfully');
      // showSnackBar(
      //   title: 'LossReports',
      //   message: 'LossReport deleted successfully',
      // );
    } on DioException catch (e) {
      log('DELETE CLIENT :: DIO EXCEPTION => $e');
    } catch (e) {
      log('DELETE CLIENT :: ERROR $e');
    }
  }

  setAllLossReportData(LossReportData lossReport) {
    /// NEEL
    lossFromDateController.text =
        DateFormat('yMMMMd').format(lossReport.fromDate ?? DateTime.now());
    lossToDateController.text =
        DateFormat('yMMMMd').format(lossReport.endDate ?? DateTime.now());
    lossFromDate = lossReport.fromDate ?? DateTime.now();
    lossToDate = lossReport.endDate ?? DateTime.now();
    lossReportNumber = lossReport.reportName ?? '';
    lossReportNameController.text = lossReport.reportName ?? '';
    reportTypeController.text = lossReport.reportType ?? '';
    reportTypeList.clear();
    if (lossReport.fromDate != null && lossReport.endDate != null) {
      // Calculate duration between start and end dates
      Duration difference =
          lossReport.endDate!.difference(lossReport.fromDate!);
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
    // lossFromDateController.text =
    //     DateFormat('yMMMMd').format(lossReport.fromDate!);
    // lossToDateController.text =
    //     DateFormat('yMMMMd').format(lossReport.endDate!);
    // lossFromDate = lossReport.fromDate;
    // lossToDate = lossReport.endDate;
    // lossReportNumber = lossReport.reportName.toString();
    // lossReportNameController.text = lossReport.reportName.toString();
    // reportTypeController.text = lossReport.reportType!;
    // reportTypeList.clear();
    // if (lossReport.fromDate != null && lossReport.endDate != null) {
    //   // Calculate duration between start and end dates
    //   Duration difference =
    //       lossReport.endDate!.difference(lossReport.fromDate!);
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

  openActionSheet(LossReportData lossReport, ProgressLoader pl) {
    Get.bottomSheet(
      CommonReportActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(() => CreateLossReportView(argData: lossReport));
        },
        onDelete: () async {
          Get.back();
          Get.bottomSheet(CommonDeleteWarningBottomSheet(
            onCancel: () {
              Get.back();
            },
            onClose: () {
              Get.back();
            },
            onDelete: () async {
              Get.back();
              await deleteLossReport(lossReport.id!, pl);
            },
          ));
        },
        onOpenIn: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Loss Report',
                report: lossReport,
                btn: 'Open in',
              ),
              isScrollControlled: true);
        },
        onShare: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Loss Report',
                report: lossReport,
                btn: 'Share',
              ),
              isScrollControlled: true);
        },
        onDownload: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Loss Report',
                report: lossReport,
                btn: 'Download',
              ),
              isScrollControlled: true);
        },
      ),
      isScrollControlled: true,
    );
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('loss_report_screen', {});
    filteredBusiness = businessName;
    businesssearchController.addListener(filterBusinesses);
    super.onInit();
  }

  onPressedCreateLossBack() {
    lossFromDateController.clear();
    lossToDateController.clear();
    businesssearchController.clear();
    lossFromDate = null;
    lossToDate = null;
    reportTypeController.clear();
    lossReportNameController.clear();
    selectedValue = <String>[];
    lossReportNumber = '';
    update();
    Get.back();
  }

  onPressedSaveReportName() {
    lossReportNumber = lossReportNameController.text;
    update();
    Get.back();
  }

  openEditLossReportNameBottomSheet() {
    isOpenDropDown = false;
    Get.bottomSheet(const EditLossReportNameBottomsheet(),
        isScrollControlled: true);
  }

  openExportReportBottomSheet(String? reportId) {
    /*if (lossReportNumber == '') {
      Get.snackbar('Loss Report', 'Please Enter loss report name.');
    } else*/
    if (lossFromDate == null) {
      showSnackBar(
          title: 'LossReports',
          message: 'Please select Loss from date.',
          bgColor: AppColors.red);
    } else if (lossToDate == null) {
      showSnackBar(
          title: 'LossReports',
          message: 'Please select Loss to date.',
          bgColor: AppColors.red);
    } else if (reportTypeController.text == '') {
      showSnackBar(
          title: 'LossReports',
          message: 'Please select Report type.',
          bgColor: AppColors.red);
    } else {
      isOpenDropDown = false;
      Get.bottomSheet(
          CommonExportReportBottomsheet(
            type: 'Loss Report',
            reportId: reportId,
          ),
          isScrollControlled: true);
    }
  }

  createReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType) async {
    await pl.show();
    selectedreportExportsType = selectedreportExportType;
    try {
      final res = await LossReportRepository.createLossReport(
        data: {
          'business': StorageService.getBusinessId(),
          if (lossReportNumber.isNotEmpty)
            'reportName': lossReportNumber.toString(),
          'fromDate': lossFromDate.toString(),
          'endDate': lossToDate.toString(),
          'reportType': reportTypeController.text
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
      await getAllReports();
      await pl.hide();
      onPressedCreateLossBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'LossReports', message: 'Loss Report created successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Loss Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Loss Report :: ERROR => $e');
    }
  }

  updateReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType, String lossReportId) async {
    selectedreportExportsType = selectedreportExportType;
    await pl.show();
    try {
      final res = await LossReportRepository.updateReport(
        lossReportId: lossReportId,
        data: {
          'business': StorageService.getBusinessId(),
          'reportName': lossReportNumber.toString(),
          'fromDate': lossFromDate.toString(),
          'endDate': lossToDate.toString(),
          'reportType': reportTypeController.text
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
      await getAllReports();
      await pl.hide();
      onPressedCreateLossBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'LossReports', message: 'Loss Report created successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Loss Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Loss Report :: ERROR => $e');
    }
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    }
    return null;
  }
}
