import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/expense_model.dart';
import '../../../data/repositories/expense_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../views/edit_expense_number_sheet.dart';

class ExpensePageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final expenseDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));
  final dateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));
  final vendorNameController = TextEditingController();
  final taxController = TextEditingController();
  final currencyController =
      TextEditingController(text: appController.currencySymbolOnly);
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();
  final photoEditingController = TextEditingController();
  final expenseNumberControler = TextEditingController();
  final searchControler = TextEditingController();

  List<String> statusList = ['All', 'Paid', 'Unpaid'];

  List<String> categoryList = [
    'Administration',
    'Licences',
    'Office Supplies',
    'Postage',
    'Print',
    'Rent',
    'Travel expenses',
    'Software',
    'Hardware',
    'Car',
    'Fuel',
    'Maintenance',
    'Repairs',
    'Insurance',
    'Leasing',
    'Services',
    'Bank, fees',
    'Insurance',
    'Meal expenses',
    'Webhosting',
    'Accounting',
    'Legal services',
    'Education',
    'Books',
    'print',
    'Courses',
    'Conferences',
    'Communication',
    'Phone',
    'Cell',
    'Internet',
    'COGS',
    'Product, materials',
    'Advertising',
    'Commission',
    'Companies',
    'Other',
  ];

  bool _isDropDown = false;

  bool get isDropDown => _isDropDown;

  String _selectedValue = '';

  String get selectedValue => _selectedValue;

  /// NEEL
  final _expenseDate = DateTime.now().obs;

  DateTime? get expenseDate => _expenseDate.value;

  set expenseDate(DateTime? value) => _expenseDate.value = value!;

  /// ORIGINAL
  // final _expenseDate = Rx<DateTime?>(null);
  // DateTime? get expenseDate => _expenseDate.value;
  // set expenseDate(DateTime? value) => _expenseDate.value = value;

  final _date = DateTime.now().obs;

  DateTime? get date => _date.value;

  set date(DateTime? value) => _date.value = value!;

  final _expenseNumberPrefix = ''.obs;

  String get expenseNumberPrefix => _expenseNumberPrefix.value;

  set expenseNumberPrefix(String value) => _expenseNumberPrefix.value = value;

  final _expenseNumber = ''.obs;

  String get expenseNumber => _expenseNumber.value;

  set expenseNumber(String value) => _expenseNumber.value = value;

  final _selectedTabBarTab = 0.obs;

  int get selectedTabBarTab => _selectedTabBarTab.value;

  set selectedTabBarTab(int value) => _selectedTabBarTab.value = value;

  String _selectedTab = '';

  String get selectedTab => _selectedTab;

  final RxBool _isGridView = false.obs;

  bool get isGridView => _isGridView.value;

  set isGridView(bool value) => _isGridView.value = value;

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  bool _isPaid = false;

  bool get isPaid => _isPaid;

  ScrollController scrollController = ScrollController();

  onTabSelect(String value) {
    _selectedTab = value;
    update();
  }

  toggleDropDown() {
    _isDropDown = !_isDropDown;
    update();
  }

  void menuTypeChanged() {
    _isGridView.value = !_isGridView.value;
  }

  toggleSwitch() {
    _isPaid = !_isPaid;
    update();
  }

  editExpenseNumber() {
    Get.bottomSheet(const EditExpenseNumberSheet(), isScrollControlled: true);
  }

  Future<DateTime?> pickDate({DateTime? initialDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(3650.days),
    );
  }

  onDropSelect(String value) {
    _selectedValue = value;

    update();
  }

  pickExpenseDate() async {
    DateTime? pickedDate = expenseDate ?? DateTime.now();
    pickedDate = await pickDate(initialDate: expenseDate ?? DateTime.now());
    if (pickedDate != null) {
      expenseDate = pickedDate;
      expenseDateController.text = DateFormat('yMMMMd').format(expenseDate!);
    }
    /* else {
      expenseDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }*/
    update();
  }

  pickdate() async {
    date = await pickDate();
    if (date != null) {
      dateController.text = DateFormat('yMMMMd').format(date!);
    } else {
      dateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }
  }

  onSavePressed() {
    expenseNumber = expenseNumberControler.text;
    update();
    Get.back();
  }

  onPressedCreateExpanse(ProgressLoader pl) async {
    /*if (expenseNumber == '') {
      showSnackBar(
          title: 'Expense',
          message: 'Please Enter Expense Name',
          bgColor: AppColors.red);
    }
    */ /*else if (expenseDate == null) {
      Get.snackbar('Expense!', 'Please Select Expense date');
    }*/ /*
    else if (vendorNameController.text.isEmpty) {
      showSnackBar(
          title: 'Expense',
          message: 'Please Enter Vendor Name',
          bgColor: AppColors.red);
    } else if (selectedValue == '') {
      showSnackBar(
          title: 'Expense',
          message: 'Please Select Categories',
          bgColor: AppColors.red);
    }
    */ /*else if (date == null) {
      Get.snackbar('Expense!', 'Please Select Date');
    } else if (taxController.text.isEmpty) {
      Get.snackbar('Expense!', 'Please Enter Tax');
    }*/ /*
    else if (amountController.text.isEmpty) {
      showSnackBar(
          title: 'Expense',
          message: 'Please Enter Amount',
          bgColor: AppColors.red);
    }
    */ /* else if (descriptionController.text.isEmpty) {
      Get.snackbar('Expense!', 'Please Enter Description');
    } else if (photoEditingController.text.isEmpty) {
      Get.snackbar('Expense!', 'Please Select Photo');
    }
    else { */
    await pl.show();
    try {
      if (StorageService.getBusinessId() == '') return;
      Response? res = await ExpenseRepository.createExpanse(
        businessDetail: appController.selectedBusiness?.id.toString(),
        amount: amountController.text.toString(),
        expenseDate: expenseDate.toString(),
        expanseNumber: expenseNumber,
        category: selectedValue,
        isPaid: isPaid.toString(),
        description: descriptionController.text.isNotEmpty
            ? descriptionController.text
            : null,
        vendorName: vendorNameController.text,
        date: expenseDate.toString(),
        taxPercentage: taxController.text.isNotEmpty
            ? double.parse(taxController.text).toString()
            : null,
        attachmentImage: photoEditingController.text.isNotEmpty
            ? photoEditingController.text
            : null,
        currencySymbol: currencyController.text,
      );
      await getAllExpense();
      await pl.hide();
      appController.update();
      update();
      onPressedExpenseBack();
      // Get.back();
      showSnackBar(
        title: 'Expense',
        message: res?.data['message'] ?? 'Expense create successfully!',
      );
    } on DioException catch (e) {
      await pl.hide();
      if (e.response?.statusCode == 403) {
        showGuestAlertDailoge();
      } else {
        showSnackBar(
            title: 'Expense',
            message: e.response?.data['message'] ?? 'Something went wrong.',
            bgColor: AppColors.red);
      }
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  // }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('expenss_screen', {});
    // getAllExpense();
    _selectedTab = statusList.first;
    // expenseDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    // dateController.text = DateFormat('yMMMMd').format(DateTime.now());
    _selectedValue = categoryList.first;
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  StreamController<ExpenseModel> streamController =
      StreamController<ExpenseModel>();

  Stream<ExpenseModel> get expenssDataStream => streamController.stream;

  Future getAllExpense() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await ExpenseRepository.getAllExpenses(
        id: StorageService.getBusinessId(),
      );
      expenseList = res!.data!;
      streamController.sink.add(res);
    } catch (e) {
      log(e.toString());
    }
  }

  List<ExpenseData> expenseList = [];

  searchExpenseList(String searchText, ExpenseModel expenceDate) {
    try {
      if (searchText.isEmpty) {
        expenseList = expenceDate.data!;
      } else {
        expenseList = expenceDate.data!
            .where((element) => element.vendorName!
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  void setExpense(ExpenseData? expenseData) {
    vendorNameController.text = expenseData?.vendorName ?? '';
    taxController.text = expenseData?.taxPercentage ?? '';
    amountController.text = expenseData?.taxAmount ?? '';
    descriptionController.text = expenseData?.description ?? '';
    photoEditingController.text = expenseData?.thumbnail ?? '';
    expenseNumberControler.text = expenseData?.expenceNumber ?? '';
    expenseNumber = expenseData?.expenceNumber ?? '';
    expenseDate = expenseData?.expenceDate ?? DateTime.now();
    date = expenseData?.date ?? DateTime.now();
    expenseDateController.text =
        DateFormat('yMMMMd').format(expenseData?.expenceDate ?? DateTime.now());
    dateController.text =
        DateFormat('yMMMMd').format(expenseData?.date ?? DateTime.now());
    _selectedValue = expenseData?.categories ?? categoryList.first;
    _isPaid = expenseData?.isPaid ?? false;
  }

  onPressedExpenseBack() {
    vendorNameController.clear();
    taxController.clear();
    amountController.clear();
    descriptionController.clear();
    photoEditingController.clear();
    expenseNumberControler.clear();
    expenseNumber = '';
    expenseDate = DateTime.now();
    date = DateTime.now();
    _selectedValue = categoryList.first;
    _isPaid = false;
    Get.back();
    update();
  }

  onPressedUpdateExpense(ProgressLoader pl, String expenssId) async {
    if (expenseNumber == '') {
      showSnackBar(
          title: 'Expense',
          message: 'Please Enter Expense Name',
          bgColor: AppColors.red);
    }
    /*else if (expenseDate == null) {
      Get.snackbar('Expense!', 'Please Select Expense date');
    }*/
    else if (vendorNameController.text.isEmpty) {
      showSnackBar(
          title: 'Expense',
          message: 'Please Enter Vendor Name',
          bgColor: AppColors.red);
    } else if (selectedValue == '') {
      showSnackBar(
          title: 'Expense',
          message: 'Please Select Categories',
          bgColor: AppColors.red);
    }
    /*else if (date == null) {
      Get.snackbar('Expense!', 'Please Select Date');
    } else if (taxController.text.isEmpty) {
      Get.snackbar('Expense!', 'Please Enter Tax');
    }*/
    else if (amountController.text.isEmpty) {
      showSnackBar(
          title: 'Expense',
          message: 'Please Enter Amount',
          bgColor: AppColors.red);
    }
    /* else if (descriptionController.text.isEmpty) {
      Get.snackbar('Expense!', 'Please Enter Description');
    } else if (photoEditingController.text.isEmpty) {
      Get.snackbar('Expense!', 'Please Select Photo');
    }*/
    else {
      await pl.show();
      try {
        if (StorageService.getBusinessId() == '') return;
        final res = await ExpenseRepository.updateExpanse(
          expenssID: expenssId,
          businessDetail: appController.selectedBusiness?.id.toString(),
          amount: amountController.text.toString(),
          expenseDate: expenseDate.toString(),
          expanseNumber: expenseNumber,
          category: selectedValue,
          isPaid: isPaid.toString(),
          description: descriptionController
              .text /*.isNotEmpty
            ? descriptionController.text
            : null*/
          ,
          vendorName: vendorNameController.text,
          date: expenseDate.toString(),
          taxPercentage:
              /*taxController.text.isNotEmpty ?*/ taxController.text /*: null*/,
          attachmentImage: /*photoEditingController.text.isNotEmpty*/
              /*?*/ photoEditingController.text /*: null*/,
        );
        await getAllExpense();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find();
          if (homeController.selectedDashboardTab == DashboardTab.invoice) {
            await homeController.getAllDashboardData(canUpdateController: true);
          }
        }
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homePageController = Get.find();
          if (homePageController.selectedDashboardTab == DashboardTab.invoice) {
            Get.delete<ExpensePageController>();
          }
        }
        await pl.hide();
        appController.update();
        update();
        onPressedExpenseBack();

        showSnackBar(
          title: 'Expense!',
          message: res?.data['message'] ?? 'Expence updated successfully',
        );
      } on DioException catch (e) {
        await pl.hide();
        showSnackBar(
          title: 'Expense!',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  void onPressedBackExpenseView() async {
    Get.back();
  }

  deleteExpense(ProgressLoader pl,
      {required String expenseId, bool isAllData = false}) async {
    await pl.show();
    try {
      Response? res =
          await ExpenseRepository.deleteExpense(expenseId: expenseId);
      await getAllExpense();
      await pl.hide();
      update();
      if (isAllData) {
        Get.back();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homePageController = Get.find();
          await homePageController.getAllDashboardData(
              canUpdateController: true);
        }
      }
      if (Get.isRegistered<HomePageController>()) {
        HomePageController homePageController = Get.find();
        if (homePageController.selectedDashboardTab == DashboardTab.invoice) {
          Get.delete<ExpensePageController>();
        }
      }
      appController.showToast(
          '${res?.data['message'] ?? 'Expense Deleted Successfully'}');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Expense',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
    }
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    }
    return null;
  }
}
