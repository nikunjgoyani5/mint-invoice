import 'dart:convert';

import 'package:permission_handler/permission_handler.dart';

import '../../../../main.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/all_purchase_record_model.dart';
import '../../../service/notification_services/local_notification_service.dart';
import '../../../theme/common_widget/permission_dailoge.dart';
import '../../../utils/firebase_events.dart';
import '../../../theme/common_widget/no_internet_screen.dart';
import '../../../service/notification_services/one_signal_notification_service.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../../data/models/chart_data_model.dart';
import '../../../../exports.dart';
import '../../../data/connectivity_check/connectivity.dart';
import '../../../data/models/all_type_invoice_data_model.dart';
import '../../../data/models/dashdoard_model.dart';
import '../../../data/models/delivery_note_model.dart';
import '../../../data/models/estimate_list_response_model.dart';
import '../../../data/models/expense_model.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../data/repositories/dashboard_repository.dart';
import '../../../data/repositories/delivery_note_repository.dart';
import '../../../data/repositories/estimate_repository.dart';
import '../../../data/repositories/expense_repository.dart';
import '../../../data/repositories/invoice_repository.dart';
import '../../../data/repositories/purchase_record_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../create_purchase_record_page/views/create_purchase_record_page_view.dart';
import '../../expense_page/controllers/expense_page_controller.dart';
import '../../expense_page/views/create_expense_page.dart';
import '../../expense_page/views/expense_action_sheet.dart';
import '../../quick_report/views/quick_report_main_screen.dart';
import '../../settings_page/controllers/settings_page_controller.dart';
import '../views/action_sheet.dart';
import '../views/edit_business_info_page_view.dart';
import '../views/exit_demo_sheet.dart';
import '../views/exit_sheet.dart';
import '../views/home_page_view.dart';

part 'home_enums.dart';

class HomePageController extends GetxController {
  int iapCloseCount = 0;
  int invoiceFilterTabbarValue() => invoiceFilterValue;
  int invoiceFilterValue = 0;
  int estimateFilterTabbarValue() => estimateFilterValue;
  int estimateFilterValue = 0;
  TextEditingController businessNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController industryController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController gstNumberController = TextEditingController();
  CarouselSliderController carouselController = CarouselSliderController();
  // NewIapScreenController controller = Get.put(NewIapScreenController());

  final _maxMobileLength = 10.obs;
  int get maxMobileLength => _maxMobileLength.value;
  set maxMobileLength(int value) => _maxMobileLength.value = value;

  final _selectedCountry = 'IN'.obs;
  String get selectedCountry => _selectedCountry.value;
  set selectedCountry(String value) => _selectedCountry.value = value;

  final _position = Rx<Position?>(null);
  Position? get position => _position.value;
  set position(Position? value) => _position.value = value;

  final _businessLogoPath = Rx<String?>(null);
  get businessLogoPath => _businessLogoPath.value;
  set businessLogoPath(value) => _businessLogoPath.value = value;

  final _isStoryWallentSync = false.obs;
  bool get isStoryWallentSync => _isStoryWallentSync.value;
  set isStoryWallentSync(bool value) => _isStoryWallentSync.value = value;

  bool isPanelOpen = false;

  final _selectedType = Types.invoice.obs;

  Types get selectedType => _selectedType.value;

  set selectedType(Types value) => _selectedType.value = value;

  final _selectedInvoiceFilter = InvoiceFilter.all.obs;

  InvoiceFilter get selectedInvoiceFilter => _selectedInvoiceFilter.value;

  set selectedInvoiceFilter(InvoiceFilter value) =>
      _selectedInvoiceFilter.value = value;

  final _selectedEstimateFilter = EstimateFilter.all.obs;

  EstimateFilter get selectedEstimateFilter => _selectedEstimateFilter.value;

  set selectedEstimateFilter(EstimateFilter value) =>
      _selectedEstimateFilter.value = value;

  final _selectedDeliveryNoteFilter = DeliveryNoteFilter.all.obs;

  DeliveryNoteFilter get selectedDeliveryNoteFilter =>
      _selectedDeliveryNoteFilter.value;

  set selectedDeliveryNoteFilter(DeliveryNoteFilter value) =>
      _selectedDeliveryNoteFilter.value = value;

  final _selectedDashboardFilter = DashboardFilter.invoice.obs;

  DashboardFilter get selectedDashboardFilter => _selectedDashboardFilter.value;

  set selectedDashboardFilter(DashboardFilter value) =>
      _selectedDashboardFilter.value = value;

  final _tileTypeMenuSelected = true.obs;

  bool get tileTypeMenuSelected => _tileTypeMenuSelected.value;

  set tileTypeMenuSelected(bool value) => _tileTypeMenuSelected.value = value;

  final _tileTypeMoreMenuSelected = true.obs;

  bool get tileTypeMoreMenuSelected => _tileTypeMoreMenuSelected.value;

  set tileTypeMoreMenuSelected(bool value) =>
      _tileTypeMoreMenuSelected.value = value;

  final _selectedDashboardTab = DashboardTab.invoice.obs;

  DashboardTab get selectedDashboardTab => _selectedDashboardTab.value;

  set selectedDashboardTab(DashboardTab value) =>
      _selectedDashboardTab.value = value;

  final _selectedCalenderDate = DateTime.now().obs;

  DateTime get selectedCalenderDate => _selectedCalenderDate.value;

  set selectedCalenderDate(DateTime value) =>
      _selectedCalenderDate.value = value;

  final _selectIndex = 1.obs;

  int get selectIndex => _selectIndex.value;

  set selectIndex(int value) => _selectIndex.value = value;

  final _isLoadAPI = false.obs;

  bool get isLoadAPI => _isLoadAPI.value;

  set isLoadAPI(bool value) => _isLoadAPI.value = value;

  final _isOpenChartDropdown = false.obs;

  bool get isOpenChartDropdown => _isOpenChartDropdown.value;

  set isOpenChartDropdown(bool value) => _isOpenChartDropdown.value = value;

  final _selectedDropdownFilter = 'Day'.obs;

  String get selectedDropdownFilter => _selectedDropdownFilter.value;

  set selectedDropdownFilter(String value) =>
      _selectedDropdownFilter.value = value;

  final _notificationGranted = false.obs;
  bool get notificationGranted => _notificationGranted.value;
  set notificationGranted(bool value) => _notificationGranted.value = value;

  final _exactAlarmGranted = false.obs;
  bool get exactAlarmGranted => _exactAlarmGranted.value;
  set exactAlarmGranted(bool value) => _exactAlarmGranted.value = value;

  Widget buildItem(int i) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Container(
          width: 80,
          padding: const EdgeInsets.all(20),
          color: Colors.blue[100 * ((i % 8) + 1)],
          child: Center(
            child: Text(
              i.toString(),
            ),
          ),
        ),
      ),
    );
  }

  final _bottomNavigationList = <Map<String, dynamic>>[
    {
      'name': 'dashboard',
      'selectedIcon': Assets.icons.dashboardFill.svg(),
      'icon': Assets.icons.dashboard.svg()
    },
    {
      'name': 'document',
      'selectedIcon': Assets.icons.documentFill.svg(),
      'icon': Assets.icons.document.svg()
    },
    {
      'name': 'More',
      'selectedIcon': Assets.icons.more.svg(),
      'icon': Assets.icons.moreFill.svg()
    }
  ].obs;

  List<Map<String, dynamic>> get bottomNavigationList =>
      _bottomNavigationList.value;

  set bottomNavigationList(List<Map<String, dynamic>> value) =>
      _bottomNavigationList.value = value;

  GetSingleInvoiceModel? getSingleInvoiceModel;
  GetSinglePurchaseModel? getSinglePurchaseModel;
  GetSingleEstimateModel? getSingleEstimateModel;
  GetSingleDeliveryNoteModel? getSingleDeliveryNoteModel;
  GetSingleExpenssModel? getSingleExpenssModel;

  ScrollController? scrollController;
  ScrollController scrollbarScrollController = ScrollController();
  final _lastStatus = false.obs;

  bool get lastStatus => _lastStatus.value;

  set lastStatus(bool value) => _lastStatus.value = value;

  final _isShrink = false.obs;

  bool get isShrink {
    return scrollController!.hasClients &&
        scrollController!.offset > (460.h - kToolbarHeight);
  }

  set isShrink(bool value) => _isShrink.value = value;

  void _scrollListener() {
    if (isShrink != lastStatus) {
      log('isShrink :- $isShrink');
      lastStatus = isShrink;
      update();
    }
  }

  onTapSingleInvoice(ProgressLoader pl, String id, String type) async {
    await pl.show();
    // try {
    if (type == 'Invoice') {
      getSingleInvoiceModel =
          await InvoiceRepository.getInvoicesById(invoiceId: id);
      await pl.hide();
      DateTime issueDate =
          getSingleInvoiceModel?.data?.issueDate ?? DateTime.now();
      DateTime dueDate = getSingleInvoiceModel?.data?.dueDate ?? DateTime.now();

      Get.to(() => CommonPreviewUpdateDeleteView(
            templateUrl: getSingleInvoiceModel?.data?.templateUrl ?? '',
            pageType: type,
            issuedate: issueDate,
            dueDate: dueDate,
            typeNumber: getSingleInvoiceModel?.data?.invoiceNumber ?? '',
            status: getSingleInvoiceModel?.data?.invoiceStatus ?? '',
            clientName: getSingleInvoiceModel?.data?.client?.name ?? '',
            totalAmount: getSingleInvoiceModel?.data?.total.toString() ?? '',
            typesData: getSingleInvoiceModel?.data,
            fromCreate: false,
          ));
    } else if (type == 'Estimate') {
      getSingleEstimateModel =
          await EstimateRepository.getEstimateById(estimateId: id);
      await pl.hide();
      DateTime issueDate =
          getSingleEstimateModel?.data?.issueDate ?? DateTime.now();
      DateTime dueDate =
          getSingleEstimateModel?.data?.dueDate ?? DateTime.now();

      Get.to(() => CommonPreviewUpdateDeleteView(
            templateUrl: getSingleEstimateModel?.data?.templateUrl ?? '',
            pageType: type,
            issuedate: issueDate,
            dueDate: dueDate,
            typeNumber: getSingleEstimateModel?.data?.estimateNumber ?? '',
            status: getSingleEstimateModel?.data?.estimateStatus ?? '',
            clientName: getSingleEstimateModel?.data?.client?.name ?? '',
            totalAmount: getSingleEstimateModel?.data?.total.toString() ?? '',
            typesData: getSingleEstimateModel?.data,
            fromCreate: false,
          ));
    } else if (type == 'Delivery Note') {
      getSingleDeliveryNoteModel =
          await DeliveryNoteRepository.getDeliveryNoteById(deliveId: id);
      await pl.hide();
      DateTime issueDate =
          getSingleDeliveryNoteModel?.data?.issueDate ?? DateTime.now();
      DateTime dueDate =
          getSingleDeliveryNoteModel?.data?.deliveryDate ?? DateTime.now();

      Get.to(() => CommonPreviewUpdateDeleteView(
            templateUrl: getSingleDeliveryNoteModel!.data!.templateUrl,
            pageType: 'Delivery',
            issuedate: issueDate,
            dueDate: dueDate,
            typeNumber: getSingleDeliveryNoteModel?.data?.deliveryNumber ?? '',
            status: getSingleDeliveryNoteModel?.data?.deliveryStatus ?? '',
            clientName: getSingleDeliveryNoteModel?.data?.client?.name ?? '',
            totalAmount:
                getSingleDeliveryNoteModel?.data?.total.toString() ?? '',
            typesData: getSingleDeliveryNoteModel?.data,
            fromCreate: false,
          ));
    } else if (type == 'Purchase') {
      getSinglePurchaseModel =
          await PurchaseRecordRepository.getPurchaseById(purchaseId: id);
      await pl.hide();
      DateTime issueDate =
          getSinglePurchaseModel?.data?.purchaseDate ?? DateTime.now();
      DateTime dueDate =
          getSinglePurchaseModel?.data?.dueDate ?? DateTime.now();

      Get.to(() => CommonPreviewUpdateDeleteView(
            templateUrl: getSinglePurchaseModel?.data?.templateUrl,
            pageType: 'Purchase',
            issuedate: issueDate,
            dueDate: dueDate,
            typeNumber: getSinglePurchaseModel?.data?.purchaseName ?? '',
            status: getSinglePurchaseModel?.data?.status ?? '',
            clientName: getSinglePurchaseModel?.data?.supplier?.name ?? '',
            totalAmount: getSinglePurchaseModel?.data?.total.toString() ?? '',
            typesData: getSinglePurchaseModel?.data,
            fromCreate: false,
          ));
    } else if (type == 'Expense') {
      ExpensePageController expenssController =
          Get.put(ExpensePageController());
      getSingleExpenssModel =
          await ExpenseRepository.getEspanssById(expenssId: id);
      await pl.hide();
      Get.to(() => CreateExpensePage(
            expense: getSingleExpenssModel?.data,
          ));
    }
    // } catch (e) {
    //   await pl.hide();
    //   log(e.toString());
    // }
    await pl.hide();
  }

  onLongPressedSingleInvoice(ProgressLoader pl, String type,
      {String? id}) async {
    await pl.show();
    try {
      if (type.toLowerCase() == 'invoice') {
        getSingleInvoiceModel =
            await InvoiceRepository.getInvoicesById(invoiceId: id ?? '');
        await pl.hide();
        Get.bottomSheet(
          ActionSheet(
            type: Types.invoice,
            id: id ?? '',
            status: getSingleInvoiceModel?.data?.invoiceStatus ?? '',
            invoiceData: getSingleInvoiceModel?.data ?? InvoiceData(),
            data: getSingleInvoiceModel?.data ?? InvoiceData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      if (type.toLowerCase() == 'estimate') {
        getSingleEstimateModel =
            await EstimateRepository.getEstimateById(estimateId: id ?? '');
        await pl.hide();
        Get.bottomSheet(
          ActionSheet(
            type: Types.estimate,
            id: id ?? '',
            status: getSingleEstimateModel?.data?.estimateStatus ?? '',
            estimateData: getSingleEstimateModel?.data ?? EstimateData(),
            data: getSingleEstimateModel?.data ?? EstimateData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      if (type.toLowerCase() == 'delivery note') {
        getSingleDeliveryNoteModel =
            await DeliveryNoteRepository.getDeliveryNoteById(
                deliveId: id ?? '');
        await pl.hide();
        Get.bottomSheet(
          ActionSheet(
            type: Types.deliveryNote,
            id: id ?? '',
            status: getSingleDeliveryNoteModel?.data?.deliveryStatus ?? '',
            deliveryNoteData:
                getSingleDeliveryNoteModel?.data ?? DeliveryNoteData(),
            data: getSingleDeliveryNoteModel?.data ?? DeliveryNoteData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      if (type.toLowerCase() == 'purchase') {
        getSinglePurchaseModel = await PurchaseRecordRepository.getPurchaseById(
            purchaseId: id ?? '');
        await pl.hide();
        Get.bottomSheet(
          PurchaseRecordActionSheet(
            data: getSinglePurchaseModel?.data ?? PurchaseData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      if (type.toLowerCase() == 'expense') {
        getSingleExpenssModel =
            await ExpenseRepository.getEspanssById(expenssId: id ?? '');
        await pl.hide();
        if (ExpensePageController().initialized) {
          Get.delete<ExpensePageController>();
        }
        if (ExpensePageController().initialized == false) {
          Get.put(ExpensePageController());
        }
        Get.bottomSheet(
          ExpenseActionSheet(
            expenseData: getSingleExpenssModel?.data ?? ExpenseData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        ).then((e) {
          Future.delayed(const Duration(milliseconds: 500), () {
            Get.delete<ExpensePageController>();
          });
        });
      }
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: type,
        message: e.response?.data['message'] ?? 'Something went wrong',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
    }
  }

  Future<void> checkPermissions() async {
    notificationGranted = await Permission.notification.isGranted;
    exactAlarmGranted = await Permission.scheduleExactAlarm.isGranted;
    update();
  }

  Future<void> showPermissionDailoge() async {
    if (Platform.isIOS) {
      await initScheduleNotification();
    } else {
      await checkPermissions();
      if (!notificationGranted || !exactAlarmGranted) {
        await Get.dialog(
          const PermissionDailoge(),
        );
      } else if (exactAlarmGranted) {
        await initScheduleNotification();
      }
    }
  }

  Future<void> initScheduleNotification() async {
    if (subActive != true) {
      await LocalNotificationService.scheduleRandomNotificationsOffer();
      await LocalNotificationService.scheduleRandomNotificationsTrial();
      await LocalNotificationService.scheduleRandomNotificationsActivity();
    }
  }

  Future updateUserSession() async {
    try {
      final res = await AuthRepository.updateUserSessionCount();
      log('User Session Count :- ${StorageService.getUserSessionCount()}');
    } catch (e) {
      log('Error Is Here :- $e');
    }
  }

  @override
  void onInit() async {
    clearAllInvoiceList();
    FirebaseEvents.setFirebaseEvent('Home_screen', {});
    Timer(const Duration(milliseconds: 500), () {
      showPermissionDailoge();
    });
    ADService().loadNativeAd(AdsLabel.exitApp);
    ADService().showNativeAds(AdsLabel.exitApp);
    adService.loadInterAds(AdsLabel.homeIntrestitial);
    await OneSignalNotificationService.requestNotificationPermission();
    scrollController = ScrollController()..addListener(_scrollListener);
    await RevenueCatService.getOfferings();
    await networkConnectionServices.checkInternetConnection();
    await onHomeInitiate();
    int appOpenTime = StorageService.getAppOpenTime();
    appOpenTime++;
    StorageService.saveAppOpenTime(appOpenTime);
/*    Future.delayed(Duration(seconds: 2)).then((value) {
      
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
    },);*/
    super.onInit();
  }

  @override
  onReady() async {
    await onBusinessNotFound();
    await internetConnectivityListner();
    // showIAPScreen();
    super.onReady();
  }

  // showIAPScreen() {
  //   Future.delayed(Duration.zero).then(
  //     (value) {
  //       if (StorageService.getSubStatus() == false) {
  //         if (appController.isShowNewIAP == true) {
  //           controller.hideCloseBtnFunc();
  //           Get.toNamed(Routes.NEW_IAP_SCREEN);
  //         } else {
  //           Get.toNamed(
  //             Routes.SUBSCRIPTION_PAGE,
  //           );
  //         }on
  //       }
  //     },
  //   );
  // }

  onBusinessNotFound() async {
    if (appController.selectedBusiness == null) {
      await Get.to(() => const NoInternetScreen());
      update();
    }
  }

  internetConnectivityListner() async {
    if (!networkConnectionServices.isNetworkConnected) {
      await Get.to(() => const NoInternetScreen());
      update();
    }
  }

  DashboardModel? dashboardModel;

  getAllDashboardData({bool canUpdateController = false}) async {
    isLoadAPI = true;
    if (canUpdateController) {
      update();
    }
    // try {
    if (StorageService.getBusinessId() == '') return;
    final res = await DashboardRepository.getAllDashboardData(
        id: StorageService.getBusinessId());
    dashboardModel = res;
    if (dashboardModel != null) {
      if (dashboardModel!.data!.invoiceGraphData!.isNotEmpty) {
        dashboardModel!.data!.invoiceGraphData!
            .insert(0, EGraphDatum(label: 'Jan', value: 0));
      }
      if (dashboardModel!.data!.estimateGraphData!.isNotEmpty) {
        dashboardModel!.data!.estimateGraphData!
            .insert(0, EGraphDatum(label: 'Jan', value: 0));
      }
    }
    isLoadAPI = false;
    update();
    // } catch (e) {
    //   isLoadAPI = false;
    //   update();
    //   log(e.toString());
    // }
  }

  ChartDataModel? chartDataModel;
  bool isLoadChart = false;

  getChartData(String chartFilter) async {
    isLoadChart = true;
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await DashboardRepository.getAllChartData(
          id: StorageService.getBusinessId(), filter: chartFilter);
      chartDataModel = res;
      isLoadChart = false;
      update();
    } catch (e) {
      isLoadChart = false;
      update();
      log(e.toString());
    }
  }

  clearAllInvoiceList() async {
    if (networkConnectionServices.isNetworkConnected == true) {
      if (!StorageService.getUserGenerateFirstInvoice()) {
        Future.delayed(const Duration(milliseconds: 50), () {
          Get.toNamed(Routes.CREATE_INVOICE_PAGE,
              arguments: [null, null, null, null]);
        });
      }
    }
    appController.businessInvoiceList.clear();
    appController.isBusinessListLoading = true;
    appController.update();
  }

  Future<void> onHomeInitiate() async {
    await updateUserSession();
    await appController.getAllBusinessInfo();
    await appController.getSubscriptionStatus();
    await appController.getAllBusinessInvoices();
    update();
    appController.getAllTax();
    appController.getAllClientsOfCurrentBusiness();
    appController.getAllSupplierOfCurrentBusiness();
    appController.getAllPaymentDetails();
    appController.update();
    update();
  }

  bool isDeliveryListLoading = false;

  Future<void> getAllBusinessDeliveryNote() async {
    isDeliveryListLoading = true;
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await DeliveryNoteRepository.getAllDeliveryNote(
          id: StorageService.getBusinessId());
      appController.businessDeliveryList.assignAll(res?.data ?? []);
      isDeliveryListLoading = false;
      appController.update();
      update();
    } catch (e) {
      isDeliveryListLoading = false;
      log(e.toString());
    }
    isDeliveryListLoading = false;
    update();
  }

  void onTypeChanged(Types value) async {
    selectedType = value;
    if (selectedType == Types.deliveryNote) {
      selectedDeliveryNoteFilter = DeliveryNoteFilter.all;
      getAllBusinessDeliveryNote();
    } else if (selectedType == Types.posBills) {
      Get.to(() => const QuickReportMainScreen());
    } else if (selectedType == Types.estimate) {
      await getAllBusinessEstimates();
    } else if (selectedType == Types.invoice) {
      selectedInvoiceFilter = InvoiceFilter.all;
      await appController.getAllBusinessInvoices();
      appController.update();
    }
    update();
  }

  void onInvoiceFilterChanged(InvoiceFilter value) {
    selectedInvoiceFilter = value;
  }

  void onEstimateFilterChanged(EstimateFilter value) {
    selectedEstimateFilter = value;
  }

  void onDeliveryNoteFilterChanged(DeliveryNoteFilter value) {
    selectedDeliveryNoteFilter = value;
  }

  void onDashboardFilterChanged(DashboardFilter value) {
    selectedDashboardFilter = value;
  }

  void menuTypeChanged() {
    tileTypeMenuSelected = !tileTypeMenuSelected;
  }

  void moreMenuTypeChanged() {
    tileTypeMoreMenuSelected = !tileTypeMoreMenuSelected;
  }

  void onCreateInvoicePressed() {
    FirebaseEvents.setFirebaseEvent('home_create_new_invoice_button_event', {});
    HapticFeedback.selectionClick();
    if (_selectedType.value == Types.invoice) {
      Get.toNamed(Routes.CREATE_INVOICE_PAGE,
          arguments: [null, null, null, null]);
    } else if (_selectedType.value == Types.estimate) {
      Get.toNamed(Routes.CREATE_ESTIMATE_PAGE, arguments: [null, null]);
    } else {
      Get.toNamed(
        Routes.CREATE_DELIVERY_NOTE_PAGE,
        arguments: [null, null, null],
      );
    }
  }

  clickViewAllBtn(String type) {
    if (type == 'Invoice') {
      Get.to(
        () => AllTypesInvoiceData(type: DashboardFilter.invoice),
      );
    } else if (type == 'Estimate') {
      Get.to(() => AllTypesInvoiceData(type: DashboardFilter.estimate));
    } else {
      Get.to(() => AllTypesInvoiceData(type: DashboardFilter.deliveryNote));
    }
  }

  void onCreateDashboardCreateButton() async {
    HapticFeedback.selectionClick();
    if (selectedDashboardFilter == DashboardFilter.invoice) {
      await Get.toNamed(Routes.CREATE_INVOICE_PAGE,
          arguments: [null, null, null, null]);
    } else if (selectedDashboardFilter == DashboardFilter.estimate) {
      await Get.toNamed(Routes.CREATE_ESTIMATE_PAGE, arguments: [null, null]);
    } else if (selectedDashboardFilter == DashboardFilter.deliveryNote) {
      await Get.toNamed(Routes.CREATE_DELIVERY_NOTE_PAGE,
          arguments: [null, null, null]);
    } else if (selectedDashboardFilter == DashboardFilter.expenss) {
      await Get.toNamed(Routes.EXPENSE_PAGE);
    } else if (selectedDashboardFilter == DashboardFilter.purchase) {
      await Get.toNamed(Routes.CREATE_PURCHASE_RECORD_PAGE,
          arguments: [null, null]);
    }
    await getAllDashboardData();
  }

  void dashboardCalcView() {
    Get.bottomSheet(
      const DashboardCalenderView(
        isQuickReport: false,
      ),
      isScrollControlled: true,
    );
  }

  bool isEstimateListLoading = false;

  Future<void> getAllBusinessEstimates() async {
    isEstimateListLoading = true;
    update();
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await EstimateRepository.getAllEstimates(
          id: StorageService.getBusinessId());
      appController.businessEstimateList.assignAll(res?.data ?? []);
      update();
    } catch (e) {
      isEstimateListLoading = false;
      log(e.toString());
    }
    isEstimateListLoading = false;
    update();
  }

  onPressedDuplicateGenerateInvoice(
    ProgressLoader pl, {
    InvoiceData? invoiceData,
    bool isAllData = false,
  }) async {
    await pl.show();
    try {
      final res = await InvoiceRepository.createDuplicateInvoice(
          businessID: StorageService.getBusinessId(),
          invoiceId: invoiceData!.id!);
      await appController.getAllBusinessInvoices();
      await pl.hide();
      appController.update();
      update();
      if (isAllData) {
        Get.back();
      }
      if (selectedDashboardTab == DashboardTab.invoice) {
        getAllDashboardData(canUpdateController: true);
      }
      appController.showToast(
          '${res?.data['message'] ?? 'Invoice create successfully!}'}');
    } on DioException catch (e) {
      await pl.hide();
      log('DUPLICATE INVOICE == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DUPLICATE INVOICE == ERROR == $e');
    }
  }

  onPressedCloseDemoMode({required Function onTapYes}) async {
    Get.dialog(
      AlertDialog(
        // icon: iconName,
        // contentPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
        iconPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        buttonPadding: EdgeInsets.zero,
        actionsPadding: EdgeInsets.zero,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(20.h),
            Assets.icons.exitApp.svg(),
            Gap(20.h),
            Text(
              'Are you sure?',
              style: TextStyles.bold(22.sp),
            ),
            Gap(15.h),
            Text(
              'Exit the demo mode and begin setting the app for your business.',
              style: TextStyles.medium(20.sp),
              textAlign: TextAlign.center,
            ).paddingSymmetric(horizontal: 30.w),
            Gap(25.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: CommonButton(
                      onPressed: () {
                        Get.back();
                      },
                      color: AppColors.grey929da9,
                      widget: Text(
                        'Cancel',
                        style: TextStyles.regular(20.sp,
                            fontColor: AppColors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Gap(10.w),
                  Expanded(
                    child: CommonButton(
                      onPressed: () {
                        onTapYes.call();
                      },
                      widget: Text(
                        'Leave',
                        style: TextStyles.regular(20.sp,
                            fontColor: AppColors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Gap(10.h)
          ],
        ),
      ),
    );
  }

  onPressedDuplicateGenerateEstimate(
    ProgressLoader pl, {
    EstimateData? estimateData,
    bool isAllData = false,
  }) async {
    try {
      await pl.show();
      Response? res = await EstimateRepository.createDuplicateEstimate(
          businesssID: StorageService.getBusinessId(),
          estimateId: estimateData!.id!);
      await getAllBusinessEstimates();
      await pl.hide();
      appController.update();
      update();
      if (isAllData) {
        Get.back();
      }
      appController.showToast(
          '${res?.data['message'] ?? 'Estimate create successfully!}'}');
    } on DioException catch (e) {
      await pl.hide();
      log('DUPLICATE ESTIMATE == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DUPLICATE ESTIMATE == ERROR == $e');
    }
  }

  onPressedDuplicateGenerateDeliveryNote(
    ProgressLoader pl, {
    DeliveryNoteData? deliveryData,
    bool isAllData = false,
  }) async {
    try {
      await pl.show();
      Response? res = await DeliveryNoteRepository.createDuplicateDeliveryNote(
          businessID: StorageService.getBusinessId(),
          deliveryNoteId: deliveryData!.id!);
      await getAllBusinessDeliveryNote();
      await pl.hide();
      appController.update();
      update();
      if (isAllData) {
        Get.back();
      }
      appController.showToast(
          '${res?.data['message'] ?? 'Delivery Note create successfully!'}');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Delivery Note',
        message: '${e.response?.data['message'] ?? 'Something went wrong'}',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('DUPLICATE DELIVERY NOTE == ERROR == $e');
    }
  }

  onPressedDuplicateGenerateExpense(ProgressLoader pl,
      {ExpenseData? expenseData}) async {
    try {
      if (StorageService.getBusinessId() == '') return;

      Response? res = await ExpenseRepository.createExpanse(
        isDuplicate: true,
        businessDetail: appController.selectedBusiness?.id.toString(),
        isPaid: expenseData!.isPaid!.toString(),
        amount: expenseData.taxAmount,
        date: expenseData.date.toString(),
        description: expenseData.description,
        expanseNumber: expenseData.expenceNumber,
        vendorName: expenseData.vendorName,
        expenseDate: expenseData.expenceDate.toString(),
        taxPercentage: expenseData.taxPercentage,
        // attachmentImage: expenseData.thumbnail,
        category: expenseData.categories,
      );
    } on DioException catch (e) {
      await pl.hide();
      log('DUPLICATE DELIVERY NOTE ERROR - ${e.response}');
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  Map<String, dynamic> processMap(Map<String, dynamic> inputMap) {
    Map<String, dynamic> result = {};
    inputMap.forEach((key, value) {
      if (key != '_id') {
        if (key == 'allChargesList' && value is List) {
          List<Map<String, dynamic>> processedList = [];
          for (var item in value) {
            Map<String, dynamic> newItem = Map.from(item);
            newItem.remove('_id');
            processedList.add(newItem);
          }
          result[key] = processedList;
        } else if (value is String && value.isEmpty) {
        } else if (value is double) {
          result[key] = value.toInt();
        } else {
          result[key] = value;
        }
      }
    });
    return result;
  }

  deleteInvoice(ProgressLoader pl,
      {String? invoiceId, bool isAllData = false}) async {
    try {
      log('DELETE INVOICE ID - $invoiceId');
      await pl.show();
      await InvoiceRepository.deleteInvoice(invoiceId: invoiceId!);
      await appController.getAllBusinessInvoices();
      appController.update();
      update();
      await pl.hide();
      if (isAllData) {
        Get.back();
      }
      if (selectedDashboardTab == DashboardTab.invoice) {
        getAllDashboardData(canUpdateController: true);
      }
      appController.showToast('Invoice deleted successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE  INV == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE  INV == ERROR == $e');
    }
  }

  deleteDraftInvoice(ProgressLoader pl, {String? invoiceId}) async {
    await pl.show();
    try {
      await InvoiceRepository.deleteDraftInvoice(invoiceId: invoiceId!);
      await appController.getAllBusinessInvoices();
      appController.update();
      update();
      await pl.hide();
      appController.showToast('Invoice deleted successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE DRAFT INV == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE DRAFT INV == ERROR == $e');
    }
  }

  deleteEstimate(
    ProgressLoader pl, {
    String? estimateId,
    bool isAllData = false,
  }) async {
    await pl.show();
    try {
      Response? res =
          await EstimateRepository.deeteEstimate(estimateId: estimateId!);
      await getAllBusinessEstimates();
      update();
      await pl.hide();
      if (isAllData) {
        Get.back();
      }
      if (selectedDashboardTab == DashboardTab.invoice) {
        getAllDashboardData(canUpdateController: true);
      }
      appController.showToast(
          '${res?.data['message'] ?? 'Estimate deleted successfully'}');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Estimate',
        message: '${e.response?.data['message'] ?? 'Something went wrong'}',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
    }
  }

  deleteDraftEstimate(ProgressLoader pl, {String? estimateId}) async {
    await pl.show();
    try {
      await EstimateRepository.deleteDraftEstimate(estimateId: estimateId!);
      await getAllBusinessEstimates();
      update();
      await pl.hide();
      appController.showToast('Estimate deleted successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE DRAFT EST == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE DRAFT EST == ERROR == $e');
    }
  }

  deleteDeliveryNote(
    ProgressLoader pl, {
    String? deliveryNoteId,
    bool isAllData = false,
  }) async {
    await pl.show();
    try {
      await DeliveryNoteRepository.deleteDeliveryNote(
          deliveryNoteId: deliveryNoteId!);
      await getAllBusinessDeliveryNote();
      update();
      await pl.hide();
      if (isAllData) {
        Get.back();
      }
      if (selectedDashboardTab == DashboardTab.invoice) {
        getAllDashboardData(canUpdateController: true);
      }
      appController.showToast('Delivery Note deleted successfully');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Delivery Note',
        message: '${e.response?.data['message'] ?? 'Something went wrong'}',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
    }
  }

  deleteDraftDeliveryNote(ProgressLoader pl, {String? deliveryNoteId}) async {
    await pl.show();
    try {
      await DeliveryNoteRepository.deleteDraftDeliveryNote(
          deliveryNoteId: deliveryNoteId!);
      await getAllBusinessDeliveryNote();
      update();
      await pl.hide();
      appController.showToast('Delivery Note deleted successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE DRAFT DELIVERY NOTE == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE DRAFT DELIVERY NOTE == ERROR == $e');
    }
  }

  updateInvoiceStatus(
    ProgressLoader pl, {
    required String invoiceID,
    required String status,
    required String partialPayments,
    bool isAllData = false,
    String? pdfFile,
  }) async {
    await pl.show();
    try {
      Response? res = await InvoiceRepository.updateInvoice(
        businessDetail: appController.selectedBusiness!.id,
        invoiceID: invoiceID,
        invoiceStatus: status,
        invoiceUrl: pdfFile,
        partialPayments: partialPayments,
      );
      await appController.getAllBusinessInvoices();
      if (selectedDashboardTab == DashboardTab.invoice) {
        getAllDashboardData(canUpdateController: true);
      }
      appController.update();
      update();
      await pl.hide();
      if (isAllData) {
        Get.back();
      }
      showSnackBar(
          title: 'Invoice',
          message: res?.data['message'] ?? 'Invoice Updated Successfully');
    } on DioException catch (e) {
      await pl.hide();
      // Get.back();
      showSnackBar(
        title: 'Invoice',
        message: e.response?.data['message'] ?? 'Something went wrong',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  updateEstimateStatus(
    ProgressLoader pl, {
    required String estimateID,
    required String status,
    required String clientId,
    bool isAllData = false,
  }) async {
    await pl.show();
    try {
      Response? res = await EstimateRepository.updateEstimate(
        estimateId: estimateID,
        data: {
          'business': appController.selectedBusiness!.id,
          'estimateStatus': status,
          'client': clientId,
        },
      );
      await getAllBusinessEstimates();
      update();
      await pl.hide();
      if (isAllData) {
        Get.back();
      }
      if (selectedDashboardTab == DashboardTab.invoice) {
        getAllDashboardData(canUpdateController: true);
      }
      showSnackBar(
          title: 'Estimate',
          message:
              '${res?.data['message'] ?? 'Estimate Updated Successfully'}');
    } on DioException catch (e) {
      await pl.hide();
      // Get.back();
      showSnackBar(
        title: 'Estimate',
        message: '${e.response?.data['message'] ?? 'Something went wrong'}',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  updateDeliveryNoteStatus(
    ProgressLoader pl, {
    required String deliveryNoteID,
    required String status,
    bool isAlldata = false,
  }) async {
    await pl.show();
    try {
      Response? res = await DeliveryNoteRepository.updateDeliveryNote(
        businessDetail: appController.selectedBusiness!.id,
        deliveryNoteId: deliveryNoteID,
        deliveryStatus: status,
      );
      await getAllBusinessDeliveryNote();
      update();
      await pl.hide();
      if (isAlldata) {
        Get.back();
      }
      if (selectedDashboardTab == DashboardTab.invoice) {
        getAllDashboardData(canUpdateController: true);
      }
      showSnackBar(
          title: 'Delivery Note',
          message:
              '${res?.data['message'] ?? 'Delivery Note Updated Successfully'}');
    } on DioException catch (e) {
      await pl.hide();
      // Get.back();
      showSnackBar(
        title: 'Delivery Note',
        message: e.response?.data['message'] ?? 'Something went wrong',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  // double rating = 0.0;
  showExitPopUp({required BuildContext context}) {
    // rating = 0.0;
    Get.bottomSheet(
      CommonBottomSheet(
        canCancel: false,
        child: ExitAppSheet(),
      ),
    );

    /*Get.dialog(
      AlertDialog(
        // icon: iconName,
        // contentPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
        iconPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        buttonPadding: EdgeInsets.zero,
        actionsPadding: EdgeInsets.zero,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ADService.nativeAd == null || ADService.isNativeAdShowing == false
                ? const SizedBox.shrink()
                : SizedBox(
                    height: 240.h,
                    width: Get.width * .93,
                    child: Stack(
                      children: [
                        AdWidget(ad: ADService.nativeAd!),
                      ],
                    ),
                  ),
            Gap(20.h),
            Assets.icons.exitApp.svg(),
            Gap(20.h),
            Text(
              'Exit App?',
              style: TextStyles.bold(22.sp),
            ),
            Gap(15.h),
            Text(
              'Do you really want to exit \nthe app?',
              style: TextStyles.medium(20.sp),
              textAlign: TextAlign.center,
            ).paddingSymmetric(horizontal: 30.w),
            Gap(25.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: CommonButton(
                      onPressed: () {
                        exit(0);
                      },
                      widget: Text(
                        'Yes',
                        style: TextStyles.regular(20.sp,
                            fontColor: AppColors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Gap(10.w),
                  Expanded(
                    child: CommonButton(
                      onPressed: () {
                        Get.back();
                      },
                      color: AppColors.grey929da9,
                      widget: Text(
                        'No',
                        style: TextStyles.regular(20.sp,
                            fontColor: AppColors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Gap(10.h)
          ],
        ),
      ),
    );*/
  }

  showDemoExitPopUp({required BuildContext context}) {
    // rating = 0.0;
    Get.bottomSheet(
      const CommonBottomSheet(
        canCancel: false,
        child: ExitDemoSheet(),
      ),
    );
  }

  /*final InAppReview inAppReview = InAppReview.instance;
  onExitApp() async {
    Get.back();
    if (StorageService.getRateStatus() == false) {
      if (rating < 3.0) {
        Get.to(() => const FeedbackScreen());
      } else {
        StorageService.saveRateStatus(true);
        // bool isAvailable = await inAppReview.isAvailable();
        // if (isAvailable) {
        //   await inAppReview.requestReview();
        // } else {
        inAppReview.openStoreListing(
          appStoreId: Platform.isIOS ? iosId : androidId,
        );
        // }
      }
    } else {
      exit(0);
    }
  }*/

  /*onDemoExitApp() async {
    Get.back();
    if (StorageService.getRateStatus() == false) {
      if (rating < 3.0) {
        Get.to(() => const FeedbackScreen());
      } else {
        StorageService.saveRateStatus(true);
        // bool isAvailable = await inAppReview.isAvailable();
        // if (isAvailable) {
        //   await inAppReview.requestReview();
        // } else {
        inAppReview.openStoreListing(
          appStoreId: Platform.isIOS ? iosId : androidId,
        );
        // }
      }
    } else {
      StorageService.storage.erase();
      appController.getUserRole();
      Get.offAllNamed(Routes.LOG_IN_OPTION_PAGE);
    }
  }*/

  void onSavePressed(ProgressLoader pl) async {
    if (businessNameController.text.isEmpty) {
      showSnackBar(
          title: 'Business',
          message: 'Please Enter Business Name',
          bgColor: AppColors.red);
    } else {
      await pl.show();
      Map<String, dynamic> addressData = {
        'street': streetAddressController.text,
        'city': cityController.text,
        'postalCode': postalCodeController.text,
        'state': stateController.text,
        'country': countryController.text,
        'geo': {
          'lat': position == null
              ? appController.selectedBusiness!.address!.geo!.lat.toString()
              : position!.latitude.toString(),
          'long': position == null
              ? appController.selectedBusiness!.address!.geo!.long.toString()
              : position!.longitude.toString()
        }
      };
      log('Data :-${jsonEncode(addressData)}');
      try {
        if (StorageService.getBusinessId() == '') return;
        final res = await BusinessDetailsRepository.updateBusinessDetails(
          businessId: StorageService.getBusinessId(),
          address: jsonEncode(addressData.toString()),
          businessName: businessNameController.text,
          mobileNumber: phoneNumberController.text,
          email: emailController.text,
          website: websiteController.text,
          countryCode: selectedCountry,
          logo: businessLogoPath,
        );
        await appController.getAllBusinessInfo();
        await pl.hide();
        update();
        appController.update();
        Get.back();
        showSnackBar(
            title: 'Business',
            message: res?.data['message'] ??
                'Business details update successfully!');
      } on DioException catch (e) {
        showSnackBar(
            title: 'Business',
            message: e.response?.data['message'] ?? 'Something went wrong',
            bgColor: AppColors.red);
        await pl.hide();
      } catch (e) {
        log('$e');
        await pl.hide();
      }
    }
  }

  removeBusinessImage(ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await BusinessDetailsRepository.removeBusinessImage(
        businessID: appController.selectedBusiness?.id ?? '',
      );
      await appController.getAllBusinessInfo();
      await pl.hide();
      businessLogoPath = null;
      update();
      appController.update();
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
          title: 'Business',
          message: e.response?.data['message'],
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  void editBusinessInfo() {
    selectedCountry = appController.selectedBusiness?.countryCode ?? 'IN';
    businessNameController.text = appController.selectedBusiness?.name ?? '';
    phoneNumberController.text =
        appController.selectedBusiness?.mobileNumber?.toString() ?? '';
    emailController.text = appController.selectedBusiness?.email ?? '';
    websiteController.text = appController.selectedBusiness?.website ?? '';
    streetAddressController.text =
        appController.selectedBusiness?.address?.street ?? '';
    cityController.text = appController.selectedBusiness?.address?.city ?? '';
    stateController.text = appController.selectedBusiness?.address?.state ?? '';
    postalCodeController.text =
        appController.selectedBusiness?.address?.postalCode ?? '';
    countryController.text =
        appController.selectedBusiness?.address?.country ?? '';
    businessLogoPath = appController.selectedBusiness?.logo;
    Get.to(() => const EditBusinessInfoPageView(),
        transition: Transition.downToUp);
  }

  void importbusinesslogo() async {
    businessLogoPath = await FileService.pickFileBottomsheet();
    update();
  }

  void fetchLocation() async {
    Get.dialog(const Center(
        child: SizedBox(
            height: 40, width: 40, child: CircularProgressIndicator())));
    position = await LocationService.getCurrentPosition();
    await LocationService.decodeLocation();
    Get.back();
    countryController.text = LocationService.placemark?.country ?? '';
    stateController.text = LocationService.placemark?.administrativeArea ?? '';
    cityController.text = LocationService.placemark?.locality ?? '';
    postalCodeController.text = LocationService.placemark?.postalCode ?? '';
    streetAddressController.text = [
      LocationService.placemark?.name ?? '',
      LocationService.placemark?.street ?? '',
      LocationService.placemark?.thoroughfare ?? ''
    ].join(', ');
    log('Latitude: ${position?.latitude}, longitude: ${position?.longitude}');
  }
}
