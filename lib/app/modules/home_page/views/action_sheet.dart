import 'dart:convert';

import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/payment_method_details_response_model.dart';
import '../../../data/models/pdf_model.dart';

import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/delivery_note_model.dart';
import '../../../data/models/estimate_list_response_model.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../data/models/invoice_list_response_model.dart' as dis;
import '../../../data/models/request/add_invoice_request)model.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../create_purchase_record_page/views/create_purchase_record_page_view.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../controllers/home_page_controller.dart';

class ActionSheet extends StatefulWidget {
  final Types type;
  final String id;
  final String status;
  InvoiceData? invoiceData;
  EstimateData? estimateData;
  DeliveryNoteData? deliveryNoteData;
  dynamic data;
  bool isAllData;

  ActionSheet(
      {super.key,
      required this.type,
      required this.id,
      required this.status,
      this.invoiceData,
      this.estimateData,
      this.deliveryNoteData,
      this.data,
      this.isAllData = false});

  @override
  State<ActionSheet> createState() => _ActionSheetState();
}

class _ActionSheetState extends State<ActionSheet> {
  ///generate paid template file

  File? pdfFile;
  InvoiceData invoiceData = InvoiceData();
  EstimateData estimateData = EstimateData();
  DeliveryNoteData deliveryNoteData = DeliveryNoteData();
  List<AllPaymentMethods> allMethodsList = [];

  Future setInvoiceData(ProgressLoader pl, String status) async {
    log('$invoiceData');
    await pl.show();

    allMethodsList.clear();

    List<ServiceData> selectedServices = [];

    List<Product> selectedProducts = [];

    num totalReceivedPayment = 0;
    for (var element in invoiceData.partialPayments ?? []) {
      totalReceivedPayment += num.parse(element.amount.toString());
    }
    dynamic totalTax = invoiceData.discountAndChargeValue?['tax'] != null
        ? '${invoiceData.discountAndChargeValue?['tax']}'
        : '0.0';

    for (dis.ServiceItem element in invoiceData.serviceItems ?? []) {
      selectedServices.add(ServiceData(
        id: element.serviceId,
        title: element.service,
        selectedQuantity: int.parse(element.quantity ?? '0'),
        sellingPrice: double.parse(element.price?.toString() ?? '0'),
        basePrice: double.parse(element.basePrice?.toString() ?? '0'),
        discount: element.discount,
        taxes: element.taxes,
      ));
    }

    for (ProductItem element in invoiceData.productItems ?? []) {
      selectedProducts.add(Product(
        id: element.productId,
        title: element.product,
        selectedQuantity: int.parse(element.quantity ?? '0'),
        sellingPrice: double.parse(element.price?.toString() ?? '0'),
        basePrice: double.parse(element.basePrice?.toString() ?? '0'),
        taxes: element.taxes,
        discount: element.discount,
      ));
    }
    List<BankTransfer> selectedBankInfo =
        removeDuplicateBankInfo(invoiceData.paymentDetail?.bankTransfer ?? []);
    List<Cheque> selectedchecqe =
        removeDuplicateCheques(invoiceData.paymentDetail?.cheque ?? []);
    List<OtherPayment> selectedAnyOtherMethod = removeDuplicateOtherPayments(
        invoiceData.paymentDetail?.otherPayments ?? []);

    List<Paypal> selectedPaypalAc =
        removeDuplicatePaypals(invoiceData.paymentDetail?.paypal ?? []);

    BusinessClient? client;

    for (BusinessClient element in appController.businessClients) {
      if (element.id == invoiceData.client?.id) {
        client = element;
      }
    }

    for (var element in selectedBankInfo) {
      allMethodsList.add(AllPaymentMethods(
        accountHolderName: element.accountHolderName,
        accountNumber: element.accountNumber,
        bankName: element.bankName,
        id: element.id,
        isSelected: element.isSelected,
        ifscCode: element.ifscCode,
      ));
    }

    for (var element in selectedAnyOtherMethod) {
      allMethodsList.add(AllPaymentMethods(
        id: element.id,
        address: element.address,
        mode: element.mode,
        isSelected: element.isSelected,
      ));
    }

    for (var element in selectedPaypalAc) {
      allMethodsList.add(AllPaymentMethods(
        id: element.id,
        isSelected: element.isSelected,
        paypalId: element.paypalId,
        accountHolderName: element.accountHolderName,
      ));
    }

    for (var element in selectedchecqe) {
      allMethodsList.add(AllPaymentMethods(
        id: element.id,
        isSelected: element.isSelected,
        accountHolderName: element.accountHolderName,
        chequeId: element.chequeId,
        accountNumber: element.accountHolderName,
      ));
    }
    num tempAmountDue = 0.0;
    num tempChargeAmount = 0.0;
    if (invoiceData.discountAndChargeValue?['totalBalanceAmount'] is String) {
      tempAmountDue = double.parse(
          invoiceData.discountAndChargeValue?['totalBalanceAmount'] ?? '0.0');
    } else {
      tempAmountDue =
          invoiceData.discountAndChargeValue?['totalBalanceAmount'] ?? 0.0;
    }
    if (invoiceData.discountAndChargeValue?['charges'] is String) {
      tempChargeAmount =
          double.parse(invoiceData.discountAndChargeValue?['charges'] ?? '0.0');
    } else {
      tempChargeAmount = invoiceData.discountAndChargeValue?['charges'] ?? 0.0;
    }

    PdfModel pdfModel = PdfModel(
      fromLiveSetting: true,
      templateId: int.parse(StorageService.getSelectedTemplateId().toString()),
      isQtyColumn: true,
      alloverTaxList: List<ProductTax>.from(invoiceData
          .discountAndChargeValue?['allTaxList']
          .map((x) => ProductTax.fromJson(x))),
      billType: 'Invoice',
      billfrom: appController.selectedBusiness ?? BusinessInfo(),
      billTo: client ?? BusinessClient(),
      items: selectedProducts,
      services: selectedServices,
      date: invoiceData.issueDate ?? DateTime.now(),
      dueDate: invoiceData.dueDate ?? DateTime.now().add(7.days),
      number: invoiceData.invoiceNumber ?? '',
      taxType: 'On Total',
      discountType: 'On Total',
      discountSubType: (invoiceData.discountAndChargeValue?['discountAmount']
                  ?.toString()
                  .isEmpty ??
              false)
          ? 'Flat'
          : 'percentage',

      subTotalAmount: double.parse(invoiceData.productSubTotal ?? '0') +
          double.parse(invoiceData.serviceSubTotal ?? '0'),
      totalAmount: double.parse(
          invoiceData.discountAndChargeValue?['totalAmount'].toString() ?? '0'),
      // discountAmount: (invoiceData.discountAndChargeValue?['discountAmount']
      //             ?.toString()
      //             .isEmpty ??
      //         true)
      //     ? double.parse((invoiceData.discountAndChargeValue?['flatAmount']
      //                 ?.toString()
      //                 .isEmpty ??
      //             true)
      //         ? '0'
      //         : invoiceData.discountAndChargeValue!['flatAmount']!.toString())
      //     : double.parse((invoiceData.discountAndChargeValue?['discountAmount']
      //                 ?.toString()
      //                 .isEmpty ??
      //             false)
      //         ? '0'
      //         : invoiceData.discountAndChargeValue!['discountAmount']
      //             .toString()),
      discountAmount: double.parse(
          invoiceData.discountAndChargeValue?['discount']?.toString() ?? '0'),
      totalTax: double.parse(totalTax.toString()),
      // shippingAmount: shippingAmount,
      amountDue: tempAmountDue,
      taxRate: double.parse(totalTax.toString()),
      paidAmount: status == 'Paid'
          ? double.parse(invoiceData.total?.toString() ?? '0')
          // : double.parse(totalReceivedPayment.toString()),
          : double.parse(0.toString()),
      totalChargeAmount: tempChargeAmount,
      note: invoiceData.note ?? '',
      paymentOptions: [],
      allPaymentMethods: allMethodsList,
      signatureImage: invoiceData.signatureImage?.signatureImage,
      attachmentImage: null,
    );

    pdfFile = await appController.generate(
      arguments: TemplateArgument(isPreview: false, isInvoice: true),
      pdfModel: pdfModel,
    );
    await pl.hide();
  }

  Future checkDataType(
      ProgressLoader pl, dynamic receivedData, String status) async {
    if (receivedData is InvoiceData) {
      invoiceData = receivedData;
      await setInvoiceData(pl, status);
    } else if (receivedData is EstimateData) {
      estimateData = receivedData;
      // setEstimateData();
    } else if (receivedData is DeliveryNoteData) {
      deliveryNoteData = receivedData;
      // setDeliveryNoteData();
    }
    /*else if (receivedData is purchase.PurchaseData) {
      purchaseData = receivedData;
      setPurchaseOrderData();
    } else if (receivedData is purchaseReturn.PurchaseReturnData) {
      purchaseReturnData = receivedData;
      setPurchaseReturnData();
    }*/
    else {}
  }

  List<BankTransfer> removeDuplicateBankInfo(List<BankTransfer> bankList) {
    final Map<String, BankTransfer> uniqueMap = {};

    for (var bank in bankList) {
      if (bank.id != null) {
        uniqueMap[bank.id!] = bank; // The latest occurrence will be kept
      }
    }

    return uniqueMap.values.toList();
  }

  List<Cheque> removeDuplicateCheques(List<Cheque> chequeList) {
    final Map<String, Cheque> uniqueMap = {};

    for (var cheque in chequeList) {
      if (cheque.id != null) {
        uniqueMap[cheque.id!] = cheque; // Keep only the latest occurrence
      }
    }

    return uniqueMap.values.toList();
  }

  List<Paypal> removeDuplicatePaypals(List<Paypal> paypalList) {
    final Map<String, Paypal> uniqueMap = {};

    for (var paypal in paypalList) {
      if (paypal.id != null) {
        uniqueMap[paypal.id!] = paypal;
      }
    }

    return uniqueMap.values.toList();
  }

  List<OtherPayment> removeDuplicateOtherPayments(
      List<OtherPayment> paymentList) {
    final Map<String, OtherPayment> uniqueMap = {};

    for (var payment in paymentList) {
      if (payment.id != null) {
        uniqueMap[payment.id!] = payment; // Keep only the latest occurrence
      }
    }

    return uniqueMap.values.toList();
  }

  @override
  Widget build(BuildContext context) {
    HomePageController homePageController = Get.find();
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    return CommonBottomSheet(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Actions',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
            const Gap(20),
            (widget.status.toLowerCase() != 'draft')
                ? Column(
                    children: [
                      (widget.type == Types.invoice)
                          ? GestureDetector(
                              onTap: () {
                                Get.back();
                                log('Invoice Data :- ${jsonEncode(widget.invoiceData)}');
                                Get.toNamed(
                                  Routes.CREATE_DELIVERY_NOTE_PAGE,
                                  arguments: [widget.invoiceData, true, null],
                                );
                              },
                              child: Container(
                                height: 50,
                                width: Get.width,
                                color: AppColors.transparent,
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Container(
                                        height: 42,
                                        width: 42,
                                        decoration: const BoxDecoration(
                                            color: AppColors.f9f9f9,
                                            shape: BoxShape.circle),
                                        alignment: Alignment.center,
                                        child: Assets.icons.convertDeliverynote.svg(
                                            /*color: AppColors().dynamicThemeColor,*/
                                            height: 20,
                                            width: 20),
                                      ),
                                    ),
                                    Gap(30.w),
                                    Text(
                                      'Convert to Delivery Note',
                                      style: TextStyles.semiBold(20.sp),
                                    )
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                      (widget.type == Types.estimate)
                          ? GestureDetector(
                              onTap: () {
                                Get.back();
                                Get.toNamed(
                                  Routes.CREATE_INVOICE_PAGE,
                                  arguments: [
                                    widget.estimateData,
                                    true,
                                    null,
                                    null
                                  ],
                                );
                              },
                              child: Container(
                                height: 50,
                                width: Get.width,
                                color: AppColors.transparent,
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Container(
                                        height: 42,
                                        width: 42,
                                        decoration: const BoxDecoration(
                                            color: AppColors.f9f9f9,
                                            shape: BoxShape.circle),
                                        alignment: Alignment.center,
                                        child: Assets.icons.convertInvoice.svg(
                                            /*color: AppColors().dynamicThemeColor,*/
                                            height: 20,
                                            width: 20),
                                      ),
                                    ),
                                    Gap(30.w),
                                    Text(
                                      'Convert to Invoice',
                                      style: TextStyles.semiBold(20.sp),
                                    )
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                      (widget.type == Types.estimate)
                          ? GestureDetector(
                              onTap: () async {
                                Get.back();
                                Get.toNamed(
                                  Routes.CREATE_PURCHASE_RECORD_PAGE,
                                  arguments: [widget.estimateData, true],
                                );
                                Future.delayed(
                                    const Duration(milliseconds: 500), () {
                                  Get.to(
                                    () => PurchaseRecordCreateView(
                                      estimateData: widget.estimateData,
                                      convertFromEstimate: true,
                                    ),
                                  );
                                });
                              },
                              child: Container(
                                height: 50,
                                width: Get.width,
                                color: AppColors.transparent,
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Container(
                                        height: 42,
                                        width: 42,
                                        decoration: const BoxDecoration(
                                            color: AppColors.f9f9f9,
                                            shape: BoxShape.circle),
                                        alignment: Alignment.center,
                                        child: Assets.icons.convertPurchase.svg(
                                            /*color: AppColors().dynamicThemeColor,*/
                                            height: 20,
                                            width: 20),
                                      ),
                                    ),
                                    Gap(30.w),
                                    Text(
                                      'Convert to Purchase Order',
                                      style: TextStyles.semiBold(20.sp),
                                    )
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                      GestureDetector(
                        onTap: () {
                          /// ===== NEEL =====
                          if (appController.isUserGuest) {
                            showGuestAlertDailoge();
                          } else if (StorageService
                                  .getWithoutIAPUsingFeatureCount() <
                              appController.withoutIAPUsingFeatureCount) {
                            String? templateUrl =
                                widget.invoiceData?.invoiceUrl ??
                                    widget.estimateData?.estimateUrl ??
                                    widget.deliveryNoteData?.deliveryNoteUrl;
                            Get.back();
                            if (templateUrl != null) {
                              FileStoreLocalStorageUtils.openDownloadedFile(
                                  context, templateUrl, pl);
                              appController
                                  .updateUserWithoutUsingIAPFeatureCount();
                            } else {
                              appController.showToast('Template URL not found');
                            }
                          } else if (isFree) {
                            String? templateUrl =
                                widget.invoiceData?.invoiceUrl ??
                                    widget.estimateData?.estimateUrl ??
                                    widget.deliveryNoteData?.deliveryNoteUrl;
                            Get.back();
                            if (templateUrl != null) {
                              FileStoreLocalStorageUtils.openDownloadedFile(
                                  context, templateUrl, pl);
                            } else {
                              appController.showToast('Template URL not found');
                            }
                          } else {
                            if (subActive ?? false) {
                              String? templateUrl =
                                  widget.invoiceData?.invoiceUrl ??
                                      widget.estimateData?.estimateUrl ??
                                      widget.deliveryNoteData?.deliveryNoteUrl;
                              Get.back();
                              if (templateUrl != null) {
                                FileStoreLocalStorageUtils.openDownloadedFile(
                                    context, templateUrl, pl);
                              } else {
                                appController
                                    .showToast('Template URL not found');
                              }
                            } else {
                              Get.back();
                              Get.to(() => const SendInvoiceIapScreen(
                                    page: 'Preview',
                                  ));
                            }
                          }

                          /// ===== ORIGINAL =====
                          // Get.back();
                          // FileStoreLocalStorageUtils.openDownloadedFile(
                          //     context, data.templateUrl, pl);
                        },
                        child: Container(
                          height: 50,
                          width: Get.width,
                          color: AppColors.transparent,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  height: 42,
                                  width: 42,
                                  decoration: const BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      shape: BoxShape.circle),
                                  alignment: Alignment.center,
                                  child: Assets.icons.visibleGreen.svg(
                                      /*color: AppColors().dynamicThemeColor,*/
                                      height: 18,
                                      width: 18),
                                ),
                              ),
                              Gap(30.w),
                              Text(
                                'Open in...',
                                style: TextStyles.semiBold(20.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          /// ===== NEEL =====
                          if (appController.isUserGuest) {
                            showGuestAlertDailoge();
                          } else if (StorageService
                                  .getWithoutIAPUsingFeatureCount() <
                              appController.withoutIAPUsingFeatureCount) {
                            String? templateUrl =
                                widget.invoiceData?.invoiceUrl ??
                                    widget.estimateData?.estimateUrl ??
                                    widget.deliveryNoteData?.deliveryNoteUrl;
                            Get.back();
                            if (appController.isUserGuest) {
                              showGuestAlertDailoge();
                            } else if (templateUrl != null) {
                              await FileStoreLocalStorageUtils.shareReport(
                                  context, templateUrl, pl, 'Share');
                              appController
                                  .updateUserWithoutUsingIAPFeatureCount();
                            } else {
                              appController.showToast('Template URL not found');
                            }
                          } else if (isFree) {
                            String? templateUrl =
                                widget.invoiceData?.invoiceUrl ??
                                    widget.estimateData?.estimateUrl ??
                                    widget.deliveryNoteData?.deliveryNoteUrl;
                            Get.back();
                            if (appController.isUserGuest) {
                              showGuestAlertDailoge();
                            } else if (templateUrl != null) {
                              await FileStoreLocalStorageUtils.shareReport(
                                  context, templateUrl, pl, 'Share');
                            } else {
                              appController.showToast('Template URL not found');
                            }
                          } else {
                            if (subActive ?? false) {
                              String? templateUrl =
                                  widget.invoiceData?.invoiceUrl ??
                                      widget.estimateData?.estimateUrl ??
                                      widget.deliveryNoteData?.deliveryNoteUrl;
                              Get.back();
                              if (templateUrl != null) {
                                await FileStoreLocalStorageUtils.shareReport(
                                    context, templateUrl, pl, 'Share');
                              } else {
                                appController
                                    .showToast('Template URL not found');
                              }
                            } else {
                              Get.back();
                              Get.to(() => const SendInvoiceIapScreen(
                                    page: 'Send',
                                  ));
                            }
                          }

                          /// ===== ORIGINAL =====
                          // Get.back();
                          // if (data.templateUrl == null) {
                          //   showSnackBar(
                          //     title: 'Share',
                          //     message: 'Template URL not found',
                          //   );
                          // } else {
                          //   await FileStoreLocalStorageUtils.shareReport(
                          //       context, data.templateUrl!, pl, 'Share');
                          // }
                        },
                        child: Container(
                          height: 50,
                          width: Get.width,
                          color: AppColors.transparent,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  height: 42,
                                  width: 42,
                                  decoration: const BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      shape: BoxShape.circle),
                                  alignment: Alignment.center,
                                  child: Assets.icons.share.svg(
                                      /*color: AppColors().dynamicThemeColor,*/
                                      height: 16,
                                      width: 16),
                                ),
                              ),
                              Gap(30.w),
                              Text(
                                'Share',
                                style: TextStyles.semiBold(20.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                      /*if (type == Types.invoice)
                        GestureDetector(
                          onTap: () {
                            if (isAllData) {
                              Get.back();
                              // Get.back();
                            }
                            Get.back();
                            Get.toNamed(Routes.CREATE_INVOICE_PAGE,
                                arguments: [data, false, 'Received Payment']);
                          },
                          child: Container(
                            height: 50,
                            width: Get.width,
                            color: AppColors.transparent,
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Container(
                                    height: 42,
                                    width: 42,
                                    decoration: const BoxDecoration(
                                        color: AppColors.f9f9f9,
                                        shape: BoxShape.circle),
                                    alignment: Alignment.center,
                                    child: Assets.icons.checkFill
                                        .svg(height: 20, width: 20),
                                  ),
                                ),
                                Gap(30.w),
                                Text(
                                  'Already paid Amount',
                                  style: TextStyles.semiBold(20.sp),
                                )
                              ],
                            ),
                          ),
                        ),*/
                      GestureDetector(
                        onTap: () {
                          /// ===== NEEL =====
                          if (appController.isUserGuest) {
                            showGuestAlertDailoge();
                          } else if (StorageService
                                  .getWithoutIAPUsingFeatureCount() <=
                              appController.withoutIAPUsingFeatureCount) {
                            String? templateUrl =
                                widget.invoiceData?.invoiceUrl ??
                                    widget.estimateData?.estimateUrl ??
                                    widget.deliveryNoteData?.deliveryNoteUrl;
                            Get.back();
                            if (templateUrl != null) {
                              FileStoreLocalStorageUtils.openDownloadedFile(
                                  context, templateUrl, pl);
                            } else {
                              appController.showToast('Template URL not found');
                            }
                          } else if (isFree) {
                            String? templateUrl =
                                widget.invoiceData?.invoiceUrl ??
                                    widget.estimateData?.estimateUrl ??
                                    widget.deliveryNoteData?.deliveryNoteUrl;
                            Get.back();
                            if (templateUrl != null) {
                              FileStoreLocalStorageUtils.openDownloadedFile(
                                  context, templateUrl, pl);
                            } else {
                              appController.showToast('Template URL not found');
                            }
                          } else {
                            if (subActive ?? false) {
                              String? templateUrl =
                                  widget.invoiceData?.invoiceUrl ??
                                      widget.estimateData?.estimateUrl ??
                                      widget.deliveryNoteData?.deliveryNoteUrl;
                              Get.back();
                              if (templateUrl != null) {
                                FileStoreLocalStorageUtils.openDownloadedFile(
                                    context, templateUrl, pl);
                              } else {
                                appController
                                    .showToast('Template URL not found');
                              }
                            } else {
                              Get.back();
                              Get.to(() => const SendInvoiceIapScreen(
                                    page: 'Download',
                                  ));
                            }
                          }

                          /// ===== ORIGINAL =====
                          // Get.back();
                          // FileStoreLocalStorageUtils.openDownloadedFile(
                          //     context, data.templateUrl, pl);
                        },
                        child: Container(
                          height: 50,
                          width: Get.width,
                          color: AppColors.transparent,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  height: 42,
                                  width: 42,
                                  decoration: const BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      shape: BoxShape.circle),
                                  alignment: Alignment.center,
                                  child: Assets.icons.download.svg(
                                      /*color: AppColors().dynamicThemeColor,*/
                                      height: 16,
                                      width: 16),
                                ),
                              ),
                              Gap(30.w),
                              Text(
                                'Download',
                                style: TextStyles.semiBold(20.sp),
                              )
                            ],
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: () async {
                          /// ===== NEEL =====
                          Get.back();

                          /// UPDATE INVOICE STATUS (PAID-UNPAID)
                          if (widget.type == Types.invoice) {
                            if (widget.status != 'OverDue') {
                              await checkDataType(
                                pl,
                                widget.invoiceData,
                                (widget.status == 'Paid') ? 'Unpaid' : 'Paid',
                              );

                              List<ReceivedPayment> receivedPayment = [];
                              receivedPayment.clear();
                              if (widget.invoiceData != null) {
                                if (widget
                                    .invoiceData!.partialPayments!.isEmpty) {
                                  receivedPayment.add(ReceivedPayment(
                                      additionalNote: '',
                                      amount: widget.invoiceData?.dueAmount,
                                      date: DateTime.now(),
                                      paymentMethod: 'cash',
                                      transactionId: ''));
                                } else {
                                  for (var element
                                      in widget.invoiceData!.partialPayments!) {
                                    receivedPayment.add(ReceivedPayment(
                                        additionalNote: element.additionalNote,
                                        amount: element.amount,
                                        date: element.date,
                                        paymentMethod: element.paymentMethod,
                                        transactionId: element.transactionId));
                                  }
                                  receivedPayment.add(ReceivedPayment(
                                      additionalNote: '',
                                      amount: widget.invoiceData?.dueAmount,
                                      date: DateTime.now(),
                                      paymentMethod: 'cash',
                                      transactionId: ''));
                                }
                              }

                              await homePageController.updateInvoiceStatus(
                                pl,
                                invoiceID: widget.invoiceData?.id ?? '',
                                status: (widget.status == 'Paid')
                                    ? 'Unpaid'
                                    : 'Paid',
                                isAllData: widget.isAllData,
                                pdfFile: pdfFile?.path,
                                partialPayments: (widget.status == 'Paid')
                                    ? '[]'
                                    : jsonEncode(receivedPayment),
                              );
                            }
                          }

                          /// UPDATE ESTIMATE STATUS (CHECKED-UNCHECKED)
                          if (widget.type == Types.estimate) {
                            await homePageController.updateEstimateStatus(
                              pl,
                              estimateID: widget.estimateData?.id ?? '',
                              status: (widget.estimateData?.estimateStatus
                                          ?.toLowerCase() ==
                                      'checked')
                                  ? 'Unchecked'
                                  : 'Checked',
                              clientId: widget.estimateData?.client?.id ?? '',
                              isAllData: widget.isAllData,
                            );
                          }

                          /// UPDATE DELIVERY-NOTE STATUS (DELIVERED-UNDELIVERED)
                          if (widget.type == Types.deliveryNote) {
                            await homePageController.updateDeliveryNoteStatus(
                              pl,
                              deliveryNoteID: widget.deliveryNoteData?.id ?? '',
                              status: (widget.deliveryNoteData?.deliveryStatus
                                          ?.toLowerCase() ==
                                      'delivered')
                                  ? 'Not Delivered'
                                  : 'Delivered',
                              isAlldata: widget.isAllData,
                            );
                          }
                        },
                        child: Container(
                          height: 50,
                          width: Get.width,
                          color: AppColors.transparent,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  height: 42,
                                  width: 42,
                                  decoration: const BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      shape: BoxShape.circle),
                                  alignment: Alignment.center,
                                  child: Assets.icons.unpaid.svg(
                                    /*color: AppColors().dynamicThemeColor,*/
                                    height: 22,
                                    width: 22,
                                  ),
                                ),
                              ),
                              Gap(30.w),
                              Text(
                                (widget.type == Types.invoice)
                                    ? (widget.status == 'Paid')
                                        ? 'Mark Unpaid'
                                        : 'Mark Paid'
                                    : (widget.type == Types.estimate)
                                        ? (widget.estimateData?.estimateStatus
                                                    ?.toLowerCase() ==
                                                'checked')
                                            ? 'Mark Unchecked'
                                            : 'Mark Checked'
                                        : (widget.type == Types.deliveryNote)
                                            ? (widget.deliveryNoteData
                                                        ?.deliveryStatus
                                                        ?.toLowerCase() ==
                                                    'delivered')
                                                ? 'Mark Not Delivered'
                                                : 'Mark delivered'
                                            : '',
                                style: TextStyles.semiBold(20.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                          Get.bottomSheet(
                            CommonDeleteWarningBottomSheet(
                              onClose: () {
                                Get.back();
                              },
                              onCancel: () {
                                Get.back();
                              },
                              onDelete: () async {
                                Get.back();
                                if (widget.type == Types.invoice) {
                                  await homePageController.deleteInvoice(
                                    pl,
                                    invoiceId: widget.invoiceData?.id,
                                    isAllData: widget.isAllData,
                                  );
                                } else if (widget.type == Types.estimate) {
                                  await homePageController.deleteEstimate(
                                    pl,
                                    estimateId: widget.estimateData?.id,
                                    isAllData: widget.isAllData,
                                  );
                                } else if (widget.type == Types.deliveryNote) {
                                  await homePageController.deleteDeliveryNote(
                                    pl,
                                    deliveryNoteId: widget.deliveryNoteData?.id,
                                    isAllData: widget.isAllData,
                                  );
                                }
                              },
                            ),
                          );
                        },
                        child: Container(
                          height: 50,
                          width: Get.width,
                          color: AppColors.transparent,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  height: 42,
                                  width: 42,
                                  decoration: const BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      shape: BoxShape.circle),
                                  alignment: Alignment.center,
                                  child: Assets.icons.deleteGreen.svg(
                                    /*color: AppColors().dynamicThemeColor,*/
                                    height: 20,
                                    width: 20,
                                  ),
                                ),
                              ),
                              Gap(30.w),
                              Text(
                                'Delete',
                                style: TextStyles.semiBold(20.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                      // GestureDetector(
                      //   child: Container(
                      //     height: 50,
                      //     width: Get.width,
                      //     color: AppColors.transparent,
                      //     alignment: Alignment.centerLeft,
                      //     child: Row(
                      //       children: [
                      //         Align(
                      //           alignment: Alignment.centerLeft,
                      //           child: Container(
                      //             height: 42,
                      //             width: 42,
                      //             decoration: const BoxDecoration(color: AppColors.f9f9f9, shape: BoxShape.circle),
                      //             alignment: Alignment.center,
                      //             child: Assets.icons.print.svg(
                      //               color: AppColors().dynamicThemeColor,
                      //               height: 18,
                      //               width: 18,
                      //             ),
                      //           ),
                      //         ),
                      //         Gap(30.w),
                      //         Text(
                      //           'Print',
                      //           style: TextStyles.semiBold(20.sp),
                      //         )
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      GestureDetector(
                        onTap: () async {
                          Get.back();
                          if (widget.type == Types.invoice) {
                            homePageController
                                .onPressedDuplicateGenerateInvoice(
                              pl,
                              invoiceData: widget.invoiceData,
                              isAllData: widget.isAllData,
                            );
                          } else if (widget.type == Types.estimate) {
                            await homePageController
                                .onPressedDuplicateGenerateEstimate(
                              pl,
                              estimateData: widget.estimateData,
                              isAllData: widget.isAllData,
                            );
                          } else if (widget.type == Types.deliveryNote) {
                            homePageController
                                .onPressedDuplicateGenerateDeliveryNote(pl,
                                    deliveryData: widget.data,
                                    isAllData: widget.isAllData);
                          } else if (widget.type == Types.posBills) {
                            homePageController
                                .onPressedDuplicateGenerateExpense(pl,
                                    expenseData: widget.data);
                          }
                        },
                        child: Container(
                          height: 50,
                          width: Get.width,
                          color: AppColors.transparent,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  height: 42,
                                  width: 42,
                                  decoration: const BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      shape: BoxShape.circle),
                                  alignment: Alignment.center,
                                  child: Assets.icons.duplicate.svg(
                                    /*color: AppColors().dynamicThemeColor,*/
                                    height: 18,
                                    width: 18,
                                  ),
                                ),
                              ),
                              Gap(30.w),
                              Text(
                                'Duplicate',
                                style: TextStyles.semiBold(20.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : GestureDetector(
                    onTap: () async {
                      Get.back();
                      Get.bottomSheet(
                        CommonDeleteWarningBottomSheet(
                          onClose: () {
                            Get.back();
                          },
                          onCancel: () {
                            Get.back();
                          },
                          onDelete: () async {
                            Get.back();
                            if (widget.type == Types.invoice) {
                              homePageController.deleteDraftInvoice(pl,
                                  invoiceId: widget.invoiceData?.id ?? '');
                            }
                            if (widget.type == Types.estimate) {
                              homePageController.deleteDraftEstimate(pl,
                                  estimateId: widget.estimateData?.id ?? '');
                            }
                            if (widget.type == Types.deliveryNote) {
                              homePageController.deleteDraftDeliveryNote(pl,
                                  deliveryNoteId:
                                      widget.deliveryNoteData?.id ?? '');
                            }
                          },
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      width: Get.width,
                      color: AppColors.transparent,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              height: 42,
                              width: 42,
                              decoration: const BoxDecoration(
                                  color: AppColors.f9f9f9,
                                  shape: BoxShape.circle),
                              alignment: Alignment.center,
                              child: Assets.icons.deleteGreen.svg(
                                /*color: AppColors().dynamicThemeColor,*/
                                height: 20,
                                width: 20,
                              ),
                            ),
                          ),
                          Gap(30.w),
                          Text(
                            'Delete',
                            style: TextStyles.semiBold(20.sp),
                          )
                        ],
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
