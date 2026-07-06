import 'all_clients_of_business_response_model.dart';

import 'all_business_info_response_model.dart';
import 'all_product_reaponse.dart';
import 'all_service_response_model.dart';
import 'all_type_invoice_data_model.dart';
import 'payment_method_details_response_model.dart';
import 'supplier_model.dart';

class PdfModel {
  final String billType;
  final String? note;
  final BusinessInfo billfrom;
  final BusinessClient? billTo;
  final SupplierData? supplier;
  final List<Product> items;
  final List<ServiceData>? services;
  final List? attachments;
  final DateTime date;
  final DateTime dueDate;
  final String number;
  final String taxType;
  final String discountType;
  final String discountSubType;
  final bool? customerSignature;
  final bool? mySignature;
  final String? signatureImage;
  final String? attachmentImage;
  final bool? fullyPaid;
  final bool? inclusive;
  final DateTime? paidDate;
  final double paidAmount;
  final num totalChargeAmount;
  final double subTotalAmount;
  final double totalAmount;
  final double discountAmount;
  final double totalTax;
  final double? shippingAmount;
  final num amountDue;
  final double taxRate;
  final bool? isOpen;
  final List<PaymentDetail>? paymentOptions;
  final List<AllPaymentMethods>? allPaymentMethods;
  List<ProductTax>? alloverTaxList;

  final bool hideItem;
  final bool hideItemPrice;
  final bool isQtyColumn;
  final int? templateId;
  final bool? fromLiveSetting;

  PdfModel(   {
    required this.billType,
    this.note,
    required this.billfrom,
    this.billTo,
    this.supplier,
    required this.items,
    this.services,
    this.attachments,
    required this.date,
    required this.dueDate,
    required this.number,
    required this.taxType,
    required this.discountType,
    required this.discountSubType,
    this.customerSignature,
    this.mySignature,
    this.signatureImage,
    this.fullyPaid,
    this.inclusive,
    this.paidDate,
    this.paidAmount = 0.0,
    this.totalChargeAmount = 0.0,
    required this.subTotalAmount,
    required this.totalAmount,
    required this.discountAmount,
    required this.totalTax,
    this.shippingAmount,
    required this.amountDue,
    required this.taxRate,
    this.isOpen,
    this.paymentOptions,
    this.hideItemPrice = false,
    this.isQtyColumn= true ,
    this.hideItem = false,
    this.allPaymentMethods,
    this.attachmentImage,
    this.alloverTaxList,
    this.templateId,
    this.fromLiveSetting = false,
  });
}
