import 'package:share_plus/share_plus.dart';

import '../../../../exports.dart';
import '../../../data/models/all_purchase_record_model.dart';
import '../../../data/models/payment_out_model.dart';
import '../../../data/models/supplier_model.dart';
import '../../../data/repositories/payment_out_repository.dart';
import '../../../data/repositories/purchase_record_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../utils/firebase_events.dart';
import '../../create_invoice_page/views/create_invoice_page_view.dart';
import '../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../supplier_page/controllers/supplier_page_controller.dart';
import '../views/payment_out_view.dart';

class PaymentOutController extends GetxController {
  final paymentOutNumController = TextEditingController();
  final amountController = TextEditingController();
  final noteController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController streetAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController supplierNameController = TextEditingController();
  TextEditingController businessNameController = TextEditingController();
  TextEditingController transactionIdController = TextEditingController();
  TextEditingController purchaseNameController = TextEditingController();

  final _isSupplierSelected = false.obs;

  bool get isSupplierSelected => _isSupplierSelected.value;

  set isSupplierSelected(bool value) => _isSupplierSelected.value = value;

  final _isPurchaseSelected = false.obs;

  bool get isPurchaseSelected => _isPurchaseSelected.value;

  set isPurchaseSelected(bool value) => _isPurchaseSelected.value = value;

  final _filteredSupplier = <SupplierData>[].obs;

  List<SupplierData> get filteredSupplier => _filteredSupplier.value;

  set filteredSupplier(List<SupplierData> value) =>
      _filteredSupplier.value = value;

  final _payOutNumber = ''.obs;

  String get payOutNumber => _payOutNumber.value;

  set payOutNumber(String value) => _payOutNumber.value = value;

  final _isPaymentInfo = false.obs;

  bool get isPaymentInfo => _isPaymentInfo.value;

  set isPaymentInfo(bool value) => _isPaymentInfo.value = value;

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  TextEditingController searchController = TextEditingController();

  final _selectedPaymentInfo = 'Cash'.obs;

  String get selectedPaymentInfo => _selectedPaymentInfo.value;

  set selectedPaymentInfo(String value) => _selectedPaymentInfo.value = value;

  ScrollController scrollController = ScrollController();

  final _filteredPurchase = <PurchaseData>[].obs;

  List<PurchaseData> get filteredPurchase => _filteredPurchase.value;

  set filteredPurchase(List<PurchaseData> value) =>
      _filteredPurchase.value = value;

  AllPurchaseRecord? purchaseRecord;

  getAllPurchaseRecord() async {
    try {
      AllPurchaseRecord res =
          await PurchaseRecordRepository.getAllPurchaseRecord(
              id: StorageService.getBusinessId());
      purchaseRecord = res;
      update();
    } on DioException catch (e) {
      log('GET ALL PURCHASE RECORD :: DIO EXCEPTION => $e');
    } catch (e) {
      log('GET ALL PURCHASE RECORD :: ERROR => $e');
    }
  }

  void filterPurchases() {
    final query = purchaseNameController.text.toLowerCase();
    filteredPurchase = purchaseRecord?.data?.purchaseData?.where((purchase) {
          final nameLower = purchase.purchaseName?.toLowerCase() ?? '';
          return nameLower.contains(query);
        }).toList() ??
        [];
    update();
  }

  @override
  void onInit() async {
    FirebaseEvents.setFirebaseEvent('payment_out_screen', {});
    log('PURCHASE ID == $purchaseId');

    await getAllPurchaseRecord();
    filteredPurchase = purchaseRecord?.data?.purchaseData ?? [];
    purchaseNameController.addListener(filterPurchases);

    filteredSupplier = appController.businessSupplier;
    supplierNameController.addListener(filterClients);
    super.onInit();
  }

  void filterClients() {
    String query = supplierNameController.text.toLowerCase();
    filteredSupplier = appController.businessSupplier.where((supplier) {
      String nameLower = supplier.name?.toLowerCase() ?? '';
      String numberLower = supplier.mobileNumber?.toLowerCase() ?? '';
      return nameLower.contains(query) || numberLower.contains(query);
    }).toList();
  }

  openPaymentMethod() async {
    appController.closeKeyboard();
    await Get.bottomSheet(
      const PaymentMethodBottomsheetView(
        page: 'PaymentOut',
      ),
      isScrollControlled: true,
    );
  }

  StreamController<PaymentOutModel> streamController =
      StreamController<PaymentOutModel>();

  Stream<PaymentOutModel> get paymentOutDataStream => streamController.stream;

  List<PaymentOutData> allPaymentOut = [];

  Future getAllPaymentOut() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      PaymentOutModel? res = await PaymentOutRepository.getAllPaymentOut(
        id: StorageService.getBusinessId(),
      );
      allPaymentOut = res?.data?.data ?? [];
      paymentOutList = allPaymentOut;
      streamController.sink.add(res!);
      update();
    } catch (e) {
      log(e.toString());
    }
  }

  List<PaymentOutData> paymentOutList = [];

  searchPaymentOut(String searchText) {
    try {
      if (searchText.isEmpty) {
        paymentOutList = allPaymentOut;
      } else {
        paymentOutList = allPaymentOut
            .where((element) => element.supplier!.name!
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  final _isSelectedPaymentMethodCash = false.obs;

  bool get isSelectedPaymentMethodCash => _isSelectedPaymentMethodCash.value;

  set isSelectedPaymentMethodCash(bool value) =>
      _isSelectedPaymentMethodCash.value = value;

  final _selectedSupplierId = Rx<String?>(null);

  get selectedSupplierId => _selectedSupplierId.value;

  set selectedSupplierId(value) => _selectedSupplierId.value = value;

  onPressedBackCreatePaymentOut() {
    payOutNumber = '';
    paymentOutNumController.clear();
    supplierNameController.clear();
    amountController.clear();
    noteController.clear();
    payOutNumber = '';
    isSupplierSelected = false;
    isPaymentInfo = false;
    selectedPaymentInfo = 'Cash';
    selectedSupplierId = null;
    update();
    Get.back();
  }

  /// OFFLINE PDF GENERATE
  // savePaymentOutData(ProgressLoader pl) async {
  //   if (supplierNameController.text.isEmpty) {
  //     showSnackBar(
  //         title: 'Payment Out',
  //         message: 'Please select a supplier.',
  //         bgColor: AppColors.red);
  //   } else if (amountController.text.isEmpty) {
  //     showSnackBar(
  //         title: 'Payment Out',
  //         message: 'Please enter the amount.',
  //         bgColor: AppColors.red);
  //   } else if (selectedPaymentInfo == '') {
  //     Get.snackbar('Payment Out', 'Please select a payment method.');
  //   } else {
  //     await pl.show();
  //
  //     SupplierData? supplierData;
  //
  //     for (SupplierData supplier in appController.businessSupplier) {
  //       if (supplier.id == selectedSupplierId) {
  //         supplierData = supplier;
  //       }
  //     }
  //
  //     appController.generate(
  //       arguments: TemplateArgument(isPreview: false, isInvoice: false),
  //       pdfModel: PdfModel(
  //         billType: 'Payment Out',
  //         billfrom: appController.selectedBusiness ?? BusinessInfo(),
  //         supplier: supplierData,
  //         items: [],
  //         date: DateTime.now(),
  //         dueDate: DateTime.now().add(7.days),
  //         number: payOutNumber.isNotEmpty ? payOutNumber : 'Mint Invoice',
  //         taxType: 'On Total',
  //         discountType: 'On Total',
  //         discountSubType: 'Flat',
  //         subTotalAmount: double.parse(amountController.text),
  //         totalAmount: double.parse(amountController.text),
  //         discountAmount: 0,
  //         totalTax: 0,
  //         amountDue: double.parse(amountController.text),
  //         taxRate: 0,
  //         isOpen: true,
  //       ),
  //     );
  //   }
  // }

  String? purchaseId = Get.arguments ?? '';

  savePaymentOutData(ProgressLoader pl) async {
    if (selectedPaymentInfo == '') {
      appController.showToast('Please select a payment method');
    } else {
      await pl.show();
      try {
        final res = await PaymentOutRepository.createPaymentOut(
          business: appController.selectedBusiness?.id!,
          paymentOutNumber: (payOutNumber != '') ? payOutNumber : null,
          supplier: selectedSupplierId,
          total: amountController.text.isEmpty ? null : amountController.text,
          paymentMethod: selectedPaymentInfo,
          isCashSelected: isSelectedPaymentMethodCash,
          transactionId: transactionIdController.text.isEmpty
              ? null
              : transactionIdController.text,
          note: noteController.text.isEmpty ? null : noteController.text,
          purchaseId: purchaseId,
          isPaid: true,
        );
        await getAllPaymentOut();
        if (Get.isRegistered<CreatePurchaseRecordPageController>()) {
          CreatePurchaseRecordPageController purchaseRecordController =
              Get.find();
          await purchaseRecordController.getAllPurchaseRecord();
        }
        if (Get.isRegistered<SupplierPageController>()) {
          SupplierPageController supplierController = Get.find();
          await supplierController.getAllSupplier();
        }
        await pl.hide();
        onPressedBackCreatePaymentOut();
        showSnackBar(
            title: 'Payment Out', message: 'Payment Out Create Successfully');
      } on DioException catch (e) {
        await pl.hide();
        log('CREATE PAYMENT OUT == DIO EXCEPTION == ${e.response}');
        if (e.response?.statusCode == 403) {
          showGuestAlertDailoge();
        } else {
          showSnackBar(
            title: 'Payment Out',
            message: e.response?.data['message'] ?? 'Something Went Wrong',
            bgColor: AppColors.red,
          );
        }
      } catch (e) {
        await pl.hide();
        log('CREATE PAYMENT OUT == ERROR == $e');
      }
    }
  }

  updatePaymentOutData(ProgressLoader pl, String paymentOutID) async {
    if (supplierNameController.text.isEmpty) {
      showSnackBar(
          title: 'Payment Out',
          message: 'Please select a supplier.',
          bgColor: AppColors.red);
    } else if (amountController.text.isEmpty) {
      showSnackBar(
          title: 'Payment Out',
          message: 'Please enter the amount.',
          bgColor: AppColors.red);
    } else if (selectedPaymentInfo == '') {
      appController.showToast('Please select a payment method');
      // showSnackBar(
      //     title: 'Payment Out',
      //     message: 'Please select a payment method.',
      //     bgColor: AppColors.red);
    } else {
      await pl.show();

      try {
        await PaymentOutRepository.updatePaymentOut(
          paymentOutID: paymentOutID,
          business: appController.selectedBusiness?.id!,
          supplier: selectedSupplierId,
          total: amountController.text.isEmpty ? null : amountController.text,
          paymentOutNumber: (payOutNumber != '') ? payOutNumber : null,
          paymentMethod: selectedPaymentInfo,
          isCashSelected: isSelectedPaymentMethodCash,
          transactionId: transactionIdController.text.isEmpty
              ? null
              : transactionIdController.text,
          note: noteController.text.isEmpty ? null : noteController.text,
        );
        await getAllPaymentOut();
        await pl.hide();
        onPressedBackCreatePaymentOut();
        showSnackBar(
            title: 'Payment Out', message: 'Payment Out Updated Successfully');
      } on DioException catch (e) {
        await pl.hide();
        log('UPDATE PAYMENT OUT :: DIO EXCEPTION - ${e.response}');
        showSnackBar(
          title: 'Payment Out',
          message: e.response?.data['message'],
          bgColor: AppColors.red,
        );
      } catch (e) {
        await pl.hide();
        log('$e');
      }
    }
  }

  void setPaymentOutData(
      PaymentOutData? paymentOutData, ProgressLoader pl) async {
    if (paymentOutData != null) {
      await pl.show();
      // payOutNumber = paymentOutData.paymentOutNumber ?? 'PON_MINT_1';
      paymentOutNumController.text = paymentOutData.paymentOutNumber ?? '';
      selectedSupplierId = paymentOutData.supplier?.id ?? '';
      supplierNameController.text = paymentOutData.supplier?.name ?? '';
      isSupplierSelected = true;
      amountController.text =
          double.parse(paymentOutData.amount ?? '0').toStringAsFixed(2);
      selectedPaymentInfo = paymentOutData.paymentMethods ?? 'Cash';
      isSelectedPaymentMethodCash =
          paymentOutData.isSelectedCashPaymentMethod ?? false;
      noteController.text = paymentOutData.note ?? '';
      await pl.hide();
    }
  }

  onLongPressPaymentOut({PaymentOutData? data}) {
    Get.bottomSheet(
      PaymentOutActionSheet(data: data!),
      isScrollControlled: true,
    );
  }

  deletePaymentOut(ProgressLoader pl, {required String id}) async {
    /// THIS GET.BACK IS FOR CLOSE BOTTOMSHEET
    Get.back();
    await pl.show();
    try {
      await PaymentOutRepository.deletePaymentOut(paymentOutId: id);
      await getAllPaymentOut();
      await pl.hide();
      appController.showToast('Payment out deleted successfully');
      // showSnackBar(
      //     title: 'Payment Out', message: 'Payment out deleted successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE PAYMENT OUT :: DIO EXCEPTION - ${e.response}');
      showSnackBar(
        title: 'Payment Out',
        message: e.response?.data['message'],
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Supplier' && selectedSupplierId == null) {
      return 'Select valid supplier';
    } else if (type == 'Purchase Name' && purchaseId!.isEmpty) {
      return 'Select valid Purchase Name';
    }
    return null;
  }

  void onPressesSendPaymentDetails({
    required String payOutNumber,
    required String amount,
    required DateTime date,
  }) async {
    try {
      String text = '''
Hi Sir/Ma'am
                    
Payment-out(number: $payOutNumber) of Rs. $amount has been made to you and recorded on ${DateFormat('yMMMMd').format(date)}
                    
Thank you,
                    
${appController.selectedBusiness?.name ?? ''}
                    
Sent via My Mint Invoice''';
      await Share.share(text);
    } catch (e) {
      log('SEND PAYMENT DETAILS ERROR == $e');
    }
  }
}
