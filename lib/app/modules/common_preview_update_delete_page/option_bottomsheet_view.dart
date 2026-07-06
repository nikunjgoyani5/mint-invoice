import 'dart:convert';

import '../../data/models/all_clients_of_business_response_model.dart';
import '../../data/models/all_product_reaponse.dart';
import '../../data/models/all_service_response_model.dart';
import '../../data/models/delivery_note_model.dart';
import '../../data/models/estimate_list_response_model.dart';
import '../../data/models/invoice_list_response_model.dart' as dis;
import '../../data/models/invoice_list_response_model.dart';
import '../../data/models/pdf_model.dart';

import '../../../exports.dart';
import '../../../main.dart';
import '../../data/models/payment_method_details_response_model.dart';
import '../../data/models/request/add_invoice_request)model.dart';
import '../../data/repositories/delivery_note_repository.dart';
import '../../data/repositories/estimate_repository.dart';
import '../../data/repositories/invoice_repository.dart';
import '../../data/repositories/payment_out_repository.dart';
import '../../data/repositories/purchase_list_repository.dart';
import '../../data/repositories/purchase_record_repository.dart';
import '../../data/repositories/purchase_return_repository.dart';
import '../../data/repositories/sales_return_repository.dart';
import '../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../theme/common_widget/guest_alert_dailoge.dart';
import '../../utils/file_store_local_storage_utils.dart';
import '../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../home_page/controllers/home_page_controller.dart';
import '../payment_out/controllers/payment_out_controller.dart';
import '../purchase_list_page/controllers/purchase_list_page_controller.dart';
import '../purchase_return_page/controllers/purchase_return_page_controller.dart';
import '../sales_return_page/controllers/sales_return_page_controller.dart';

// ignore: must_be_immutable
class OptionBottomsheetView extends StatefulWidget {
  final String? pageType;
  final String? status;
  var typesData;

  OptionBottomsheetView({
    super.key,
    this.pageType,
    this.status,
    this.typesData,
  });

  @override
  State<OptionBottomsheetView> createState() => _OptionBottomsheetViewState();
}

class _OptionBottomsheetViewState extends State<OptionBottomsheetView> {
  HomePageController homePageController = Get.find();
  late CreatePurchaseRecordPageController purchaseRecordPageController;
  late PurchaseListPageController purchaseListPageController;
  late PurchaseReturnPageController purchaseReturnPageController;
  late PaymentOutController paymentOutPageController;
  late SalesReturnPageController salesReturnPageController;

  String? templeteUrl;

  @override
  void initState() {
    super.initState();
    if (widget.pageType == 'Purchase') {
      purchaseRecordPageController =
          Get.find<CreatePurchaseRecordPageController>();
      templeteUrl = widget.typesData.purchaseOrderUrl;
    } else if (widget.pageType == 'Purchase Return') {
      purchaseReturnPageController = Get.find<PurchaseReturnPageController>();
      templeteUrl = widget.typesData.purchaseReturnUrl;
    } else if (widget.pageType?.toLowerCase() == 'sales return') {
      salesReturnPageController = Get.find<SalesReturnPageController>();
      templeteUrl = widget.typesData.templateUrl;
    } else if (widget.pageType == 'Invoice') {
      templeteUrl = widget.typesData.invoiceUrl;
    } else if (widget.pageType == 'Estimate') {
      templeteUrl = widget.typesData.estimateUrl;
    } else if (widget.pageType == 'Delivery') {
      templeteUrl = widget.typesData.deliveryNoteUrl;
    }
  }

  ///generate paid template file
  File? pdfFile;
  InvoiceData invoiceData = InvoiceData();
  EstimateData estimateData = EstimateData();
  DeliveryNoteData deliveryNoteData = DeliveryNoteData();
  List<AllPaymentMethods> allMethodsList = [];

  Future setInvoiceData(ProgressLoader pl, String status) async {
    log('$invoiceData');
    // pl.show();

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
    // await pl.hide();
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
            (widget.status?.toLowerCase() != 'draft')
                ? Column(
                    children: [
                      GestureDetector(
                        onTap: () async {
                          Get.back();
                          if (appController.isUserGuest) {
                            showGuestAlertDailoge();
                          } else if (StorageService
                                  .getWithoutIAPUsingFeatureCount() <
                              appController.withoutIAPUsingFeatureCount) {
                            FileStoreLocalStorageUtils.openDownloadedFile(
                                context, templeteUrl ?? '', pl);
                            appController
                                .updateUserWithoutUsingIAPFeatureCount();
                          } else if (isFree) {
                            FileStoreLocalStorageUtils.openDownloadedFile(
                                context, templeteUrl ?? '', pl);
                          } else {
                            if (subActive ?? false) {
                              FileStoreLocalStorageUtils.openDownloadedFile(
                                  context, templeteUrl ?? '', pl);
                            } else {
                              if (appController.iapScreenIndex == 0) {
                                Get.toNamed(
                                  Routes.SUBSCRIPTION_PAGE,
                                );
                              } else if (appController.iapScreenIndex == 1) {
                                await Get.toNamed(Routes.NEW_IAP_SCREEN);
                              } else if (appController.iapScreenIndex == 2) {
                                Get.toNamed(Routes.SECOUND_IAP_SCREEN);
                              } else if (appController.iapScreenIndex == 3) {
                                Get.toNamed(Routes.THIRD_IAP_SCREEN);
                              } else if (appController.iapScreenIndex == 4) {
                                Get.toNamed(Routes.FORTH_IAP_SCREEN);
                              } else {
                                Get.toNamed(Routes.THIRD_IAP_SCREEN);
                              }
                            }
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
                                  child: Assets.icons.visible.svg(
                                      color: AppColors().dynamicThemeColor,
                                      height: 20,
                                      width: 20),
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
                          Get.back();
                          if (widget.pageType == 'Invoice') {
                            await pl.show();

                            await checkDataType(
                              pl,
                              widget.typesData,
                              (widget.status == 'Paid') ? 'Unpaid' : 'Paid',
                            );
                            List<ReceivedPayment> receivedPayment = [];
                            receivedPayment.clear();
                            if (widget.typesData != null) {
                              if (widget.typesData!.partialPayments!.isEmpty) {
                                receivedPayment.add(ReceivedPayment(
                                    additionalNote: '',
                                    amount: widget.typesData?.dueAmount,
                                    date: DateTime.now(),
                                    paymentMethod: 'cash',
                                    transactionId: ''));
                              } else {
                                for (var element
                                    in widget.typesData!.partialPayments!) {
                                  receivedPayment.add(ReceivedPayment(
                                      additionalNote: element.additionalNote,
                                      amount: element.amount,
                                      date: element.date,
                                      paymentMethod: element.paymentMethod,
                                      transactionId: element.transactionId));
                                }
                                receivedPayment.add(ReceivedPayment(
                                    additionalNote: '',
                                    amount: widget.typesData?.dueAmount,
                                    date: DateTime.now(),
                                    paymentMethod: 'cash',
                                    transactionId: ''));
                              }
                            }
                            await InvoiceRepository.updateInvoice(
                                businessDetail:
                                    appController.selectedBusiness?.id,
                                invoiceID: widget.typesData.id,
                                invoiceStatus: (widget.status == 'Paid')
                                    ? 'Unpaid'
                                    : 'Paid',
                                invoiceUrl: pdfFile?.path,
                                partialPayments: (widget.status == 'Paid')
                                    ? '[]'
                                    : jsonEncode(receivedPayment));
                            await appController.getAllBusinessInvoices();
                            appController.update();
                            homePageController.update();
                            await pl.hide();
                            Get.back();
                          }
                          if (widget.pageType == 'Estimate') {
                            await pl.show();
                            await EstimateRepository.updateEstimate(
                              estimateId: widget.typesData.id,
                              data: {
                                'client': widget.typesData.client.id,
                                'business': appController.selectedBusiness!.id,
                                'estimateStatus': (widget.status == 'Checked')
                                    ? 'Unchecked'
                                    : 'Checked',
                              },
                            );
                            await homePageController.getAllBusinessEstimates();
                            await pl.hide();
                            Get.back();
                          }
                          if (widget.pageType == 'Delivery') {
                            await pl.show();
                            await DeliveryNoteRepository.updateDeliveryNote(
                              deliveryNoteId: widget.typesData.id,
                              deliveryStatus: (widget.status == 'Delivered')
                                  ? 'Not Delivered'
                                  : 'Delivered',
                            );
                            await homePageController
                                .getAllBusinessDeliveryNote();
                            Get.back();
                            await pl.hide();
                          }
                          if (widget.pageType == 'Purchase') {
                            await pl.show();
                            await PurchaseRecordRepository.updatePurchaseRecord(
                              id: widget.typesData.id,
                              data: {
                                'status': (widget.status == 'Not Clear')
                                    ? 'Clear'
                                    : 'Not Clear',
                              },
                            );
                            await purchaseRecordPageController
                                .getAllPurchaseRecord();
                            await pl.hide();
                            Get.back();
                          }
                          if (widget.pageType == 'Purchase Return') {
                            await pl.show();
                            await PurchaseReturnRepository.updatePurchaseReturn(
                              purchaseReturnId: widget.typesData.id,
                              data: {
                                'business':
                                    appController.selectedBusiness?.id ?? '',
                                'isPaid':
                                    (widget.status == 'Clear') ? false : true,
                              },
                            );
                            await purchaseReturnPageController
                                .getAllPurchaseReturn();
                            await pl.hide();
                            Get.back();
                          }

                          if (widget.pageType?.toLowerCase() ==
                              'sales return') {
                            await pl.show();
                            await SalesReturnRepository.updateSalesReturn(
                              salesReturnId: widget.typesData.id,
                              data: {
                                'business':
                                    appController.selectedBusiness?.id ?? '',
                                'isPaid':
                                    (widget.status == 'Clear') ? false : true,
                              },
                            );
                            await salesReturnPageController.getAllSalesReturn();
                            await pl.hide();
                            Get.back();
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
                                    color: AppColors().dynamicThemeColor,
                                    height: 22,
                                    width: 22,
                                  ),
                                ),
                              ),
                              Gap(30.w),
                              Text(
                                (widget.pageType == 'Invoice')
                                    ? (widget.status == 'Paid')
                                        ? 'Mark Unpaid'
                                        : 'Mark Paid'
                                    : (widget.pageType == 'Estimate')
                                        ? (widget.status == 'Checked')
                                            ? 'Mark Unchecked'
                                            : 'Mark Checked'
                                        : (widget.pageType == 'Delivery')
                                            ? (widget.status == 'Delivered')
                                                ? 'Mark Not Delivered'
                                                : 'Mark Delivered'
                                            : (widget.pageType == 'Purchase')
                                                ? (widget.status == 'Not Clear')
                                                    ? 'Mark Payment Clear'
                                                    : 'Mark Payment Not Clear'
                                                : (widget.pageType ==
                                                        'Purchase Return')
                                                    ? (widget.status == 'Clear')
                                                        ? 'Mark Payment Not Clear'
                                                        : 'Mark Payment Clear'
                                                    : (widget.pageType
                                                                ?.toLowerCase() ==
                                                            'sales return')
                                                        ? (widget.status ==
                                                                'Clear')
                                                            ? 'Mark Payment Not Clear'
                                                            : 'Mark Payment Clear'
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
                                await pl.show();
                                if (widget.pageType == 'Invoice') {
                                  await InvoiceRepository.deleteInvoice(
                                      invoiceId: widget.typesData.id);
                                  await appController.getAllBusinessInvoices();
                                  appController.update();
                                  homePageController.update();
                                  Get.back();
                                } else if (widget.pageType == 'Estimate') {
                                  await EstimateRepository.deeteEstimate(
                                      estimateId: widget.typesData.id);
                                  await homePageController
                                      .getAllBusinessEstimates();
                                  Get.back();
                                } else if (widget.pageType == 'Delivery') {
                                  await DeliveryNoteRepository
                                      .deleteDeliveryNote(
                                          deliveryNoteId: widget.typesData.id);
                                  await homePageController
                                      .getAllBusinessDeliveryNote();
                                  Get.back();
                                } else if (widget.pageType == 'Purchase List') {
                                  await PurchaseListRepository
                                      .deletePurchaseList(
                                          purchaseListId: widget.typesData.id);
                                  await purchaseListPageController
                                      .getAllPurchaseList();
                                  Get.back();
                                } else if (widget.pageType == 'Payment Out') {
                                  await PaymentOutRepository.deletePaymentOut(
                                      paymentOutId: widget.typesData.id);
                                  await paymentOutPageController
                                      .getAllPaymentOut();
                                  Get.back();
                                } else if (widget.pageType == 'Purchase') {
                                  await PurchaseRecordRepository
                                      .deletePurchaseRecord(
                                          purchaseRecordId:
                                              widget.typesData.id);
                                  await purchaseRecordPageController
                                      .getAllPurchaseRecord();
                                  Get.back();
                                } else if (widget.pageType ==
                                    'Purchase Return') {
                                  await PurchaseReturnRepository
                                      .deletePurchaseReturn(
                                          purchaseReturnId: widget.typesData.id,
                                          pl: pl);
                                  await purchaseReturnPageController
                                      .getAllPurchaseReturn();
                                  Get.back();
                                } else if (widget.pageType?.toLowerCase() ==
                                    'sales return') {
                                  await SalesReturnRepository.deleteSalesReturn(
                                    salesReturnId: widget.typesData.id,
                                  );
                                  await salesReturnPageController
                                      .getAllSalesReturn();
                                  Get.back();
                                }
                                await pl.hide();
                                // Get.back();
                                // Get.back();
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
                                    color: AppColors().dynamicThemeColor,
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
                      GestureDetector(
                        onTap: () {
                          log(widget.pageType.toString());
                          Get.back();
                          log(widget.pageType.toString());
                          if (widget.pageType == 'Invoice') {
                            homePageController
                                .onPressedDuplicateGenerateInvoice(pl,
                                    invoiceData: widget.typesData);
                          } else if (widget.pageType == 'Estimate') {
                            homePageController
                                .onPressedDuplicateGenerateEstimate(pl,
                                    estimateData: widget.typesData);
                          } else if (widget.pageType == 'Delivery') {
                            homePageController
                                .onPressedDuplicateGenerateDeliveryNote(pl,
                                    deliveryData: widget.typesData);
                          } else if (widget.pageType == 'Purchase') {
                            purchaseRecordPageController
                                .createDuplicatePurchaseRecord(pl,
                                    purchaseData: widget.typesData);
                          } else if (widget.pageType == 'Purchase Return') {
                            purchaseReturnPageController
                                .createDuplicatePurchaseReturn(pl,
                                    purchaseReturn: widget.typesData);
                          } else if (widget.pageType?.toLowerCase() ==
                              'sales return') {
                            salesReturnPageController.duplicateSalesReturn(pl,
                                id: widget.typesData.id);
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
                                    color: AppColors().dynamicThemeColor,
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
                            await pl.show();
                            if (widget.pageType == 'Invoice') {
                              await InvoiceRepository.deleteDraftInvoice(
                                  invoiceId: widget.typesData.id);
                              await appController.getAllBusinessInvoices();
                              await pl.hide();
                              appController.update();
                              homePageController.update();
                              Get.back();
                            } else if (widget.pageType == 'Estimate') {
                              await EstimateRepository.deleteDraftEstimate(
                                  estimateId: widget.typesData.id);
                              await homePageController
                                  .getAllBusinessEstimates();
                              await pl.hide();
                              Get.back();
                            } else if (widget.pageType == 'Delivery') {
                              await DeliveryNoteRepository.deleteDeliveryNote(
                                  deliveryNoteId: widget.typesData.id);
                              await homePageController
                                  .getAllBusinessDeliveryNote();
                              Get.back();
                            } else if (widget.pageType == 'Purchase List') {
                              await PurchaseListRepository.deletePurchaseList(
                                  purchaseListId: widget.typesData.id);
                              await purchaseListPageController
                                  .getAllPurchaseList();
                              Get.back();
                            } else if (widget.pageType == 'Payment Out') {
                              await PaymentOutRepository.deletePaymentOut(
                                  paymentOutId: widget.typesData.id);
                              await paymentOutPageController.getAllPaymentOut();
                              Get.back();
                            } else if (widget.pageType == 'Purchase') {
                              await PurchaseRecordRepository
                                  .deleteDraftPurchaseRecord(
                                      purchaseRecordId: widget.typesData.id);
                              await purchaseRecordPageController
                                  .getAllPurchaseRecord();
                              await pl.hide();
                              Get.back();
                            } else if (widget.pageType == 'Purchase Return') {
                              await PurchaseReturnRepository
                                  .deletePurchaseReturn(
                                      purchaseReturnId: widget.typesData.id,
                                      pl: pl);
                              await purchaseReturnPageController
                                  .getAllPurchaseReturn();
                              Get.back();
                            }
                            await pl.hide();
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
                                color: AppColors().dynamicThemeColor,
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
