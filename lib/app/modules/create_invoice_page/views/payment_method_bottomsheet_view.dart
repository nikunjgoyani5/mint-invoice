part of 'create_invoice_page_view.dart';

class PaymentMethodBottomsheetView extends StatefulWidget {
  final String page;
  const PaymentMethodBottomsheetView({super.key, required this.page});

  @override
  State<PaymentMethodBottomsheetView> createState() =>
      _PaymentMethodBottomsheetViewState();
}

class _PaymentMethodBottomsheetViewState
    extends State<PaymentMethodBottomsheetView> {
  late CreateInvoicePageController createInvoicePageController;
  late CreateEstimatePageController createEstimatePageController;
  // late CreatePurchaseRecordPageController createPurchaseRecordPageController;
  late PaymentOutController paymentOutController;
  late CreatePurchaseReturnPageController createPurchaseReturnPageController;

  controllerInit() {
    if (widget.page == 'Invoice') {
      createInvoicePageController = Get.find<CreateInvoicePageController>();
    }
    if (widget.page == 'Estimate') {
      createEstimatePageController = Get.put(CreateEstimatePageController());
    }
    if (widget.page == 'PaymentOut') {
      paymentOutController = Get.find<PaymentOutController>();
    }
    if (widget.page == 'Purchase Return') {
      createPurchaseReturnPageController =
          Get.put(CreatePurchaseReturnPageController());
    }
  }

  @override
  void initState() {
    super.initState();
    controllerInit();
  }

  PaymentInfoPageController paymentInfoCtrl =
      Get.put(PaymentInfoPageController());

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment Method',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
            Gap(20.sp),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    if (widget.page == 'Invoice') {
                      if (createInvoicePageController.isPaymentInfo == true) {
                        if (createInvoicePageController
                                .selectedPaypalAc.isEmpty &&
                            createInvoicePageController
                                .selectedchecqe.isEmpty &&
                            createInvoicePageController
                                    .isSelectedPaymentMethodCash ==
                                false &&
                            createInvoicePageController
                                .selectedAnyOtherMethod.isEmpty) {
                          paymentInfoCtrl
                              .onSelectPaymentInfoMethod('Bank Transfer');
                        } else {
                          Get.back();
                          appController.showToast(
                              'Only one payment method is allowed.',
                              bgColor: Colors.green,
                              textColor: AppColors.white);
                        }
                      } else {
                        createInvoicePageController
                            .onSelectReceivePaymentMethod('Bank Transfer');
                      }
                    } else if (widget.page == 'Purchase Return') {
                      if (createPurchaseReturnPageController.isPaymentInfo ==
                          true) {
                        paymentInfoCtrl
                            .onSelectPaymentInfoMethod('Bank Transfer');
                      } else {
                        createPurchaseReturnPageController
                            .onSelectReceivePaymentMethod('Bank Transfer');
                      }
                    } /*else if (widget.page == 'Purchase') {
                            createPurchaseRecordPageController
                                .onSelectReceivePaymentMethod('Bank Transfer');
                          }*/
                    else if (widget.page == 'PaymentOut') {
                      paymentInfoCtrl
                          .onSelectPaymentInfoMethod('Bank Transfer');
                    } else {
                      if (createEstimatePageController
                              .selectedPaypalAc.isEmpty &&
                          createEstimatePageController.selectedchecqe.isEmpty &&
                          createEstimatePageController
                                  .isSelectedPaymentMethodCash ==
                              false &&
                          createEstimatePageController
                              .selectedAnyOtherMethod.isEmpty) {
                        paymentInfoCtrl
                            .onSelectPaymentInfoMethod('Bank Transfer');
                      } else {
                        Get.back();
                        appController.showToast(
                            'Only one payment method is allowed.',
                            bgColor: Colors.green,
                            textColor: AppColors.white);
                      }
                    }
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 29,
                        backgroundColor: AppColors.green,
                        child: Assets.icons.bankTransfer.svg(),
                      ),
                      Gap(10.sp),
                      Text(
                        'Bank Transfer',
                        style: TextStyles.semiBold(16.sp),
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (widget.page == 'Invoice') {
                      if (createInvoicePageController.isPaymentInfo == true) {
                        if (createInvoicePageController
                                .selectedBankInfo.isEmpty &&
                            createInvoicePageController
                                .selectedchecqe.isEmpty &&
                            createInvoicePageController
                                    .isSelectedPaymentMethodCash ==
                                false &&
                            createInvoicePageController
                                .selectedAnyOtherMethod.isEmpty) {
                          paymentInfoCtrl.onSelectPaymentInfoMethod('Paypal');
                        } else {
                          Get.back();
                          appController.showToast(
                              'Only one payment method is allowed.',
                              bgColor: Colors.green,
                              textColor: AppColors.white);
                        }
                      } else {
                        createInvoicePageController
                            .onSelectReceivePaymentMethod('Paypal');
                      }
                    } else if (widget.page == 'Purchase Return') {
                      if (createPurchaseReturnPageController.isPaymentInfo ==
                          true) {
                        paymentInfoCtrl.onSelectPaymentInfoMethod('Paypal');
                      } else {
                        createPurchaseReturnPageController
                            .onSelectReceivePaymentMethod('Paypal');
                      }
                    } /*else if (widget.page == 'Purchase') {
                            createPurchaseRecordPageController
                                .onSelectReceivePaymentMethod('Paypal');
                          }*/
                    else if (widget.page == 'PaymentOut') {
                      paymentInfoCtrl.onSelectPaymentInfoMethod('Paypal');
                    } else {
                      if (createEstimatePageController
                              .selectedBankInfo.isEmpty &&
                          createEstimatePageController.selectedchecqe.isEmpty &&
                          createEstimatePageController
                                  .isSelectedPaymentMethodCash ==
                              false &&
                          createEstimatePageController
                              .selectedAnyOtherMethod.isEmpty) {
                        paymentInfoCtrl.onSelectPaymentInfoMethod('Paypal');
                      } else {
                        Get.back();
                        appController.showToast(
                            'Only one payment method is allowed.',
                            bgColor: Colors.green,
                            textColor: AppColors.white);
                      }
                    }
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 29,
                        backgroundColor: AppColors.green,
                        child: Assets.icons.paypal.svg(),
                      ),
                      Gap(10.sp),
                      Text(
                        'Paypal',
                        style: TextStyles.semiBold(16.sp),
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (widget.page == 'Invoice') {
                      if (createInvoicePageController.isPaymentInfo == true) {
                        if (createInvoicePageController.selectedBankInfo.isEmpty &&
                            createInvoicePageController
                                .selectedPaypalAc.isEmpty &&
                            createInvoicePageController
                                    .isSelectedPaymentMethodCash ==
                                false &&
                            createInvoicePageController
                                .selectedAnyOtherMethod.isEmpty) {
                          paymentInfoCtrl.onSelectPaymentInfoMethod('Cheque');
                        } else {
                          Get.back();
                          appController.showToast(
                              'Only one payment method is allowed.',
                              bgColor: Colors.green,
                              textColor: AppColors.white);
                        }
                      } else {
                        createInvoicePageController
                            .onSelectReceivePaymentMethod('Cheque');
                      }
                    } else if (widget.page == 'Purchase Return') {
                      if (createPurchaseReturnPageController.isPaymentInfo ==
                          true) {
                        paymentInfoCtrl.onSelectPaymentInfoMethod('Cheque');
                      } else {
                        createPurchaseReturnPageController
                            .onSelectReceivePaymentMethod('Cheque');
                      }
                    } /* else if (widget.page == 'Purchase') {
                            createPurchaseRecordPageController
                                .onSelectReceivePaymentMethod('Cheque');
                          }*/
                    else if (widget.page == 'PaymentOut') {
                      paymentInfoCtrl.onSelectPaymentInfoMethod('Cheque');
                    } else {
                      if (createEstimatePageController.selectedBankInfo.isEmpty &&
                          createEstimatePageController
                              .selectedPaypalAc.isEmpty &&
                          createEstimatePageController
                                  .isSelectedPaymentMethodCash ==
                              false &&
                          createEstimatePageController
                              .selectedAnyOtherMethod.isEmpty) {
                        paymentInfoCtrl.onSelectPaymentInfoMethod('Cheque');
                      } else {
                        Get.back();
                        appController.showToast(
                            'Only one payment method is allowed.',
                            bgColor: Colors.green,
                            textColor: AppColors.white);
                      }
                    }
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 29,
                        backgroundColor: AppColors.green,
                        child: Assets.icons.cheque.svg(),
                      ),
                      Gap(10.sp),
                      Text(
                        'Cheque',
                        style: TextStyles.semiBold(16.sp),
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (widget.page == 'Invoice') {
                      if (createInvoicePageController.isPaymentInfo == true) {
                        if (createInvoicePageController.selectedBankInfo.isEmpty &&
                            createInvoicePageController
                                .selectedPaypalAc.isEmpty &&
                            createInvoicePageController
                                .selectedchecqe.isEmpty &&
                            createInvoicePageController
                                .selectedAnyOtherMethod.isEmpty) {
                          paymentInfoCtrl.onSelectPaymentInfoMethod('Cash');
                        } else {
                          Get.back();
                          appController.showToast(
                              'Only one payment method is allowed.',
                              bgColor: Colors.green,
                              textColor: AppColors.white);
                        }
                      } else {
                        createInvoicePageController
                            .onSelectReceivePaymentMethod('Cash');
                      }
                    } else if (widget.page == 'Purchase Return') {
                      if (createPurchaseReturnPageController.isPaymentInfo ==
                          true) {
                        paymentInfoCtrl.onSelectPaymentInfoMethod('Cash');
                      } else {
                        createPurchaseReturnPageController
                            .onSelectReceivePaymentMethod('Cash');
                      }
                    } /*else if (widget.page == 'Purchase') {
                            createPurchaseRecordPageController
                                .onSelectReceivePaymentMethod('Cash');
                          }*/
                    else if (widget.page == 'PaymentOut') {
                      paymentInfoCtrl.onSelectPaymentInfoMethod('Cash');
                    } else {
                      if (createEstimatePageController.selectedBankInfo.isEmpty &&
                          createEstimatePageController
                              .selectedPaypalAc.isEmpty &&
                          createEstimatePageController.selectedchecqe.isEmpty &&
                          createEstimatePageController
                              .selectedAnyOtherMethod.isEmpty) {
                        paymentInfoCtrl.onSelectPaymentInfoMethod('Cash');
                      } else {
                        Get.back();
                        appController.showToast(
                            'Only one payment method is allowed.',
                            bgColor: Colors.green,
                            textColor: AppColors.white);
                      }
                    }
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 29,
                        backgroundColor: AppColors.green,
                        child: Assets.icons.cash.svg(),
                      ),
                      Gap(10.sp),
                      Text(
                        'Cash',
                        style: TextStyles.semiBold(16.sp),
                      )
                    ],
                  ),
                ),
              ],
            ),
            Gap(20.sp),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.sp),
              child: GestureDetector(
                onTap: () {
                  if (widget.page == 'Invoice') {
                    if (createInvoicePageController.isPaymentInfo == true) {
                      if (createInvoicePageController.selectedBankInfo.isEmpty &&
                          createInvoicePageController
                              .selectedPaypalAc.isEmpty &&
                          createInvoicePageController.selectedchecqe.isEmpty &&
                          createInvoicePageController
                                  .isSelectedPaymentMethodCash ==
                              false) {
                        paymentInfoCtrl.onSelectPaymentInfoMethod('Any Other');
                      } else {
                        Get.back();
                        appController.showToast(
                            'Only one payment method is allowed.',
                            bgColor: Colors.green,
                            textColor: AppColors.white);
                      }
                    } else {
                      createInvoicePageController
                          .onSelectReceivePaymentMethod('Any Other');
                    }
                  } else if (widget.page == 'Purchase Return') {
                    if (createPurchaseReturnPageController.isPaymentInfo ==
                        true) {
                      paymentInfoCtrl.onSelectPaymentInfoMethod('Any Other');
                    } else {
                      createPurchaseReturnPageController
                          .onSelectReceivePaymentMethod('Any Other');
                    }
                  } /*else if (widget.page == 'Purchase') {
                          createPurchaseRecordPageController
                              .onSelectReceivePaymentMethod('Any Other');
                        }*/
                  else if (widget.page == 'PaymentOut') {
                    paymentInfoCtrl.onSelectPaymentInfoMethod('Any Other');
                  } else {
                    if (createEstimatePageController.selectedBankInfo.isEmpty &&
                        createEstimatePageController.selectedPaypalAc.isEmpty &&
                        createEstimatePageController.selectedchecqe.isEmpty &&
                        createEstimatePageController
                                .isSelectedPaymentMethodCash ==
                            false) {
                      paymentInfoCtrl.onSelectPaymentInfoMethod('Any Other');
                    } else {
                      Get.back();
                      appController.showToast(
                          'Only one payment method is allowed.',
                          bgColor: Colors.green,
                          textColor: AppColors.white);
                    }
                  }
                },
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 29,
                      backgroundColor: AppColors.green,
                      child: Assets.icons.add.svg(color: AppColors.white),
                    ),
                    Gap(10.sp),
                    Text(
                      'Any Other',
                      style: TextStyles.semiBold(16.sp),
                    )
                  ],
                ),
              ),
            ),
            Gap(20.sp),
          ],
        ),
      ),
    );
  }
}
