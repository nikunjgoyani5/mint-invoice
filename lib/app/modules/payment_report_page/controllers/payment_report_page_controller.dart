import 'dart:convert';

import '../../../../exports.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/payment_report_model.dart';
import '../../../data/repositories/reports/payment_report_repository.dart';
import '../../../theme/common_widget/common_client_dialoge.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_export_report_bottomSheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../../utils/firebase_events.dart';
import '../../sales_report_page/views/common_report_action_bottom_sheet.dart';
import '../views/payment_report_page_view.dart';

class PaymentReportPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController paymentReportNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController businesssearchController = TextEditingController();
  TextEditingController paymentFromDateController = TextEditingController();
  TextEditingController paymentToDateController = TextEditingController();
  TextEditingController reportTypeController = TextEditingController();
  TextEditingController clientNameController = TextEditingController();

  final _paymentReportNumber = ''.obs;
  String get paymentReportNumber => _paymentReportNumber.value;
  set paymentReportNumber(String value) => _paymentReportNumber.value = value;

  final _isSearchEnable = false.obs;
  bool get isSearchEnable => _isSearchEnable.value;
  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _isOpenDropDown = false.obs;
  bool get isOpenDropDown => _isOpenDropDown.value;
  set isOpenDropDown(bool value) => _isOpenDropDown.value = value;

  final _paymentFromDate = Rx<DateTime?>(null);
  DateTime? get paymentFromDate => _paymentFromDate.value;
  set paymentFromDate(DateTime? value) => _paymentFromDate.value = value;

  final _paymentToDate = Rx<DateTime?>(null);
  DateTime? get paymentToDate => _paymentToDate.value;
  set paymentToDate(DateTime? value) => _paymentToDate.value = value;

  final _saveLocalPath = ''.obs;
  get saveLocalPath => _saveLocalPath.value;
  set saveLocalPath(value) => _saveLocalPath.value = value;

  final _reportTypeList = <String>[].obs;
  List<String> get reportTypeList => _reportTypeList.value;
  set reportTypeList(List<String> value) => _reportTypeList.value = value;

  final bool _isDropDown = false;
  bool get isDropDown => _isDropDown;

  final _selectedValue = <String>[].obs;
  List<String> get selectedValue => _selectedValue.value;
  set selectedValue(List<String> value) => _selectedValue.value = value;

  /// == == == == == NEEL == == == ==
  final _invoiceStatusList = <Map<String, dynamic>>[
    /*{'status': false, 'name': 'All'},*/
    {'status': false, 'name': 'Unpaid'},
    {'status': false, 'name': 'Paid'},
    {'status': false, 'name': 'Overdue'},
  ].obs;
  List<Map<String, dynamic>> get invoiceStatusList => _invoiceStatusList.value;
  set invoiceStatusList(List<Map<String, dynamic>> value) =>
      _invoiceStatusList.value = value;

  /// == == == == == ORIGINAL == == == == =
  /*final _invoiceStatusList = <Map<String, dynamic>>[
    {'status': false, 'name': 'All'},
    {'status': false, 'name': 'Unpaid'},
    {'status': false, 'name': 'Paid'},
    {'status': false, 'name': 'Overdue'},
  ].obs;
  List<Map<String, dynamic>> get invoiceStatusList => _invoiceStatusList.value;
  set invoiceStatusList(List<Map<String, dynamic>> value) =>
      _invoiceStatusList.value = value;*/

  final _filteredClients = <BusinessClient>[].obs;
  List<BusinessClient> get filteredClients => _filteredClients.value;
  set filteredClients(List<BusinessClient> value) =>
      _filteredClients.value = value;

  final _isclientSelected = false.obs;
  bool get isclientSelected => _isclientSelected.value;
  set isclientSelected(bool value) => _isclientSelected.value = value;

  final _selectedClientId = Rx<String?>(null);
  get selectedClientId => _selectedClientId.value;
  set selectedClientId(value) => _selectedClientId.value = value;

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

  Future<void> pickPaymentFromDate() async {
    isOpenDropDown = false;
    DateTime? fromDate;
    fromDate = await pickDate(initialDate: paymentFromDate);
    if (fromDate != null) {
      paymentToDate = null;
      paymentToDateController.clear();
      paymentFromDate = fromDate;
      paymentFromDateController.text =
          DateFormat('yMMMMd').format(paymentFromDate!);
    }
    calculateReportTypes(paymentFromDate, paymentToDate);
  }

  Future<void> pickpaymentToDate() async {
    isOpenDropDown = false;
    DateTime? toDate;
    toDate = await pickDate(
        initialDate: paymentToDate,
        firstDate: (paymentFromDate ?? DateTime.now()));
    if (toDate != null) {
      paymentToDate = toDate;
      paymentToDateController.text =
          DateFormat('yMMMMd').format(paymentToDate!);
    }
    calculateReportTypes(paymentFromDate, paymentToDate);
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
    filteredClients = appController.businessClients.where((client) {
      final nameLower = client.name?.toLowerCase() ?? '';
      final numberLower = client.mobileNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();

    // update();
  }

  onPressedSaveReportName() {
    paymentReportNumber = paymentReportNameController.text;
    update();
    Get.back();
  }

  openEditPaymentReportNameBottomSheet() {
    isOpenDropDown = false;
    Get.bottomSheet(const EditPaymentReportNameBottomsheet(),
        isScrollControlled: true);
  }

  onPressedCreatePaymentBack() {
    paymentFromDateController.clear();
    paymentToDateController.clear();
    businesssearchController.clear();
    reportTypeController.clear();
    paymentReportNameController.clear();
    selectedValue = <String>[];
    paymentFromDate = null;
    paymentToDate = null;
    searchController.clear();
    clientNameController.clear();
    reportTypeList.clear();
    paymentReportNumber = '';
    isSearchEnable = false;
    isOpenDropDown = false;
    selectedClientId = null;
    for (int i = 0; i < invoiceStatusList.length; i++) {
      invoiceStatusList[i]['status'] = false;
    }
    update();
    Get.back();
  }

  setAllPaymentReportData(PaymentReportData paymentReport) {
    paymentFromDateController.text =
        DateFormat('yMMMMd').format(paymentReport.fromDate ?? DateTime.now());
    paymentToDateController.text =
        DateFormat('yMMMMd').format(paymentReport.endDate ?? DateTime.now());
    paymentFromDate = paymentReport.fromDate ?? DateTime.now();
    paymentToDate = paymentReport.endDate ?? DateTime.now();
    paymentReportNumber = paymentReport.reportName ?? '';
    paymentReportNameController.text = paymentReport.reportName ?? '';
    reportTypeController.text = paymentReport.reportType ?? '';
    selectedClientId = paymentReport.client ?? '';
    clientNameController.text = paymentReport.client ?? '';
    isclientSelected = true;
    log(jsonEncode(paymentReport.status));
    for (int i = 0; i < _invoiceStatusList.length; i++) {
      String name = _invoiceStatusList[i]['name'];
      if (paymentReport.status!.contains(name)) {
        _invoiceStatusList[i]['status'] = true;
      } else {
        _invoiceStatusList[i]['status'] = false;
      }
    }
    reportTypeList.clear();
    if (paymentReport.fromDate != null && paymentReport.endDate != null) {
      // Calculate duration between start and end dates
      Duration difference =
          paymentReport.endDate!.difference(paymentReport.fromDate!);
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
    // paymentFromDateController.text = DateFormat('yMMMMd').format(paymentReport.fromDate!);
    // paymentToDateController.text = DateFormat('yMMMMd').format(paymentReport.endDate!);
    // paymentFromDate = paymentReport.fromDate;
    // paymentToDate = paymentReport.endDate;
    // paymentReportNumber = paymentReport.reportName.toString();
    // paymentReportNameController.text = paymentReport.reportName.toString();
    // reportTypeController.text = paymentReport.reportType!;
    // selectedClientId = paymentReport.client;
    // clientNameController.text = paymentReport.client.toString();
    // isclientSelected = true;
    // for (int i = 0; i < _invoiceStatusList.length; i++) {
    //   String name = _invoiceStatusList[i]['name'];
    //   if (paymentReport.status!.contains(name)) {
    //     _invoiceStatusList[i]['status'] = true;
    //   } else {
    //     _invoiceStatusList[i]['status'] = false;
    //   }
    // }
    // reportTypeList.clear();
    // if (paymentReport.fromDate != null && paymentReport.endDate != null) {
    //   // Calculate duration between start and end dates
    //   Duration difference = paymentReport.endDate!.difference(paymentReport.fromDate!);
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

  openActionSheet(PaymentReportData paymentReport, ProgressLoader pl) {
    Get.bottomSheet(
      CommonReportActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(() => CreatePaymentReportView(argData: paymentReport));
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
                await deletePaymentReport(paymentReport.id!, pl);
              },
            ),
          );
        },
        onOpenIn: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Payment Report',
                report: paymentReport,
                btn: 'Open in',
              ),
              isScrollControlled: true);
        },
        onShare: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Payment Report',
                report: paymentReport,
                btn: 'Share',
              ),
              isScrollControlled: true);
        },
        onDownload: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Payment Report',
                report: paymentReport,
                btn: 'Download',
              ),
              isScrollControlled: true);
        },
      ),
      isScrollControlled: true,
    );
  }

  StreamController<PaymentReportModel> streamController =
      StreamController<PaymentReportModel>();
  Stream<PaymentReportModel> get paymentReportDataStream =>
      streamController.stream;

  List<PaymentReportData> paymentReports = [];
  Future getAllReports() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await PaymentReportRepository.getAllPaymentReport(
        id: StorageService.getBusinessId(),
      );
      paymentReports = res?.data ?? [];
      paymentReportList = paymentReports;
      streamController.sink.add(res ?? PaymentReportModel());
    } catch (e) {
      log('Get All Payment Report Error :- $e');
    }
  }

  List<PaymentReportData> paymentReportList = [];

  searchPaymentReportList(
      String searchText, List<PaymentReportData> paymentReport) {
    try {
      if (searchText.isEmpty) {
        paymentReportList = paymentReport;
      } else {
        paymentReportList = paymentReport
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

  deletePaymentReport(String paymentReportId, ProgressLoader pl) async {
    await pl.show();
    try {
      await PaymentReportRepository.deletePaymentReport(
          paymentReportId: paymentReportId, pl: pl);
      await getAllReports();
      await pl.hide();
      appController.showToast('PaymentReport deleted successfully');
      // showSnackBar(
      //     title: 'Payment Report',
      //     message: 'PaymentReport deleted successfully');
    } on DioException catch (e) {
      log('DELETE CLIENT :: DIO EXCEPTION => $e');
    } catch (e) {
      log('DELETE CLIENT :: ERROR $e');
    }
  }

  openExportReportBottomSheet(String? reportId) {
    /// == == == == == NEEL == == == == ==
    List<String> status = [];
    if (invoiceStatusList.every((e) => e['status'] == true)) {
      status.add('All');
    }
    for (var element in invoiceStatusList) {
      if (element['status'] == true) {
        status.add(element['name']);
      }
    }

    /// == == == == == == == == == == == == ==

    /// == == == == == ORIGINAL == == == == ==
    /*  List<String> status = [];
    for (var element in invoiceStatusList) {
      log(element.toString());
      if (element['status'] == true) {
        status.add(element['name']);
      }
    }*/
    /// == == == == == == == == == == == == ==
    /// == == == == == == == == == == == == ==
    log(status.toString());
    /*if (paymentReportNumber == '') {
      Get.snackbar('Payment Report', 'Please Enter payment report name.');
    } else*/
    if (selectedClientId == null) {
      showSnackBar(
          title: 'Payment Report',
          message: 'Please select Client.',
          bgColor: AppColors.red);
    } else if (status.isEmpty) {
      showSnackBar(
          title: 'Payment Report',
          message: 'Please select any one invoice status.',
          bgColor: AppColors.red);
    } else if (paymentFromDate == null) {
      showSnackBar(
          title: 'Payment Report',
          message: 'Please select Payment from date.',
          bgColor: AppColors.red);
    } else if (paymentToDate == null) {
      showSnackBar(
          title: 'Payment Report',
          message: 'Please select Payment to date.',
          bgColor: AppColors.red);
    } else if (reportTypeController.text == '') {
      showSnackBar(
          title: 'Payment Report',
          message: 'Please select Report type.',
          bgColor: AppColors.red);
    } else {
      isOpenDropDown = false;
      Get.bottomSheet(
          CommonExportReportBottomsheet(
            type: 'Payment Report',
            reportId: reportId,
          ),
          isScrollControlled: true);
    }
  }

  createReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType) async {
    List<String> status = [];
    for (var element in invoiceStatusList) {
      if (element['status'] == true) {
        status.add(element['name']);
      }
    }

    await pl.show();
    selectedreportExportsType = selectedreportExportType;
    try {
      final res = await PaymentReportRepository.createPaymentReport(
        data: {
          'business': StorageService.getBusinessId(),
          if (paymentReportNumber.isNotEmpty) 'reportName': paymentReportNumber,
          'fromDate': paymentFromDate,
          'endDate': paymentToDate, // optional
          'reportType': reportTypeController.text,
          'client': selectedClientId,
          'status': status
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
      Get.back();
      onPressedCreatePaymentBack();
      // Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Payment Report',
          message: 'Payment Report created successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE payment Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE payment Report :: ERROR => $e');
    }
  }

  updateReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType, String paymentReportId) async {
    List<String> status = [];
    for (var element in invoiceStatusList) {
      if (element['status'] == true) {
        status.add(element['name']);
      }
    }
    selectedreportExportsType = selectedreportExportType;
    await pl.show();
    try {
      final res = await PaymentReportRepository.updateReport(
        paymentReportId: paymentReportId,
        data: {
          'business': StorageService.getBusinessId(),
          'reportName': paymentReportNumber,
          'fromDate': paymentFromDate,
          'endDate': paymentToDate,
          'reportType': reportTypeController.text,
          'client': selectedClientId,
          'status': status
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
      onPressedCreatePaymentBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Payment Report',
          message: 'Payment Report updated successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Payment Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Payment Report :: ERROR => $e');
    }
  }

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('payment_report_screen', {});
    filteredClients = appController.businessClients;
    clientNameController.addListener(filterClients);
    super.onInit();
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Client' && selectedClientId == null) {
      return 'Enter valid client';
    }
    return null;
  }

  openClientSheet() {
    Get.bottomSheet(
      const CommonClientSelectionSheet(page: 'PaymentReport'),
      isScrollControlled: true,
    );
  }
}
