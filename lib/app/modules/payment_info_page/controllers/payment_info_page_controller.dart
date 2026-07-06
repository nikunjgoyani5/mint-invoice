import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/payment_method_details_response_model.dart';
import '../../../theme/common_widget/common_action_bottomsheet.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../payment_out/controllers/payment_out_controller.dart';
import '../../settings_page/controllers/settings_page_controller.dart';
import '../views/payment_info_page_view.dart';

class PaymentInfoPageController extends GetxController {
  List<Paypal> selectedPaypal = [];
  List<BankTransfer> selectedBank = [];
  List<Cheque> selectedCheque = [];
  List<OtherPayment> selectedOtherMode = [];

  final _isSelectedBank = false.obs;

  bool get isSelectedBank => _isSelectedBank.value;

  set isSelectedBank(bool value) => _isSelectedBank.value = value;

  final _isSelectedPaypal = false.obs;

  bool get isSelectedPaypal => _isSelectedPaypal.value;

  set isSelectedPaypal(bool value) => _isSelectedPaypal.value = value;

  final _isSelectedCheque = false.obs;

  bool get isSelectedCheque => _isSelectedCheque.value;

  set isSelectedCheque(bool value) => _isSelectedCheque.value = value;

  final _isSelectedOtherMode = false.obs;

  bool get isSelectedOtherMode => _isSelectedOtherMode.value;

  set isSelectedOtherMode(bool value) => _isSelectedOtherMode.value = value;

  var data = Get.arguments;

  late CreateInvoicePageController createInvoicePageController;
  late CreateEstimatePageController createEstimatePageController;
  late PaymentOutController paymentOutController;
  SettingsPageController settingsPageController =
      Get.put(SettingsPageController());

  controllerInitialize() {
    if (data == 'Estimate') {
      createEstimatePageController = Get.put(CreateEstimatePageController());
    } else if (data == 'Invoice') {
      createInvoicePageController = Get.find<CreateInvoicePageController>();
    } else {
      paymentOutController = Get.put(PaymentOutController());
    }
  }

  setData() {
    if (data == 'Invoice') {
      for (BankTransfer bank
          in appController.allPaymentMethod.data?.bankTransfer ?? []) {
        bank.isSelected = createInvoicePageController.selectedBankInfo
            .any((BankTransfer selected) => selected.id == bank.id);
      }
      isSelectedBank = appController.allPaymentMethod.data?.bankTransfer
              ?.any((BankTransfer e) => e.isSelected == true) ??
          false;

      for (Paypal paypal in appController.allPaymentMethod.data?.paypal ?? []) {
        paypal.isSelected = createInvoicePageController.selectedPaypalAc
            .any((Paypal selected) => selected.id == paypal.id);
      }
      isSelectedPaypal = appController.allPaymentMethod.data?.paypal
              ?.any((Paypal e) => e.isSelected == true) ??
          false;

      for (Cheque cheque in appController.allPaymentMethod.data?.cheque ?? []) {
        cheque.isSelected = createInvoicePageController.selectedchecqe
            .any((Cheque selected) => selected.id == cheque.id);
      }
      isSelectedCheque = appController.allPaymentMethod.data?.cheque
              ?.any((Cheque e) => e.isSelected == true) ??
          false;

      for (OtherPayment otherPayment
          in appController.allPaymentMethod.data?.otherPayments ?? []) {
        otherPayment.isSelected = createInvoicePageController
            .selectedAnyOtherMethod
            .any((OtherPayment selected) => selected.id == otherPayment.id);
      }
      isSelectedOtherMode = appController.allPaymentMethod.data?.otherPayments
              ?.any((OtherPayment e) => e.isSelected == true) ??
          false;
    }
    if (data == 'Estimate') {
      for (BankTransfer bank
          in appController.allPaymentMethod.data?.bankTransfer ?? []) {
        bank.isSelected = createEstimatePageController.selectedBankInfo
            .any((BankTransfer selected) => selected.id == bank.id);
      }
      isSelectedBank = appController.allPaymentMethod.data?.bankTransfer
              ?.any((BankTransfer e) => e.isSelected == true) ??
          false;

      for (Paypal paypal in appController.allPaymentMethod.data?.paypal ?? []) {
        paypal.isSelected = createEstimatePageController.selectedPaypalAc
            .any((Paypal selected) => selected.id == paypal.id);
      }
      isSelectedPaypal = appController.allPaymentMethod.data?.paypal
              ?.any((Paypal e) => e.isSelected == true) ??
          false;

      for (Cheque cheque in appController.allPaymentMethod.data?.cheque ?? []) {
        cheque.isSelected = createEstimatePageController.selectedchecqe
            .any((Cheque selected) => selected.id == cheque.id);
      }
      isSelectedCheque = appController.allPaymentMethod.data?.cheque
              ?.any((Cheque e) => e.isSelected == true) ??
          false;

      for (OtherPayment otherPayment
          in appController.allPaymentMethod.data?.otherPayments ?? []) {
        otherPayment.isSelected = createEstimatePageController
            .selectedAnyOtherMethod
            .any((OtherPayment selected) => selected.id == otherPayment.id);
      }
      isSelectedOtherMode = appController.allPaymentMethod.data?.otherPayments
              ?.any((OtherPayment e) => e.isSelected == true) ??
          false;
    }
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('payment_info_screen', {});
    controllerInitialize();
    setData();
    super.onInit();
  }

  @override
  void onClose() {
    if (appController.allPaymentMethod.data?.bankTransfer != null) {
      for (BankTransfer bank
          in appController.allPaymentMethod.data?.bankTransfer ?? []) {
        bank.isSelected = false;
      }
    }
    if (appController.allPaymentMethod.data?.paypal != null) {
      for (Paypal paypal in appController.allPaymentMethod.data?.paypal ?? []) {
        paypal.isSelected = false;
      }
    }
    if (appController.allPaymentMethod.data?.cheque != null) {
      for (Cheque cheque in appController.allPaymentMethod.data?.cheque ?? []) {
        cheque.isSelected = false;
      }
    }
    appController.allPaymentMethod.data?.cash = false;
    if (appController.allPaymentMethod.data?.otherPayments != null) {
      for (OtherPayment otherPayment
          in appController.allPaymentMethod.data?.otherPayments ?? []) {
        otherPayment.isSelected = false;
      }
    }
    super.onClose();
  }

  onClickSelectedBankDone() async {
    if (data == 'Estimate') {
      for (var element
          in appController.allPaymentMethod.data?.bankTransfer ?? []) {
        if (element.isSelected == true) {
          bool isAvailable = createEstimatePageController.selectedBankInfo
              .any((val) => val.id == element.id);
          if (!isAvailable) {
            createEstimatePageController.selectedBankInfo.add(element);
          }
        } else {
          bool isAvailable = createEstimatePageController.selectedBankInfo
              .any((val) => val.id == element.id);
          if (isAvailable) {
            log('This is Else Condition');
            createEstimatePageController.selectedBankInfo
                .removeWhere((val) => val.id == element.id);
            element.isSelected = false;
            appController.update();
          }
        }
      }
      bool isAvailable = createEstimatePageController.selectedPaymentInfo
          .contains('Bank Transfer');
      if (!isAvailable) {
        createEstimatePageController.selectedPaymentInfo.add('Bank Transfer');
      }
      log('Bank Transfer :- ${createEstimatePageController.selectedBankInfo.length}');
      Get.back();
      update();
      createEstimatePageController.update();
    } else if (data == 'Invoice') {
      for (BankTransfer element
          in appController.allPaymentMethod.data?.bankTransfer ?? []) {
        if (element.isSelected == true) {
          bool isAvailable = createInvoicePageController.selectedBankInfo
              .any((val) => val.id == element.id);
          if (!isAvailable) {
            createInvoicePageController.selectedBankInfo.add(element);
          }
        } else {
          bool isAvailable = createInvoicePageController.selectedBankInfo
              .any((val) => val.id == element.id);
          if (isAvailable) {
            log('This is Else Condition');
            createInvoicePageController.selectedBankInfo
                .removeWhere((val) => val.id == element.id);
            element.isSelected = false;
            appController.update();
          }
        }
      }
      bool isAvailable = createInvoicePageController.selectedPaymentInfo
          .contains('Bank Transfer');
      if (!isAvailable) {
        createInvoicePageController.selectedPaymentInfo.add('Bank Transfer');
      }
      log('Bank Transfer :- ${createInvoicePageController.selectedBankInfo.length}');
      Get.back();
      update();
      createInvoicePageController.update();
    } else {
      /// FOR PAYMENT OUT SECTION
      // for (var element in appController.allPaymentMethod.data!.bankTransfer!) {
      //   if (element.isSelected == true) {
      //     bool isAvailable = paymentOutController.selectedBankInfo
      //         .any((val) => val.id == element.id);
      //     if (!isAvailable) {
      //       paymentOutController.selectedBankInfo.add(element);
      //     }
      //   } else {
      //     bool isAvailable = paymentOutController.selectedBankInfo
      //         .any((val) => val.id == element.id);
      //     if (isAvailable) {
      //       log('This is Else Condition');
      //       paymentOutController.selectedBankInfo
      //           .removeWhere((val) => val.id == element.id);
      //       element.isSelected = false;
      //       appController.update();
      //     }
      //   }
      // }
      // bool isAvailable =
      //     paymentOutController.selectedPaymentInfo.contains('Bank Transfer');
      // if (!isAvailable) {
      //   paymentOutController.selectedPaymentInfo.add('Bank Transfer');
      // }
      paymentOutController.selectedPaymentInfo = 'Bank Transfer';
      // log('Bank Transfer :- ${paymentOutController.selectedBankInfo.length}');
      Get.back();
      update();
      paymentOutController.update();
    }
  }

  onPressedBankInfoBack() {
    for (BankTransfer element
        in appController.allPaymentMethod.data?.bankTransfer ?? []) {
      element.isSelected = false;
    }
    isSelectedBank = false;
    Get.back();
    update();
  }

  onClickSelectedPaypalDone() async {
    if (data == 'Estimate') {
      for (var element in appController.allPaymentMethod.data?.paypal ?? []) {
        if (element.isSelected == true) {
          bool isAvailable = createEstimatePageController.selectedPaypalAc
              .any((val) => val.id == element.id);
          if (!isAvailable) {
            createEstimatePageController.selectedPaypalAc.add(element);
          }
        } else {
          bool isAvailable = createEstimatePageController.selectedPaypalAc
              .any((val) => val.id == element.id);
          if (isAvailable) {
            createEstimatePageController.selectedPaypalAc
                .removeWhere((val) => val.id == element.id);
            element.isSelected = false;
            appController.update();
          }
        }
      }
      bool isAvailable =
          createEstimatePageController.selectedPaymentInfo.contains('Paypal');
      if (!isAvailable) {
        createEstimatePageController.selectedPaymentInfo.add('Paypal');
      }
      Get.back();
      update();
      createEstimatePageController.update();
    } else if (data == 'Invoice') {
      for (var element in appController.allPaymentMethod.data?.paypal ?? []) {
        if (element.isSelected == true) {
          bool isAvailable = createInvoicePageController.selectedPaypalAc
              .any((val) => val.id == element.id);
          if (!isAvailable) {
            createInvoicePageController.selectedPaypalAc.add(element);
          }
        } else {
          bool isAvailable = createInvoicePageController.selectedPaypalAc
              .any((val) => val.id == element.id);
          if (isAvailable) {
            createInvoicePageController.selectedPaypalAc
                .removeWhere((val) => val.id == element.id);
            element.isSelected = false;
            appController.update();
          }
        }
      }
      bool isAvailable =
          createInvoicePageController.selectedPaymentInfo.contains('Paypal');
      if (!isAvailable) {
        createInvoicePageController.selectedPaymentInfo.add('Paypal');
      }
      Get.back();
      update();
      createInvoicePageController.update();
    } else {
      /// FOR PAYMENT OUT SECTION
      // for (var element in appController.allPaymentMethod.data!.paypal!) {
      //   if (element.isSelected == true) {
      //     bool isAvailable = paymentOutController.selectedPaypalAc
      //         .any((val) => val.id == element.id);
      //     if (!isAvailable) {
      //       paymentOutController.selectedPaypalAc.add(element);
      //     }
      //   } else {
      //     bool isAvailable = paymentOutController.selectedPaypalAc
      //         .any((val) => val.id == element.id);
      //     if (isAvailable) {
      //       paymentOutController.selectedPaypalAc
      //           .removeWhere((val) => val.id == element.id);
      //       element.isSelected = false;
      //       appController.update();
      //     }
      //   }
      // }
      // bool isAvailable =
      //     paymentOutController.selectedPaymentInfo.contains('Paypal');
      // if (!isAvailable) {
      //   paymentOutController.selectedPaymentInfo.add('Paypal');
      // }
      paymentOutController.selectedPaymentInfo = 'Paypal';
      Get.back();
      update();
      paymentOutController.update();
    }
  }

  onPressedPaypalInfoBack() {
    for (Paypal element in appController.allPaymentMethod.data?.paypal ?? []) {
      element.isSelected = false;
    }
    isSelectedBank = false;
    Get.back();
    update();
  }

  onClickSelectedChequeDone() async {
    if (data == 'Estimate') {
      for (var element in appController.allPaymentMethod.data?.cheque ?? []) {
        if (element.isSelected == true) {
          bool isAvailable = createEstimatePageController.selectedchecqe
              .any((val) => val.id == element.id);
          if (!isAvailable) {
            createEstimatePageController.selectedchecqe.add(element);
          }
        } else {
          bool isAvailable = createEstimatePageController.selectedchecqe
              .any((val) => val.id == element.id);
          if (isAvailable) {
            createEstimatePageController.selectedchecqe
                .removeWhere((val) => val.id == element.id);
            element.isSelected = false;
            appController.update();
          }
        }
      }
      bool isAvailable =
          createEstimatePageController.selectedPaymentInfo.contains('Cheque');
      if (!isAvailable) {
        createEstimatePageController.selectedPaymentInfo.add('Cheque');
      }
      Get.back();
      update();
      createEstimatePageController.update();
    } else if (data == 'Invoice') {
      for (var element in appController.allPaymentMethod.data?.cheque ?? []) {
        if (element.isSelected == true) {
          bool isAvailable = createInvoicePageController.selectedchecqe
              .any((val) => val.id == element.id);
          if (!isAvailable) {
            createInvoicePageController.selectedchecqe.add(element);
          }
        } else {
          bool isAvailable = createInvoicePageController.selectedchecqe
              .any((val) => val.id == element.id);
          if (isAvailable) {
            createInvoicePageController.selectedchecqe
                .removeWhere((val) => val.id == element.id);
            element.isSelected = false;
            appController.update();
          }
        }
      }
      bool isAvailable =
          createInvoicePageController.selectedPaymentInfo.contains('Cheque');
      if (!isAvailable) {
        createInvoicePageController.selectedPaymentInfo.add('Cheque');
      }
      Get.back();
      update();
      createInvoicePageController.update();
    } else {
      /// FOR PAYMENT OUT SECTION
      // for (var element in appController.allPaymentMethod.data!.cheque!) {
      //   if (element.isSelected == true) {
      //     bool isAvailable = paymentOutController.selectedchecqe
      //         .any((val) => val.id == element.id);
      //     if (!isAvailable) {
      //       paymentOutController.selectedchecqe.add(element);
      //     }
      //   } else {
      //     bool isAvailable = paymentOutController.selectedchecqe
      //         .any((val) => val.id == element.id);
      //     if (isAvailable) {
      //       paymentOutController.selectedchecqe
      //           .removeWhere((val) => val.id == element.id);
      //       element.isSelected = false;
      //       appController.update();
      //     }
      //   }
      // }
      // bool isAvailable =
      //     paymentOutController.selectedPaymentInfo.contains('Cheque');
      // if (!isAvailable) {
      //   paymentOutController.selectedPaymentInfo.add('Cheque');
      // }
      paymentOutController.selectedPaymentInfo = 'Cheque';
      Get.back();
      update();
      paymentOutController.update();
    }
  }

  onPressedChequeInfoBack() {
    for (var element in appController.allPaymentMethod.data?.cheque ?? []) {
      element.isSelected = false;
    }
    isSelectedBank = false;
    Get.back();
    update();
  }

  onClickSelectedOtherDone() async {
    if (data == 'Estimate') {
      for (var element
          in appController.allPaymentMethod.data?.otherPayments ?? []) {
        if (element.isSelected == true) {
          bool isAvailable = createEstimatePageController.selectedAnyOtherMethod
              .any((val) => val.id == element.id);
          if (!isAvailable) {
            createEstimatePageController.selectedAnyOtherMethod.add(element);
          }
        } else {
          bool isAvailable = createEstimatePageController.selectedAnyOtherMethod
              .any((val) => val.id == element.id);
          if (isAvailable) {
            createEstimatePageController.selectedAnyOtherMethod
                .removeWhere((val) => val.id == element.id);
            element.isSelected = false;
            appController.update();
          }
        }
      }
      bool isAvailable = createEstimatePageController.selectedPaymentInfo
          .contains('Any Other');
      if (!isAvailable) {
        createEstimatePageController.selectedPaymentInfo.add('Any Other');
      }
      Get.back();
      update();
      createEstimatePageController.update();
    } else if (data == 'Invoice') {
      for (var element
          in appController.allPaymentMethod.data?.otherPayments ?? []) {
        if (element.isSelected == true) {
          bool isAvailable = createInvoicePageController.selectedAnyOtherMethod
              .any((val) => val.id == element.id);
          if (!isAvailable) {
            createInvoicePageController.selectedAnyOtherMethod.add(element);
          }
        } else {
          bool isAvailable = createInvoicePageController.selectedAnyOtherMethod
              .any((val) => val.id == element.id);
          if (isAvailable) {
            createInvoicePageController.selectedAnyOtherMethod
                .removeWhere((val) => val.id == element.id);
            element.isSelected = false;
            appController.update();
          }
        }
      }
      bool isAvailable =
          createInvoicePageController.selectedPaymentInfo.contains('Any Other');
      if (!isAvailable) {
        createInvoicePageController.selectedPaymentInfo.add('Any Other');
      }
      Get.back();
      update();
      createInvoicePageController.update();
    } else {
      /// FOR PAYMENT OUT SECTION
      // for (var element in appController.allPaymentMethod.data!.otherPayments!) {
      //   if (element.isSelected == true) {
      //     bool isAvailable = paymentOutController.selectedAnyOtherMethod
      //         .any((val) => val.id == element.id);
      //     if (!isAvailable) {
      //       paymentOutController.selectedAnyOtherMethod.add(element);
      //     }
      //   } else {
      //     bool isAvailable = paymentOutController.selectedAnyOtherMethod
      //         .any((val) => val.id == element.id);
      //     if (isAvailable) {
      //       paymentOutController.selectedAnyOtherMethod
      //           .removeWhere((val) => val.id == element.id);
      //       element.isSelected = false;
      //       appController.update();
      //     }
      //   }
      // }
      // bool isAvailable =
      //     paymentOutController.selectedPaymentInfo.contains('Any Other');
      // if (!isAvailable) {
      //   paymentOutController.selectedPaymentInfo.add('Any Other');
      // }
      paymentOutController.selectedPaymentInfo = 'Any Other';
      Get.back();
      update();
      paymentOutController.update();
    }
  }

  // onclickbankInfoList() {
  //   if (selectedBank.isEmpty) {
  //     for (var element in appController.bankInfo) {
  //       element['isSelected'] = false;
  //     }
  //   } else {
  //     for (var element in appController.bankInfo) {
  //       for (var bankName in createInvoicePageController.selectedBankInfo) {
  //         if (element['id'] == bankName['id']) {
  //           element = bankName;
  //         } else {
  //           element['isSelected'] = false;
  //         }
  //       }
  //     }
  //     update();
  //   }
  // }

  onPressedOtherModeInfoBack() {
    for (var element
        in appController.allPaymentMethod.data?.otherPayments ?? []) {
      element.isSelected = false;
    }
    isSelectedOtherMode = false;
    Get.back();
    update();
  }

  onClickAddPayment() async {
    if (data == 'Estimate') {
      await createEstimatePageController.openPaymentMethod();
    } else if (data == 'Invoice') {
      await createInvoicePageController.openPaymentMethod();
    } else {
      await paymentOutController.openPaymentMethod();
    }
  }

  /// NEEL
  onSelectPaymentInfoMethod(String value) {
    if (data == 'Estimate') {
      if (value == 'Bank Transfer') {
        for (var element
            in appController.allPaymentMethod.data?.bankTransfer ?? []) {
          for (var bank in createEstimatePageController.selectedBankInfo) {
            if (element.id == bank.id) {
              element.isSelected = true;
            }
          }
        }
        isSelectedBank = appController.allPaymentMethod.data?.bankTransfer
                ?.any((item) => (item.isSelected ?? false)) ??
            false;
        Get.back();
        Get.to(() => const BankInfoView());
      } else if (value == 'Paypal') {
        for (var element in appController.allPaymentMethod.data?.paypal ?? []) {
          for (var paypal in createEstimatePageController.selectedPaypalAc) {
            if (element.id == paypal.id) {
              element.isSelected = true;
            }
          }
        }
        isSelectedPaypal = appController.allPaymentMethod.data?.paypal
                ?.any((item) => item.isSelected ?? false) ??
            false;
        Get.back();
        Get.to(() => const PaypalInfoView());
      } else if (value == 'Cheque') {
        for (var element in appController.allPaymentMethod.data?.cheque ?? []) {
          for (var cheque in createEstimatePageController.selectedchecqe) {
            if (element.id == cheque.id) {
              element.isSelected = true;
            }
          }
        }
        isSelectedCheque = appController.allPaymentMethod.data?.cheque
                ?.any((item) => item.isSelected ?? false) ??
            false;
        Get.back();
        Get.to(() => const ChequeInfoView());
      } else if (value == 'Any Other') {
        for (var element
            in appController.allPaymentMethod.data?.otherPayments ?? []) {
          for (var other
              in createEstimatePageController.selectedAnyOtherMethod) {
            if (element.id == other.id) {
              element.isSelected = true;
            }
          }
        }
        isSelectedOtherMode = appController.allPaymentMethod.data?.otherPayments
                ?.any((item) => item.isSelected ?? false) ??
            false;
        Get.back();
        Get.to(() => const AnyOtherModeInfoView());
      } else if (value == 'Cash') {
        createEstimatePageController.isSelectedPaymentMethodCash = true;
        bool isAvailable =
            createEstimatePageController.selectedPaymentInfo.contains('Cash');
        if (!isAvailable) {
          createEstimatePageController.selectedPaymentInfo.add('Cash');
        }
        createEstimatePageController.update();
        Get.back();
      }
    } else if (data == 'Invoice') {
      if (value == 'Bank Transfer') {
        for (var element
            in appController.allPaymentMethod.data?.bankTransfer ?? []) {
          for (var bankName in createInvoicePageController.selectedBankInfo) {
            if (element.id == bankName.id) {
              element.isSelected = true;
            }
          }
        }
        if (createInvoicePageController.selectedBankInfo.isEmpty) {
          isSelectedBank = false;
          update();
        }
        Get.back();
        Get.to(() => const BankInfoView());
      } else if (value == 'Paypal') {
        for (var element in appController.allPaymentMethod.data?.paypal ?? []) {
          for (var paypal in createInvoicePageController.selectedPaypalAc) {
            if (element.id == paypal.id) {
              element.isSelected = true;
            }
          }
        }
        if (createInvoicePageController.selectedPaypalAc.isEmpty) {
          isSelectedPaypal = false;
          update();
        }
        Get.back();
        Get.to(() => const PaypalInfoView());
      } else if (value == 'Cheque') {
        for (var element in appController.allPaymentMethod.data?.cheque ?? []) {
          for (var cheque in createInvoicePageController.selectedchecqe) {
            if (element.id == cheque.id) {
              element.isSelected = true;
            }
          }
        }
        if (createInvoicePageController.selectedchecqe.isEmpty) {
          isSelectedCheque = false;
          update();
        }
        Get.back();
        Get.to(() => const ChequeInfoView());
      } else if (value == 'Any Other') {
        for (var element
            in appController.allPaymentMethod.data?.otherPayments ?? []) {
          for (var other
              in createInvoicePageController.selectedAnyOtherMethod) {
            if (element.id == other.id) {
              element.isSelected = true;
            }
          }
        }
        if (createInvoicePageController.selectedAnyOtherMethod.isEmpty) {
          isSelectedOtherMode = false;
          update();
        }
        Get.back();
        Get.to(() => const AnyOtherModeInfoView());
      } else if (value == 'Cash') {
        createInvoicePageController.isSelectedPaymentMethodCash = true;
        bool isAvailable =
            createInvoicePageController.selectedPaymentInfo.contains('Cash');
        if (!isAvailable) {
          createInvoicePageController.selectedPaymentInfo.add('Cash');
        }
        createInvoicePageController.update();
        Get.back();
      }
    } else {
      PaymentOutController paymentOutController = Get.find();
      paymentOutController.transactionIdController.clear();
      paymentOutController.selectedPaymentInfo = value;
      if (value == 'Cash') {
        paymentOutController.isSelectedPaymentMethodCash = true;
      } else {
        paymentOutController.isSelectedPaymentMethodCash = false;
      }
      paymentOutController.update();
      Get.back();
      // paymentOutController = Get.find();
      // if (value == 'Bank Transfer') {
      //   for (var element
      //       in appController.allPaymentMethod.data!.bankTransfer!) {
      //     for (var bankName in paymentOutController.selectedBankInfo) {
      //       if (element.id == bankName.id) {
      //         element.isSelected = true;
      //       }
      //     }
      //   }
      //   Get.back();
      //   Get.to(() => const BankInfoView());
      // } else if (value == 'Paypal') {
      //   for (var element in appController.allPaymentMethod.data!.paypal!) {
      //     for (var paypal in paymentOutController.selectedPaypalAc) {
      //       if (element.id == paypal.id) {
      //         element.isSelected = true;
      //       }
      //     }
      //   }
      //   Get.back();
      //   Get.to(() => const PaypalInfoView());
      // } else if (value == 'Cheque') {
      //   for (var element in appController.allPaymentMethod.data!.cheque!) {
      //     for (var cheque in paymentOutController.selectedchecqe) {
      //       if (element.id == cheque.id) {
      //         element.isSelected = true;
      //       }
      //     }
      //   }
      //   Get.back();
      //   Get.to(() => const ChequeInfoView());
      // } else if (value == 'Any Other') {
      //   for (var element
      //       in appController.allPaymentMethod.data!.otherPayments!) {
      //     for (var other in paymentOutController.selectedAnyOtherMethod) {
      //       if (element.id == other.id) {
      //         element.isSelected = true;
      //       }
      //     }
      //   }
      //   Get.back();
      //   Get.to(() => const AnyOtherModeInfoView());
      // } else if (value == 'Cash') {
      //   paymentOutController.isSelectedPaymentMethodCash = true;
      //   Get.back();
      // }
    }
    update();
  }

  /// ORIGINAL
  // onSelectPaymentInfoMethod(String value) {
  //   if (data == 'Estimate') {
  //     if (value == 'Bank Transfer') {
  //       for (var element
  //           in appController.allPaymentMethod.data!.bankTransfer!) {
  //         for (var bank in createEstimatePageController.selectedBankInfo) {
  //           if (element.id == bank.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       Get.back();
  //       Get.to(() => const BankInfoView());
  //     } else if (value == 'Paypal') {
  //       for (var element in appController.allPaymentMethod.data!.paypal!) {
  //         for (var paypal in createEstimatePageController.selectedPaypalAc) {
  //           if (element.id == paypal.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       Get.back();
  //       Get.to(() => const PaypalInfoView());
  //     } else if (value == 'Cheque') {
  //       for (var element in appController.allPaymentMethod.data!.cheque!) {
  //         for (var cheque in createEstimatePageController.selectedchecqe) {
  //           if (element.id == cheque.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       Get.back();
  //       Get.to(() => const ChequeInfoView());
  //     } else if (value == 'Any Other') {
  //       for (var element
  //           in appController.allPaymentMethod.data!.otherPayments!) {
  //         for (var other
  //             in createEstimatePageController.selectedAnyOtherMethod) {
  //           if (element.id == other.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       Get.back();
  //       Get.to(() => const AnyOtherModeInfoView());
  //     } else if (value == 'Cash') {
  //       createEstimatePageController.isSelectedPaymentMethodCash = true;
  //       Get.back();
  //     }
  //   } else if (data == 'PaymentOut') {
  //     if (value == 'Bank Transfer') {
  //       for (var element
  //           in appController.allPaymentMethod.data!.bankTransfer!) {
  //         for (var bankName in paymentOutController.selectedBankInfo) {
  //           if (element.id == bankName.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       Get.back();
  //       Get.to(() => const BankInfoView());
  //     } else if (value == 'Paypal') {
  //       for (var element in appController.allPaymentMethod.data!.paypal!) {
  //         for (var paypal in paymentOutController.selectedPaypalAc) {
  //           if (element.id == paypal.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       Get.back();
  //       Get.to(() => const PaypalInfoView());
  //     } else if (value == 'Cheque') {
  //       for (var element in appController.allPaymentMethod.data!.cheque!) {
  //         for (var cheque in paymentOutController.selectedchecqe) {
  //           if (element.id == cheque.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       Get.back();
  //       Get.to(() => const ChequeInfoView());
  //     } else if (value == 'Any Other') {
  //       for (var element
  //           in appController.allPaymentMethod.data!.otherPayments!) {
  //         for (var other in paymentOutController.selectedAnyOtherMethod) {
  //           if (element.id == other.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       Get.back();
  //       Get.to(() => const AnyOtherModeInfoView());
  //     } else if (value == 'Cash') {
  //       paymentOutController.isSelectedPaymentMethodCash = true;
  //       Get.back();
  //     }
  //   } else {
  //     if (value == 'Bank Transfer') {
  //       for (var element
  //           in appController.allPaymentMethod.data!.bankTransfer!) {
  //         for (var bankName in createInvoicePageController.selectedBankInfo) {
  //           if (element.id == bankName.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       if (createInvoicePageController.selectedBankInfo.isEmpty) {
  //         isSelectedBank = false;
  //         update();
  //       }
  //       Get.back();
  //       Get.to(() => const BankInfoView());
  //     } else if (value == 'Paypal') {
  //       for (var element in appController.allPaymentMethod.data!.paypal!) {
  //         for (var paypal in createInvoicePageController.selectedPaypalAc) {
  //           if (element.id == paypal.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       if (createInvoicePageController.selectedPaypalAc.isEmpty) {
  //         isSelectedPaypal = false;
  //         update();
  //       }
  //       Get.back();
  //       Get.to(() => const PaypalInfoView());
  //     } else if (value == 'Cheque') {
  //       for (var element in appController.allPaymentMethod.data!.cheque!) {
  //         for (var cheque in createInvoicePageController.selectedchecqe) {
  //           if (element.id == cheque.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       if (createInvoicePageController.selectedchecqe.isEmpty) {
  //         isSelectedCheque = false;
  //         update();
  //       }
  //       Get.back();
  //       Get.to(() => const ChequeInfoView());
  //     } else if (value == 'Any Other') {
  //       for (var element
  //           in appController.allPaymentMethod.data!.otherPayments!) {
  //         for (var other
  //             in createInvoicePageController.selectedAnyOtherMethod) {
  //           if (element.id == other.id) {
  //             element.isSelected = true;
  //           }
  //         }
  //       }
  //       if (createInvoicePageController.selectedAnyOtherMethod.isEmpty) {
  //         isSelectedOtherMode = false;
  //         update();
  //       }
  //       Get.back();
  //       Get.to(() => const AnyOtherModeInfoView());
  //     } else if (value == 'Cash') {
  //       createInvoicePageController.isSelectedPaymentMethodCash = true;
  //       Get.back();
  //     }
  //   }
  //   update();
  // }

  onHoldPaymentMethod(String paymentMethod, value) {
    Get.bottomSheet(
      CommonActionBottomsheetView(
        page: 'paymentInfo',
        onDelete: () {
          if (data == 'Estimate') {
            if (paymentMethod == 'Bank Transfer') {
              for (var element
                  in appController.allPaymentMethod.data?.bankTransfer ?? []) {
                if (element.id == value.id) {
                  element.isSelected = false;
                  appController.update();
                }
              }
              createEstimatePageController.selectedBankInfo.remove(value);
              if (createEstimatePageController.selectedBankInfo.isEmpty) {
                createEstimatePageController.selectedPaymentInfo
                    .remove('Bank Transfer');
              }
            } else if (paymentMethod == 'Paypal') {
              for (var element
                  in appController.allPaymentMethod.data?.paypal ?? []) {
                if (element.id == value.id) {
                  element.isSelected = false;
                  appController.update();
                }
              }
              createEstimatePageController.selectedPaypalAc.remove(value);
              if (createEstimatePageController.selectedPaypalAc.isEmpty) {
                createEstimatePageController.selectedPaymentInfo
                    .remove('Paypal');
              }
            } else if (paymentMethod == 'Cheque') {
              for (var element
                  in appController.allPaymentMethod.data?.cheque ?? []) {
                if (element.id == value.id) {
                  element.isSelected = false;
                  appController.update();
                }
              }
              createEstimatePageController.selectedchecqe.remove(value);
              if (createEstimatePageController.selectedchecqe.isEmpty) {
                createEstimatePageController.selectedPaymentInfo
                    .remove('Cheque');
              }
            } else if (paymentMethod == 'Any Other') {
              for (var element
                  in appController.allPaymentMethod.data?.otherPayments ?? []) {
                if (element.id == value.id) {
                  element.isSelected = false;
                  appController.update();
                }
              }
              createEstimatePageController.selectedAnyOtherMethod.remove(value);
              if (createEstimatePageController.selectedAnyOtherMethod.isEmpty) {
                createEstimatePageController.selectedPaymentInfo
                    .remove('Any Other');
              }
            } else if (paymentMethod == 'Cash') {
              createEstimatePageController.isSelectedPaymentMethodCash = false;
              createEstimatePageController.selectedPaymentInfo.remove('Cash');
            }
            update();
            createEstimatePageController.update();
          } else if (data == 'Invoice') {
            if (paymentMethod == 'Bank Transfer') {
              for (var element
                  in appController.allPaymentMethod.data?.bankTransfer ?? []) {
                if (element.id == value.id) {
                  element.isSelected = false;
                  appController.update();
                }
              }
              createInvoicePageController.selectedBankInfo.remove(value);
              if (createInvoicePageController.selectedBankInfo.isEmpty) {
                createInvoicePageController.selectedPaymentInfo
                    .remove('Bank Transfer');
              }
            } else if (paymentMethod == 'Paypal') {
              for (var element
                  in appController.allPaymentMethod.data?.paypal ?? []) {
                if (element.id == value.id) {
                  element.isSelected = false;
                  appController.update();
                }
              }
              createInvoicePageController.selectedPaypalAc.remove(value);
              if (createInvoicePageController.selectedPaypalAc.isEmpty) {
                createInvoicePageController.selectedPaymentInfo
                    .remove('Paypal');
              }
            } else if (paymentMethod == 'Cheque') {
              for (var element
                  in appController.allPaymentMethod.data?.cheque ?? []) {
                if (element.id == value.id) {
                  element.isSelected = false;
                  appController.update();
                }
              }
              createInvoicePageController.selectedchecqe.remove(value);
              if (createInvoicePageController.selectedchecqe.isEmpty) {
                createInvoicePageController.selectedPaymentInfo
                    .remove('Cheque');
              }
            } else if (paymentMethod == 'Any Other') {
              for (var element
                  in appController.allPaymentMethod.data?.otherPayments ?? []) {
                if (element.id == value.id) {
                  element.isSelected = false;
                  appController.update();
                }
              }
              createInvoicePageController.selectedAnyOtherMethod.remove(value);
              if (createInvoicePageController.selectedAnyOtherMethod.isEmpty) {
                createInvoicePageController.selectedPaymentInfo
                    .remove('Any Other');
              }
            } else if (paymentMethod == 'Cash') {
              createInvoicePageController.isSelectedPaymentMethodCash = false;
              createInvoicePageController.selectedPaymentInfo.remove('Cash');
            }
            update();
            createInvoicePageController.update();
          } else {
            // if (paymentMethod == 'Bank Transfer') {
            //   for (var element
            //       in appController.allPaymentMethod.data!.bankTransfer!) {
            //     if (element.id == value.id) {
            //       element.isSelected = false;
            //       appController.update();
            //     }
            //   }
            //   paymentOutController.selectedBankInfo.remove(value);
            // } else if (paymentMethod == 'Paypal') {
            //   for (var element
            //       in appController.allPaymentMethod.data!.paypal!) {
            //     if (element.id == value.id) {
            //       element.isSelected = false;
            //       appController.update();
            //     }
            //   }
            //   paymentOutController.selectedPaypalAc.remove(value);
            // } else if (paymentMethod == 'Cheque') {
            //   for (var element
            //       in appController.allPaymentMethod.data!.cheque!) {
            //     if (element.id == value.id) {
            //       element.isSelected = false;
            //       appController.update();
            //     }
            //   }
            //   paymentOutController.selectedchecqe.remove(value);
            // } else if (paymentMethod == 'Any Other') {
            //   for (var element
            //       in appController.allPaymentMethod.data!.otherPayments!) {
            //     if (element.id == value.id) {
            //       element.isSelected = false;
            //       appController.update();
            //     }
            //   }
            //   paymentOutController.selectedAnyOtherMethod.remove(value);
            // } else if (paymentMethod == 'Cash') {
            //   paymentOutController.isSelectedPaymentMethodCash = false;
            // }
            update();
            paymentOutController.update();
          }
        },
      ),
    );
  }

  bool isCheckPaymentInfoValid() {
    if (data == 'Estimate') {
      return createEstimatePageController.selectedBankInfo.isEmpty &&
          createEstimatePageController.selectedchecqe.isEmpty &&
          createEstimatePageController.selectedPaypalAc.isEmpty &&
          !createEstimatePageController.isSelectedPaymentMethodCash &&
          createEstimatePageController.selectedAnyOtherMethod.isEmpty;
    } else if (data == 'Invoice') {
      return createInvoicePageController.selectedBankInfo.isEmpty &&
          createInvoicePageController.selectedchecqe.isEmpty &&
          createInvoicePageController.selectedPaypalAc.isEmpty &&
          !createInvoicePageController.isSelectedPaymentMethodCash &&
          createInvoicePageController.selectedAnyOtherMethod.isEmpty;
    } else {
      return false;
      // return paymentOutController.selectedBankInfo.isEmpty &&
      //     paymentOutController.selectedchecqe.isEmpty &&
      //     paymentOutController.selectedPaypalAc.isEmpty &&
      //     !paymentOutController.isSelectedPaymentMethodCash &&
      //     paymentOutController.selectedAnyOtherMethod.isEmpty;
    }
  }
}
