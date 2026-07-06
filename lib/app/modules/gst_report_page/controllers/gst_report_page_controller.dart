import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/gst_report_model.dart';
import '../../../data/repositories/reports/gst_report_repository.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_export_report_bottomSheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../sales_report_page/views/common_report_action_bottom_sheet.dart';
import '../views/gst_report_page_view.dart';

class GstReportPageController extends GetxController {
  TextEditingController gstReportNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController gstFromDateController = TextEditingController();
  TextEditingController gstToDateController = TextEditingController();
  TextEditingController reportTypeController = TextEditingController();

  final _selectedProductId = Rx<String?>(null);
  get selectedProductId => _selectedProductId.value;
  set selectedProductId(value) => _selectedProductId.value = value;

  final _isOpenAllProducts = false.obs;
  bool get isOpenAllProducts => _isOpenAllProducts.value;
  set isOpenAllProducts(bool value) => _isOpenAllProducts.value = value;

  final _gstReportNumber = ''.obs;
  String get gstReportNumber => _gstReportNumber.value;
  set gstReportNumber(String value) => _gstReportNumber.value = value;

  final _isSearchEnable = false.obs;
  bool get isSearchEnable => _isSearchEnable.value;
  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _isOpenDropDown = false.obs;
  bool get isOpenDropDown => _isOpenDropDown.value;
  set isOpenDropDown(bool value) => _isOpenDropDown.value = value;

  final _gstFromDate = Rx<DateTime?>(null);
  DateTime? get gstFromDate => _gstFromDate.value;
  set gstFromDate(DateTime? value) => _gstFromDate.value = value;

  final _gstToDate = Rx<DateTime?>(null);
  DateTime? get gstToDate => _gstToDate.value;
  set gstToDate(DateTime? value) => _gstToDate.value = value;

  final _saveLocalPath = ''.obs;
  get saveLocalPath => _saveLocalPath.value;
  set saveLocalPath(value) => _saveLocalPath.value = value;

  final _reportTypeList = <String>[].obs;
  List<String> get reportTypeList => _reportTypeList.value;
  set reportTypeList(List<String> value) => _reportTypeList.value = value;

  final _selectedreportExportsType = ''.obs;
  get selectedreportExportsType => _selectedreportExportsType.value;
  set selectedreportExportsType(value) =>
      _selectedreportExportsType.value = value;

  final _taskId = ''.obs;
  get taskId => _taskId.value;
  set taskId(value) => _taskId.value = value;

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('gst_report_screen', {});

    super.onInit();
  }

  Future<DateTime?> pickDate(
      {DateTime? initialDate, DateTime? firstDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(2000),
      lastDate: DateTime.now(),
    );
  }

  Future<void> pickGstFromDate() async {
    isOpenDropDown = false;
    DateTime? fromDate;
    fromDate = await pickDate(initialDate: gstFromDate);
    if (fromDate != null) {
      gstToDate = null;
      gstToDateController.clear();
      gstFromDate = fromDate;
      gstFromDateController.text = DateFormat('yMMMMd').format(gstFromDate!);
    }
    calculateReportTypes(gstFromDate, gstToDate);
  }

  Future<void> pickgstToDate() async {
    isOpenDropDown = false;
    DateTime? toDate;
    toDate = await pickDate(
        initialDate: gstToDate, firstDate: (gstFromDate ?? DateTime.now()));
    if (toDate != null) {
      gstToDate = toDate;
      gstToDateController.text = DateFormat('yMMMMd').format(gstToDate!);
    }
    calculateReportTypes(gstFromDate, gstToDate);
  }

  List<String>? calculateReportTypes(DateTime? startDate, DateTime? endDate) {
    reportTypeList.clear();
    reportTypeController.clear;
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

  onPressedCreateGstBack() {
    gstFromDateController.clear();
    gstToDateController.clear();
    reportTypeController.clear();
    gstReportNameController.clear();
    gstFromDate = null;
    gstToDate = null;
    searchController.clear();
    reportTypeList.clear();
    gstReportNumber = '';
    isSearchEnable = false;
    isOpenDropDown = false;
    update();
    Get.back();
  }

  onPressedSaveReportName() {
    gstReportNumber = gstReportNameController.text;
    update();
    Get.back();
  }

  openEditGstReportNameBottomSheet() {
    isOpenDropDown = false;
    Get.bottomSheet(const EditGstReportNameBottomsheet(),
        isScrollControlled: true);
  }

  openExportReportBottomSheet(String? reportId) {
    /*if (gstReportNumber == '') {
      Get.snackbar('Gst Report', 'Please Enter gst report name.');
    } else*/
    if (gstFromDate == null) {
      showSnackBar(
          title: 'Gst Report',
          message: 'Please select from date.',
          bgColor: AppColors.red);
    } else if (gstToDate == null) {
      showSnackBar(
          title: 'Gst Report',
          message: 'Please select to date.',
          bgColor: AppColors.red);
    } else {
      isOpenDropDown = false;
      Get.bottomSheet(
          CommonExportReportBottomsheet(
            type: 'Gst Report',
            reportId: reportId,
          ),
          isScrollControlled: true);
    }
  }

  StreamController<GstReportModel> streamController =
      StreamController<GstReportModel>();
  Stream<GstReportModel> get gstReportDataStream => streamController.stream;

  List<GstReportData> gstReports = [];
  Future getAllReports() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await GstReportRepository.getAllGstReport(
        id: StorageService.getBusinessId(),
      );
      gstReports = res?.data ?? [];
      gstReportList = gstReports;
      streamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  List<GstReportData> gstReportList = [];

  searchGstReportList(String searchText, List<GstReportData> gstReportData) {
    try {
      if (searchText.isEmpty) {
        gstReportList = gstReportData;
      } else {
        gstReportList = gstReportData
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

  openActionSheet(GstReportData gstReportData, ProgressLoader pl) {
    Get.bottomSheet(
      CommonReportActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(() => CreateGstReportView(argData: gstReportData));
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
                await deleteClientReport(gstReportData.id!, pl);
              },
            ),
          );
        },
        onOpenIn: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                  type: 'Gst Report', report: gstReportData, btn: 'Open in'),
              isScrollControlled: true);
        },
        onShare: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                  type: 'Gst Report', report: gstReportData, btn: 'Share'),
              isScrollControlled: true);
        },
        onDownload: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                  type: 'Gst Report', report: gstReportData, btn: 'Download'),
              isScrollControlled: true);
        },
      ),
      isScrollControlled: true,
    );
  }

  deleteClientReport(String clientReportId, ProgressLoader pl) async {
    await pl.show();
    try {
      await GstReportRepository.deleteGstReport(
          gstReportId: clientReportId, pl: pl);
      await getAllReports();
      await pl.hide();
      appController.showToast('Gst Report deleted successfully');
      // showSnackBar(
      //     title: 'Gst Report', message: 'Gst Report deleted successfully');
    } on DioException catch (e) {
      log('DELETE Gst :: DIO EXCEPTION => $e');
    } catch (e) {
      log('DELETE Gst :: ERROR $e');
    }
  }

  Future<void> createReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType) async {
    await pl.show();
    selectedreportExportsType = selectedreportExportType;
    try {
      final res = await GstReportRepository.createGstReport(
        data: {
          'business': StorageService.getBusinessId(),
          if (gstReportNumber.isNotEmpty)
            'reportName': gstReportNumber.toString(),
          'fromDate': gstFromDateController.text,
          'endDate': gstToDateController.text,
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
      onPressedCreateGstBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Gst Report', message: 'Gst Report deleted successfully');
    } on DioError catch (e) {
      await pl.hide();
      log('CREATE Gst Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Gst Report :: ERROR => $e');
    }
  }

  updateReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType, String clientReportId) async {
    selectedreportExportsType = selectedreportExportType;
    await pl.show();
    try {
      final res = await GstReportRepository.updateReport(
        gstReportId: clientReportId,
        data: {
          'business': StorageService.getBusinessId(),
          'reportName': gstReportNumber.toString(),
          'fromDate': gstFromDateController.text,
          'endDate': gstToDateController.text,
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
      onPressedCreateGstBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Gst Report', message: 'Gst Report updated successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Gst Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Gst Report :: ERROR => $e');
    }
  }

  void setAllGstReportData(GstReportData gstReportData) {
    gstFromDateController.text =
        DateFormat('yMMMMd').format(gstReportData.fromDate ?? DateTime.now());
    gstToDateController.text =
        DateFormat('yMMMMd').format(gstReportData.endDate ?? DateTime.now());
    gstFromDate = gstReportData.fromDate ?? DateTime.now();
    gstToDate = gstReportData.endDate ?? DateTime.now();
    gstReportNumber = gstReportData.reportName ?? '';
    gstReportNameController.text = gstReportData.reportName ?? '';
    reportTypeList.clear();
    if (gstReportData.fromDate != null && gstReportData.endDate != null) {
      // Calculate duration between start and end dates
      Duration difference =
          gstReportData.endDate!.difference(gstReportData.fromDate!);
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
    // gstFromDateController.text = DateFormat('yMMMMd').format(gstReportData.fromDate!);
    // gstToDateController.text = DateFormat('yMMMMd').format(gstReportData.endDate!);
    // gstFromDate = gstReportData.fromDate;
    // gstToDate = gstReportData.endDate;
    // gstReportNumber = gstReportData.reportName.toString();
    // gstReportNameController.text = gstReportData.reportName.toString();
    // reportTypeList.clear();
    // if (gstReportData.fromDate != null && gstReportData.endDate != null) {
    //   // Calculate duration between start and end dates
    //   Duration difference = gstReportData.endDate!.difference(gstReportData.fromDate!);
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
    }
    return null;
  }
}
