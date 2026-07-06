import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/client_report_model.dart';
import '../../../data/repositories/reports/client_report_repository.dart';
import '../../../theme/common_widget/common_client_dialoge.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_export_report_bottomSheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../sales_report_page/views/common_report_action_bottom_sheet.dart';
import '../views/client_report_page_view.dart';

class ClientReportPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController clientReportNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController businesssearchController = TextEditingController();
  TextEditingController clientFromDateController = TextEditingController();
  TextEditingController clientToDateController = TextEditingController();
  TextEditingController reportTypeController = TextEditingController();
  TextEditingController clientNameController = TextEditingController();

  final _clientReportNumber = ''.obs;

  String get clientReportNumber => _clientReportNumber.value;

  set clientReportNumber(String value) => _clientReportNumber.value = value;

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _isOpenDropDown = false.obs;

  bool get isOpenDropDown => _isOpenDropDown.value;

  set isOpenDropDown(bool value) => _isOpenDropDown.value = value;

  final _clientFromDate = Rx<DateTime?>(null);

  DateTime? get clientFromDate => _clientFromDate.value;

  set clientFromDate(DateTime? value) => _clientFromDate.value = value;

  final _clientToDate = Rx<DateTime?>(null);

  DateTime? get clientToDate => _clientToDate.value;

  set clientToDate(DateTime? value) => _clientToDate.value = value;

  final _saveLocalPath = ''.obs;

  get saveLocalPath => _saveLocalPath.value;

  set saveLocalPath(value) => _saveLocalPath.value = value;

  final _reportTypeList = <String>[].obs;

  List<String> get reportTypeList => _reportTypeList.value;

  set reportTypeList(List<String> value) => _reportTypeList.value = value;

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

  Future<void> pickClientFromDate() async {
    isOpenDropDown = false;
    DateTime? fromDate;
    fromDate = await pickDate(initialDate: clientFromDate);
    if (fromDate != null) {
      clientToDate = null;
      clientToDateController.clear();
      clientFromDate = fromDate;
      clientFromDateController.text =
          DateFormat('d MMMM y').format(clientFromDate!);
    }
    calculateReportTypes(clientFromDate, clientToDate);
  }

  Future<void> pickclientToDate() async {
    isOpenDropDown = false;
    DateTime? toDate;
    toDate = await pickDate(
        initialDate: clientToDate,
        firstDate: (clientFromDate ?? DateTime.now()));
    if (toDate != null) {
      clientToDate = toDate;
      clientToDateController.text =
          DateFormat('d MMMM y').format(clientToDate!);
    }
    calculateReportTypes(clientFromDate, clientToDate);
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

  // openActionSheet(ClientReportData clientReport, ProgressLoader pl) {
  //   Get.bottomSheet(
  //     CommonReportActionBottomSheet(onEdit: () {
  //       Get.back();
  //       Get.to(() => CreateClientReportView(argData: clientReport));
  //     }, onDelete: () async {
  //       Get.back();
  //       await deleteClientReport(clientReport.id!, pl);
  //     }, onOpenIn: () {
  //       Get.back();
  //       Get.bottomSheet(
  //           CommonTypeReportBottomsheet(
  //             type: 'Client Report',
  //             report: clientReport,
  //           ),
  //           isScrollControlled: true);
  //     }),
  //     isScrollControlled: true,
  //   );
  // }

  void filterClients() {
    final query = clientNameController.text.toLowerCase();
    filteredClients = appController.businessClients.where((client) {
      final nameLower = client.name?.toLowerCase() ?? '';
      final numberLower = client.mobileNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();

    update();
  }

  onPressedSaveReportName() {
    clientReportNumber = clientReportNameController.text;
    update();
    Get.back();
  }

  openEditClientReportNameBottomSheet() {
    isOpenDropDown = false;
    Get.bottomSheet(const EditClientReportNameBottomsheet(),
        isScrollControlled: true);
  }

  StreamController<ClientReportModel> streamController =
      StreamController<ClientReportModel>();

  Stream<ClientReportModel> get clientReportDataStream =>
      streamController.stream;

  List<ClientReportData> clientReports = [];

  Future getAllReports() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await ClientReportRepository.getAllClientReport(
        id: StorageService.getBusinessId(),
      );
      clientReports = res?.data ?? [];
      clientReportList = clientReports;
      streamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  List<ClientReportData> clientReportList = [];

  searchClientReportList(
      String searchText, List<ClientReportData> clientReport) {
    try {
      if (searchText.isEmpty) {
        clientReportList = clientReport;
      } else {
        clientReportList = clientReport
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

  openActionSheet(ClientReportData clientReport, ProgressLoader pl) {
    Get.bottomSheet(
      CommonReportActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(() => CreateClientReportView(argData: clientReport));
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
                await deleteClientReport(clientReport.id!, pl);
              },
            ),
          );
        },
        onOpenIn: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Client Report',
                report: clientReport,
                btn: 'Open in',
              ),
              isScrollControlled: true);
        },
        onShare: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Client Report',
                report: clientReport,
                btn: 'Share',
              ),
              isScrollControlled: true);
        },
        onDownload: () {
          Get.back();
          Get.bottomSheet(
              CommonTypeReportBottomsheet(
                type: 'Client Report',
                report: clientReport,
                btn: 'Download',
              ),
              isScrollControlled: true);
        },
      ),
      isScrollControlled: true,
    );
  }

  deleteClientReport(String clientReportId, ProgressLoader pl) async {
    await pl.show();
    try {
      await ClientReportRepository.deleteClientReport(
          clientReportId: clientReportId, pl: pl);
      await getAllReports();
      await pl.hide();
      appController.showToast('Client Report deleted successfully');
    } on DioException catch (e) {
      log('DELETE CLIENT :: DIO EXCEPTION => $e');
    } catch (e) {
      log('DELETE CLIENT :: ERROR $e');
    }
  }

  onPressedCreateClientBack() {
    clientFromDateController.clear();
    clientToDateController.clear();
    businesssearchController.clear();
    reportTypeController.clear();
    clientReportNameController.clear();
    selectedValue = <String>[];
    clientFromDate = null;
    clientToDate = null;
    searchController.clear();
    clientNameController.clear();
    reportTypeList.clear();
    selectedClient.clear();
    isclientSelected = false;
    clientReportNumber = '';
    isSearchEnable = false;
    isOpenDropDown = false;
    update();
    Get.back();
  }

  openExportReportBottomSheet(String? reportId) {
    /*if (clientReportNumber == '') {
      Get.snackbar('Client Report', 'Please Enter client report name.');
    } else*/
    if (selectedClient.isEmpty) {
      showSnackBar(
          title: 'Client Report',
          message: 'Please select Client.',
          bgColor: AppColors.red);
    } else if (clientFromDate == null) {
      showSnackBar(
          title: 'Client Report',
          message: 'Please select Client from date.',
          bgColor: AppColors.red);
    } else if (clientToDate == null) {
      showSnackBar(
          title: 'Client Report',
          message: 'Please select Client to date.',
          bgColor: AppColors.red);
    } else if (reportTypeController.text == '') {
      showSnackBar(
          title: 'Client Report',
          message: 'Please select Report type.',
          bgColor: AppColors.red);
    } else {
      isOpenDropDown = false;
      Get.bottomSheet(
          CommonExportReportBottomsheet(
            type: 'Client Report',
            reportId: reportId,
          ),
          isScrollControlled: true);
    }
  }

  Future<void> createReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType) async {
    List<String> client = selectedClient.map((element) => element.id!).toList();

    await pl.show();

    selectedreportExportsType = selectedreportExportType;

    try {
      final res = await ClientReportRepository.createClientReport(
        data: {
          'business': StorageService.getBusinessId(),
          if (clientReportNumber.isNotEmpty) 'reportName': clientReportNumber,
          'fromDate': clientFromDateController.text,
          'endDate': clientToDateController.text,
          'reportType': reportTypeController.text,
          'client': client,
          'clientWithNoSales': isSelectedClientNoSale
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
      onPressedCreateClientBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Client Report',
          message: 'Client Report updated successfully');
    } on DioError catch (e) {
      await pl.hide();
      log('CREATE Client Report :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Client Report :: ERROR => $e');
    }
  }

  updateReport(BuildContext context, ProgressLoader pl,
      String selectedreportExportType, String clientReportId) async {
    List<String> client = selectedClient.map((element) => element.id!).toList();
    selectedreportExportsType = selectedreportExportType;
    await pl.show();
    try {
      final res = await ClientReportRepository.updateReport(
        clientReportId: clientReportId,
        data: {
          'business': StorageService.getBusinessId(),
          'reportName': clientReportNumber,
          'fromDate': clientFromDateController.text,
          'endDate': clientToDateController.text,
          'reportType': reportTypeController.text,
          'client': client,
          'clientWithNoSales': isSelectedClientNoSale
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
      onPressedCreateClientBack();
      Get.back(closeOverlays: true);
      showSnackBar(
          title: 'Client Report',
          message: 'Client Report updated successfully');
    } on DioException catch (e) {
      pl.hide();
      log('CREATE Client Report :: DIO EXCEPTION => $e');
    } catch (e) {
      pl.hide();
      log('CREATE Client Report :: ERROR => $e');
    }
  }

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('client_report_screen', {});
    filteredClients = appController.businessClients;
    clientNameController.addListener(filterClients);
    super.onInit();
  }

  void setAllClientReportData(ClientReportData clientReport) {
    clientFromDateController.text =
        DateFormat('yMMMMd').format(clientReport.fromDate ?? DateTime.now());
    clientToDateController.text =
        DateFormat('yMMMMd').format(clientReport.endDate ?? DateTime.now());
    clientFromDate = clientReport.fromDate ?? DateTime.now();
    clientToDate = clientReport.endDate ?? DateTime.now();
    clientReportNumber = clientReport.reportName ?? '';
    clientReportNameController.text = clientReport.reportName ?? '';
    reportTypeController.text = clientReport.reportType ?? '';
    selectedClient = clientReport.client ?? [];
    isclientSelected = true;
    isSelectedClientNoSale = clientReport.clientWithNoSales ?? false;
    reportTypeList.clear();
    if (clientReport.fromDate != null && clientReport.endDate != null) {
      // Calculate duration between start and end dates
      Duration difference =
          clientReport.endDate!.difference(clientReport.fromDate!);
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
    //   clientFromDateController.text = DateFormat('yMMMMd').format(clientReport.fromDate!);
    //   clientToDateController.text = DateFormat('yMMMMd').format(clientReport.endDate!);
    //   clientFromDate = clientReport.fromDate;
    //   clientToDate = clientReport.endDate;
    //   clientReportNumber = clientReport.reportName.toString();
    //   clientReportNameController.text = clientReport.reportName.toString();
    //   reportTypeController.text = clientReport.reportType!;
    //   selectedClient = clientReport.client!;
    //   isclientSelected = true;
    //   isSelectedClientNoSale = clientReport.clientWithNoSales!;
    //   reportTypeList.clear();
    //   if (clientReport.fromDate != null && clientReport.endDate != null) {
    //     // Calculate duration between start and end dates
    //     Duration difference = clientReport.endDate!.difference(clientReport.fromDate!);
    //     // Determine report types based on duration
    //     if (difference.inDays >= 1) {
    //       reportTypeList.add('Daily');
    //     }
    //     if (difference.inDays >= 7) {
    //       reportTypeList.add('Weekly');
    //     }
    //     if (difference.inDays >= 30) {
    //       reportTypeList.add('Monthly');
    //     }
    //     if (difference.inDays >= 365) {
    //       reportTypeList.add('Yearly');
    //     }
    //   }
    // }
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Client' && selectedClient.isEmpty) {
      return 'Please Select a Client';
    }
    return null;
  }

  openClientSheet() {
    Get.bottomSheet(
      const CommonClientSelectionSheet(page: 'ClientReport'),
      isScrollControlled: true,
    );
  }
}
