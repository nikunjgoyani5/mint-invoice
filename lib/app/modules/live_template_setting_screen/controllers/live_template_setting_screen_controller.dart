import 'package:no_screenshot/no_screenshot.dart';

import '../../../../main.dart';
import '../../../data/models/all_purchase_record_model.dart' as purchase;
// ignore: library_prefixes
import '../../../data/models/all_purchase_return_model.dart' as purchaseReturn;
import '../../../data/models/delivery_note_model.dart';
import '../../../data/models/supplier_model.dart';
import '../../../data/repositories/delivery_note_repository.dart';
import '../../../data/repositories/estimate_repository.dart';
import '../../../data/repositories/invoice_repository.dart';
import '../../../data/repositories/purchase_record_repository.dart';
import '../../../data/repositories/purchase_return_repository.dart';
import '../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../purchase_return_page/controllers/purchase_return_page_controller.dart';

import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/estimate_list_response_model.dart';
import '../../../data/models/estimate_list_response_model.dart' as est;
import '../../../data/models/invoice_list_response_model.dart';
import '../../../data/models/invoice_list_response_model.dart' as dis;
import '../../../data/models/payment_method_details_response_model.dart';
import '../../../data/models/pdf_model.dart';
import '../../../../exports.dart';

class LiveTemplateSettingScreenController extends GetxController {
  final count = 0.obs;
  RxInt selectedTemplateIndex =
      int.parse(StorageService.getSelectedTemplateId()).obs;

  bool loader = false;

  List templatesList = [
    'Template_1',
    'Template_2',
    'Template_3',
    'Template_4',
  ];

  File? pdfFile;
  String? invoiceUrl;
  RxBool isSavePdf = false.obs;
  NoScreenshot noScreenshot = NoScreenshot.instance;
  List<AllPaymentMethods> allMethodsList = [];
  InvoiceData invoiceData = InvoiceData();
  EstimateData estimateData = EstimateData();
  DeliveryNoteData deliveryNoteData = DeliveryNoteData();
  purchase.PurchaseData purchaseData = purchase.PurchaseData();
  purchaseReturn.PurchaseReturnData purchaseReturnData =
      purchaseReturn.PurchaseReturnData();

  @override
  onInit() {
    super.onInit();
    if (subActive != true) {
      noScreenshot.screenshotOff();
    } else {
      noScreenshot.screenshotOn();
    }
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

  setInvoiceData(ProgressLoader pl) async {
    log('$invoiceData');
    loader = true;
    update();

    allMethodsList.clear();

    ///janki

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
        branchName: element.branchName,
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
      templateId: selectedTemplateIndex.value,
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
      discountAmount: (invoiceData.discountAndChargeValue?['discountAmount']
                  ?.toString()
                  .isEmpty ??
              true)
          ? double.parse((invoiceData.discountAndChargeValue?['flatAmount']
                      ?.toString()
                      .isEmpty ??
                  true)
              ? '0'
              : invoiceData.discountAndChargeValue!['flatAmount']!.toString())
          : double.parse((invoiceData.discountAndChargeValue?['discountAmount']
                      ?.toString()
                      .isEmpty ??
                  false)
              ? '0'
              : invoiceData.discountAndChargeValue!['discountAmount']
                  .toString()),
      totalTax: double.parse(totalTax.toString()),
      // shippingAmount: shippingAmount,
      amountDue: tempAmountDue,
      taxRate: double.parse(totalTax.toString()),
      paidAmount: invoiceData.invoiceStatus == 'Paid'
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
    loader = false;
    update();
  }

  setEstimateData() async {
    loader = true;
    update();
    allMethodsList.clear();

    ///janki

    List<ServiceData> selectedServices = [];

    List<Product> selectedProducts = [];

    dynamic totalTax = estimateData.discountAndChargeValue?['tax'] != null
        ? '${estimateData.discountAndChargeValue?['tax']}'
        : '0.0';

    for (est.ServiceItem element in estimateData.serviceItems ?? []) {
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

    for (ProductItem element in estimateData.productItems ?? []) {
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
        removeDuplicateBankInfo(estimateData.paymentDetail?.bankTransfer ?? []);
    List<Cheque> selectedchecqe =
        removeDuplicateCheques(estimateData.paymentDetail?.cheque ?? []);
    List<OtherPayment> selectedAnyOtherMethod = removeDuplicateOtherPayments(
        estimateData.paymentDetail?.otherPayments ?? []);

    List<Paypal> selectedPaypalAc =
        removeDuplicatePaypals(estimateData.paymentDetail?.paypal ?? []);

    BusinessClient? client;

    for (BusinessClient element in appController.businessClients) {
      if (element.id == estimateData.client?.id) {
        client = element;
      }
    }

    for (var element in selectedBankInfo) {
      allMethodsList.add(AllPaymentMethods(
        accountHolderName: element.accountHolderName,
        accountNumber: element.accountNumber,
        bankName: element.bankName,
        branchName: element.branchName,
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

    num totalReceivedPayment = 0.0;

    totalReceivedPayment =
        (estimateData.total ?? 0) - (estimateData.dueAmount ?? 0);

    PdfModel pdfModel = PdfModel(
      fromLiveSetting: true,
      templateId: selectedTemplateIndex.value,
      isQtyColumn: true,
      alloverTaxList: List<ProductTax>.from(estimateData
          .discountAndChargeValue?['allTaxList']
          .map((x) => ProductTax.fromJson(x))),
      billType: 'Estimate',
      billfrom: appController.selectedBusiness ?? BusinessInfo(),
      billTo: client ?? BusinessClient(),
      items: selectedProducts,
      services: selectedServices,
      date: estimateData.issueDate ?? DateTime.now(),
      dueDate: estimateData.dueDate ?? DateTime.now().add(7.days),
      number: estimateData.estimateNumber ?? '',
      taxType: 'On Total',
      discountType: 'On Total',
      discountSubType: (estimateData.discountAndChargeValue?['discountAmount']
                  ?.toString()
                  .isEmpty ??
              false)
          ? 'Flat'
          : 'percentage',

      subTotalAmount: double.parse(estimateData.productSubTotal ?? '0') +
          double.parse(estimateData.serviceSubTotal ?? '0'),
      totalAmount: double.parse(estimateData.total?.toString() ?? '0'),
      discountAmount: (estimateData.discountAndChargeValue?['discount']
                  ?.toString()
                  .isEmpty ??
              true)
          ? double.parse((estimateData.discountAndChargeValue?['flatAmount']
                      ?.toString()
                      .isEmpty ??
                  true)
              ? '0'
              : estimateData.discountAndChargeValue!['flatAmount']!.toString())
          : double.parse(
              (estimateData.discountAndChargeValue?['discount']?.toString() ??
                  '0')),
      totalTax: double.parse(totalTax.toString()),
      // shippingAmount: shippingAmount,
      amountDue: estimateData.total ?? 0,
      taxRate: double.parse(totalTax.toString()),
      paidAmount: 0.0,
      totalChargeAmount: estimateData.discountAndChargeValue?['charges'] ?? 0,
      note: estimateData.note ?? '',

      paymentOptions: [],

      allPaymentMethods: allMethodsList,

      signatureImage: estimateData.signatureImage?.signatureImage,
      attachmentImage: null,
    );

    pdfFile = await appController.generate(
      arguments: TemplateArgument(isPreview: false, isInvoice: true),
      pdfModel: pdfModel,
    );
    loader = false;
    update();
  }

  setDeliveryNoteData() async {
    loader = true;
    update();
    //  deliveryNoteSelectedProducts.clear();
    // await setProduct();
    BusinessClient? client;

    for (BusinessClient element in appController.businessClients) {
      if (element.id == deliveryNoteData.client?.id) {
        client = element;
      }
    }

    List<Product> selectedProducts = [];

    for (Item element in deliveryNoteData.productItems ?? []) {
      selectedProducts.add(
        Product(
            id: element.productId,
            title: element.product,
            selectedQuantity: int.parse(element.quantity ?? '0'),
            sellingPrice: double.parse(element.price ?? '0'),
            basePrice: double.parse(element.basePrice ?? '0'),
            discount: element.discount,
            taxes: element.taxes),
      );
    }
    PdfModel pdfModel = PdfModel(
      templateId: selectedTemplateIndex.value,
      isQtyColumn: true,
      billType: 'Delivery Note',
      billfrom: appController.selectedBusiness ?? BusinessInfo(),
      billTo: client ?? BusinessClient(),
      items: selectedProducts,
      date: deliveryNoteData.issueDate ?? DateTime.now(),
      dueDate: deliveryNoteData.deliveryDate ?? DateTime.now().add(7.days),
      number: deliveryNoteData.deliveryNumber ?? '',
      taxType: 'On Total',
      discountType: 'On Total',
      subTotalAmount: double.parse(deliveryNoteData.total ?? '0.0'),
      totalAmount: double.parse(deliveryNoteData.total ?? '0.0'),
      totalChargeAmount: 0,
      isOpen: true,
      discountSubType: '',
      discountAmount: 0,
      totalTax: 0,
      amountDue: 0,
      taxRate: 0,
      hideItemPrice: false,
      hideItem: false,
      note: deliveryNoteData.note ?? '',
      attachmentImage: null,
    );
    pdfFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: pdfModel);
    loader = false;
    update();
  }

  setPurchaseOrderData() async {
    loader = true;
    update();

    SupplierData? supplier;

    for (SupplierData element in appController.businessSupplier) {
      if (element.id == purchaseData.supplier?.id) {
        supplier = element;
      }
    }

    List<Product> selectedProducts = [];
    for (var element in purchaseData.productItems!) {
      selectedProducts.add(
        Product(
          id: element.productId,
          title: element.product,
          selectedQuantity: int.parse(element.quantity ?? '0'),
          purchasePrice: num.parse(element.price?.toString() ?? '0').toInt(),
          purchaseBasePrice:
              num.parse(element.purchaseBasePrice?.toString() ?? '0').toInt(),
          taxes: element.taxes,
          discount: element.discount,
          sellingPrice:
              num.parse(element.sellingPrice?.toString() ?? '0').toInt(),
          basePrice: num.parse(element.basePrice?.toString() ?? '0').toInt(),
          purchaseTax: element.taxes,
        ),
      );
    }

    PdfModel pdfModel = PdfModel(
      templateId: selectedTemplateIndex.value,
      isQtyColumn: true,
      billType: 'Purchase Order',
      billfrom: appController.selectedBusiness ?? BusinessInfo(),
      supplier: supplier ?? SupplierData(),
      items: selectedProducts,
      date: purchaseData.purchaseDate ?? DateTime.now(),
      dueDate: purchaseData.dueDate ?? DateTime.now().add(7.days),
      number: purchaseData.purchaseName ?? '',
      taxType: 'On Total',
      discountType: 'On Total',
      discountSubType: 'Flat',
      subTotalAmount: double.parse(purchaseData.productSubTotal ?? '0.0'),
      totalAmount: double.parse(purchaseData.productSubTotal ?? '0.0'),
      discountAmount: 0,
      totalTax: 0,
      amountDue: double.parse(purchaseData.productSubTotal ?? '0.0'),
      taxRate: 0,
      isOpen: true,
      note: purchaseData.note ?? '',
    );
    pdfFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: pdfModel);
    loader = false;

    update();
  }

  setPurchaseReturnData() async {
    loader = true;
    update();

    SupplierData? supplier;

    for (SupplierData element in appController.businessSupplier) {
      if (element.id == purchaseReturnData.supplier?.id) {
        supplier = element;
      }
    }

    List<Product> purchaseReturnProduct = [];
    for (var element in purchaseReturnData.productItems!) {
      purchaseReturnProduct.add(
        Product(
          id: element.productId,
          title: element.product,
          selectedQuantity: int.parse(element.quantity ?? '0'),
          purchasePrice: num.parse(element.price?.toString() ?? '0').toInt(),
          purchaseBasePrice:
              num.parse(element.purchaseBasePrice?.toString() ?? '0').toInt(),
          taxes: element.taxes,
          discount: element.discount,
          sellingPrice:
              num.parse(element.sellingPrice?.toString() ?? '0').toInt(),
          basePrice: num.parse(element.basePrice?.toString() ?? '0').toInt(),
          purchaseTax: element.taxes,
        ),
      );
    }

    PdfModel pdfModel = PdfModel(
      templateId: selectedTemplateIndex.value,
      isQtyColumn: true,
      billType: 'Purchase Return',
      billfrom: appController.selectedBusiness ?? BusinessInfo(),
      supplier: supplier ?? SupplierData(),
      items: purchaseReturnProduct,
      date: purchaseReturnData.purchaseReturnDate ?? DateTime.now(),
      dueDate: purchaseReturnData.dueDate ?? DateTime.now().add(7.days),
      number: purchaseReturnData.purchaseReturnNumber ?? '',
      taxType: 'On Total',
      discountType: 'On Total',
      discountSubType: 'Flat',
      subTotalAmount: double.parse(purchaseReturnData.productSubTotal ?? '0.0'),
      totalAmount: double.parse(purchaseReturnData.productSubTotal ?? '0.0'),
      discountAmount: 0,
      totalTax: 0,
      amountDue: double.parse(purchaseReturnData.productSubTotal ?? '0.0'),
      taxRate: 0,
      isOpen: true,
      note: purchaseReturnData.note ?? '',
    );
    pdfFile = await appController.generate(
        arguments: TemplateArgument(isPreview: false, isInvoice: false),
        pdfModel: pdfModel);
    loader = false;
    update();
  }

  checkDataType(ProgressLoader pl, dynamic receivedData) {
    if (receivedData is InvoiceData) {
      invoiceData = receivedData;
      setInvoiceData(pl);
    } else if (receivedData is EstimateData) {
      estimateData = receivedData;
      setEstimateData();
    } else if (receivedData is DeliveryNoteData) {
      deliveryNoteData = receivedData;
      setDeliveryNoteData();
    } else if (receivedData is purchase.PurchaseData) {
      purchaseData = receivedData;
      setPurchaseOrderData();
    } else if (receivedData is purchaseReturn.PurchaseReturnData) {
      purchaseReturnData = receivedData;
      setPurchaseReturnData();
    } else {}
  }

  Future<void> onTapSaveButton(
      ProgressLoader pl, dynamic receivedData, BuildContext context) async {
    HomePageController homePageController = Get.find();
    try {
      if (receivedData is InvoiceData) {
        await pl.show();
        Response? res = await InvoiceRepository.updateInvoice(
          invoiceUrl: pdfFile?.path,
          invoiceID: invoiceData.id ?? '',
        );
        if (res?.data['data'] != null) {
          if (res?.data['data']['InvoiceUrl'] != null &&
              res?.data['data']['InvoiceUrl'] != '') {
            invoiceUrl = res?.data['data']['InvoiceUrl'];
            update();
          }
        }
        await appController.getAllBusinessInvoices();
        appController.update();
        await pl.hide();
      } else if (receivedData is EstimateData) {
        await pl.show();
        Stream<List<int>>? stream;
        int? length;
        if (pdfFile?.path != null) {
          File file = File(pdfFile!.path);
          stream = file.openRead();
          length = await file.length();
        }
        Response? res = await EstimateRepository.updateEstimate(
          estimateId: estimateData.id ?? '',
          data: {
            'estimateUrl': MultipartFile(stream!, length!,
                filename: 'estimate.pdf',
                contentType: DioMediaType.parse('application/pdf')),
          },
        );

        if (res?.data['data'] != null) {
          if (res?.data['data']['estimateUrl'] != null &&
              res?.data['data']['estimateUrl'] != '') {
            invoiceUrl = res?.data['data']['estimateUrl'];
            update();
          }
        }

        await homePageController.getAllBusinessEstimates();
        await pl.hide();
      } else if (receivedData is DeliveryNoteData) {
        await pl.show();
        Response? res = await DeliveryNoteRepository.updateDeliveryNote(
            deliveryNoteId: deliveryNoteData.id ?? '',
            deliveryUrl: pdfFile?.path);
        if (res?.data != null) {
          if (res?.data['data']['deliveryNoteUrl'] != null &&
              res?.data['data']['deliveryNoteUrl'] != '') {
            invoiceUrl = res?.data['data']['deliveryNoteUrl'];
            update();
          }
        }
        await homePageController.getAllBusinessDeliveryNote();
        await pl.hide();
      } else if (receivedData is purchase.PurchaseData) {
        CreatePurchaseRecordPageController purchaseRecordPageController =
            Get.find();
        await pl.show();
        Stream<List<int>>? stream;
        int? length;
        if (pdfFile?.path != null) {
          File file = File(pdfFile!.path);
          stream = file.openRead();
          length = await file.length();
        }
        Response? res = await PurchaseRecordRepository.updatePurchaseRecord(
          id: purchaseData.id ?? '',
          data: {
            'purchaseOrderUrl': MultipartFile(stream!, length!,
                filename: 'purchaseOrder.pdf',
                contentType: DioMediaType.parse('application/pdf')),
          },
        );
        if (res?.data != null) {
          if (res?.data['data']['purchaseOrderUrl'] != null &&
              res?.data['data']['purchaseOrderUrl'] != '') {
            invoiceUrl = res?.data['data']['purchaseOrderUrl'];
            update();
          }
        }
        await purchaseRecordPageController.getAllPurchaseRecord();
        await pl.hide();
      } else if (receivedData is purchaseReturn.PurchaseReturnData) {
        PurchaseReturnPageController purchaseReturnPageController = Get.find();
        await pl.show();
        Stream<List<int>>? stream;
        int? length;
        if (pdfFile?.path != null) {
          File file = File(pdfFile!.path);
          stream = file.openRead();
          length = await file.length();
        }
        Response? res = await PurchaseReturnRepository.updatePurchaseReturn(
          purchaseReturnId: purchaseReturnData.id ?? '',
          data: {
            'purchaseReturnUrl': MultipartFile(stream!, length!,
                filename: 'purchaseReturn.pdf',
                contentType: DioMediaType.parse('application/pdf')),
          },
        );
        if (res?.data != null) {
          if (res?.data['data']['purchaseReturnUrl'] != null &&
              res?.data['data']['purchaseReturnUrl'] != '') {
            invoiceUrl = res?.data['data']['purchaseReturnUrl'];
            update();
          }
        }
        await purchaseReturnPageController.getAllPurchaseReturn();
        await pl.hide();
      } else {}
    } catch (e) {
      await pl.hide();
      log('error :- $e');
    }
    try {
      Navigator.pop(context, {
        'file': pdfFile,
        'id': selectedTemplateIndex.value,
        'url': invoiceUrl
      });
    } catch (e) {
      log('error :- $e');
    }
  }

  void increment() => count.value++;
}
