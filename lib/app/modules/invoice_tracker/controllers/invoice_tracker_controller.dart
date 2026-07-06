import '../../../../exports.dart';
import '../../../data/models/invoice_tracker_model.dart';
import '../views/edit_invoice_tracker_bottomsheet_view.dart';
import 'invoice_tracker_enums.dart';

class InvoiceTrackerController extends GetxController {
  final nameController = TextEditingController();
  final categoriesController = TextEditingController(text: 'Select Categories');
  final dateController = TextEditingController();
  final taxController = TextEditingController();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();
  final photoController = TextEditingController();
  final expenseNumController = TextEditingController();
  final expenseDateController = TextEditingController();
  final invoiceNumController = TextEditingController();

  final _selectedType = InvoiceStatus.invoice.obs;
  InvoiceStatus get selectedType => _selectedType.value;
  set selectedType(InvoiceStatus value) => _selectedType.value = value;

  void onTypeChanged(InvoiceStatus value) {
    selectedType = value;
  }

  final _tileTypeMenuSelected = false.obs;
  bool get tileTypeMenuSelected => _tileTypeMenuSelected.value;
  set tileTypeMenuSelected(bool value) => _tileTypeMenuSelected.value = value;

  void menuTypeChanged() {
    tileTypeMenuSelected = !tileTypeMenuSelected;
    update();
  }

  // final _invoiceNumberPrefix = ''.obs;
  // String get invoiceNumberPrefix => _invoiceNumberPrefix.value;
  // set invoiceNumberPrefix(String value) => _invoiceNumberPrefix.value = value;

  final _invoiceNumber = ''.obs;
  String get invoiceNumber => _invoiceNumber.value;
  set invoiceNumber(String value) => _invoiceNumber.value = value;

  // final _date = Rx<DateTime?>(null);
  // DateTime? get date => _date.value;
  // set date(DateTime? value) => _date.value = value;

  final _date = ''.obs;
  String get date => _date.value;
  set date(String value) => _date.value = value;

  final _dueDate = Rx<DateTime?>(null);
  DateTime? get dueDate => _dueDate.value;
  set dueDate(DateTime? value) => _dueDate.value = value;

  final _expenseDate = Rx<DateTime?>(null);
  DateTime? get expenseDate => _expenseDate.value;
  set expenseDate(DateTime? value) => _expenseDate.value = value;

  final _currency = ''.obs;
  String get currency => _currency.value;
  set currency(String value) => _currency.value = value;

  void editInvoiceNumber() {
    Get.bottomSheet(
      const EditInvoiceTrackerBottomSheet(),
      isScrollControlled: true,
    );
  }

  Future<DateTime?> pickDate({DateTime? initialDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(3650.days),
    );
  }

  Future<void> pickInvoiceDate() async {
    dueDate = await pickDate(initialDate: DateTime.now());
    if (dueDate != null) {
      dateController.text = DateFormat('yMMMMd').format(dueDate!);
    } else {
      dateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }
    update();
  }

  Future<void> pickExpenseDate() async {
    expenseDate = await pickDate(initialDate: DateTime.now());
    if (expenseDate != null) {
      expenseDateController.text = DateFormat('yMMMMd').format(expenseDate!);
      date = expenseDateController.text;
    } else {
      expenseDateController.text = DateFormat('yMMMMd').format(DateTime.now());
      date = expenseDateController.text;
    }
    update();
  }

  onChnagedTaxAmountPr(String value) {
    if (value.isNotEmpty) {
      if (double.parse(value) >= 100) {
        taxController.text = '100';
      }
    }
  }

  final _categoriesList = <String>[
    'Categories 1',
    'Categories 2',
    'Categories 3',
    'Categories 4',
    'Categories 5',
  ].obs;
  List<String> get categoriesList => _categoriesList.value;
  set categoriesList(List<String> value) => _categoriesList.value = value;

  final _isPaid = false.obs;
  bool get isPaid => _isPaid.value;
  set isPaid(bool value) => _isPaid.value = value;

  final _invoiceTrackerData = <InvoiceTrackerModel>[].obs;
  List<InvoiceTrackerModel> get invoiceTrackerData => _invoiceTrackerData.value;
  set invoiceTrackerData(List<InvoiceTrackerModel> value) =>
      _invoiceTrackerData.value = value;

  saveInvoiceTracker() {
    InvoiceTrackerModel model = InvoiceTrackerModel(
      name: nameController.text,
      categories: categoriesController.text,
      date: dateController.text,
      isPaid: isPaid,
      tax: taxController.text,
      amount: amountController.text,
      description: descriptionController.text,
      image: photoController.text,
    );
    invoiceTrackerData.add(model);
    update();
    Get.back();
    clearValues();
  }

  clearValues() {
    nameController.clear();
    categoriesController.text = 'Select Categories';
    dateController.clear();
    isPaid = false;
    taxController.clear();
    amountController.clear();
    descriptionController.clear();
    photoController.clear();
    expenseNumController.clear();
    expenseDateController.clear();
    invoiceNumController.clear();
    invoiceNumber = '';
    date = '';
  }
}
