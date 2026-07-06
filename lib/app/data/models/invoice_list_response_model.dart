// To parse this JSON data, do
//
//     final invoicesModel = invoicesModelFromJson(jsonString);

import 'dart:convert';

import 'all_product_reaponse.dart';

import '../../../exports.dart';
import 'payment_method_details_response_model.dart';

InvoicesModel invoicesModelFromJson(String str) =>
    InvoicesModel.fromJson(json.decode(str));

String invoicesModelToJson(InvoicesModel data) => json.encode(data.toJson());

class InvoicesModel {
  bool? status;
  String? message;
  List<InvoiceData>? data;

  InvoicesModel({
    this.status,
    this.message,
    this.data,
  });

  factory InvoicesModel.fromJson(Map<String, dynamic> json) => InvoicesModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<InvoiceData>.from(
                json['data']!.map((x) => InvoiceData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class InvoiceData {
  bool? isSelectedCashPaymentMethod;
  String? id;
  // String? businessDetail;
  PaymentDetail? paymentDetail;
  String? invoiceNumber;
  Client? client;
  List<ProductItem>? productItems;
  String? productSubTotal;
  String? serviceSubTotal;
  String? invoiceStatus;
  List<ServiceItem>? serviceItems;
  num? subtotal;
  String? discountType;
  Map<String, dynamic>? discountAndChargeValue;
  num? total;
  List<PartialPayment>? partialPayments;
  num? dueAmount;
  String? attachmentImage;
  SignatureImage? signatureImage;
  String? templateUrl;
  String? invoiceUrl;
  DateTime? issueDate;
  DateTime? dueDate;
  String? note;
  String? prefix;
  File? templateFile;
  DateTime? createdAt;
  DateTime? updatedAt;

  InvoiceData({
    this.isSelectedCashPaymentMethod = false,
    this.id,
    // this.businessDetail,
    this.paymentDetail,
    this.invoiceNumber,
    this.client,
    this.invoiceStatus,
    this.productItems,
    this.productSubTotal,
    this.serviceSubTotal,
    this.serviceItems,
    this.subtotal,
    this.discountType,
    this.discountAndChargeValue,
    this.total,
    this.partialPayments,
    this.dueAmount,
    this.attachmentImage,
    this.signatureImage,
    this.templateFile,
    this.templateUrl,
    this.issueDate,
    this.dueDate,
    this.note,
    this.createdAt,
    this.updatedAt,
    this.invoiceUrl,
    this.prefix,
  });

  factory InvoiceData.fromJson(Map<String, dynamic> json) => InvoiceData(
        isSelectedCashPaymentMethod:
            bool.parse(json['isSelectedCashPaymentMethod'].toString()),
        id: json['_id'],
        // businessDetail: json['businessDetail'],
        invoiceStatus: json['invoiceStatus'],
        paymentDetail: json['paymentDetail'] == null
            ? null
            : PaymentDetail.fromJson(json['paymentDetail']),
        invoiceNumber: json['invoiceNumber'],
        client: json['client'] == null ? null : Client.fromJson(json['client']),
        productItems: json['productItems'] == null
            ? []
            : List<ProductItem>.from(
                json['productItems']!.map((x) => ProductItem.fromJson(x))),
        productSubTotal: json['productSubTotal'],
        serviceSubTotal: json['serviceSubTotal'],
        serviceItems: json['serviceItems'] == null
            ? []
            : List<ServiceItem>.from(
                json['serviceItems']!.map((x) => ServiceItem.fromJson(x))),
        subtotal: num.parse(json['subtotal'].toString()),
        discountType: json['discountType'],
        discountAndChargeValue: json['discountAndChargeValue'],
        total:
            num.parse(json['total'] != null ? json['total'].toString() : '0'),
        partialPayments: json['partialPayments'] == null
            ? []
            : List<PartialPayment>.from(json['partialPayments']!
                .map((x) => PartialPayment.fromJson(x))),
        dueAmount: num.parse(json['dueAmount'].toString()),
        attachmentImage: json['attachmentImage'],
        signatureImage:
            json['signatureImage'] != null && json['signatureImage'] != ''
                ? SignatureImage.fromJson(json['signatureImage'])
                : null,
        templateUrl: json['templateUrl'],
        invoiceUrl: json['InvoiceUrl'],
        issueDate: json['issueDate'] == null
            ? null
            : DateTime.parse(json['issueDate']),
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        note: json['note'],
        prefix: json['prefix'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
        '_id': id,
        // 'businessDetail': businessDetail,
        'invoiceStatus': invoiceStatus,
        'paymentDetail': paymentDetail?.toJson(),
        'invoiceNumber': invoiceNumber,
        'client': client?.toJson(),
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'productSubTotal': productSubTotal,
        'serviceSubTotal': serviceSubTotal,
        'serviceItems': serviceItems == null
            ? []
            : List<dynamic>.from(serviceItems!.map((x) => x.toJson())),
        'subtotal': subtotal,
        'discountType': discountType,
        'discountAndChargeValue': discountAndChargeValue,
        'total': total,
        'partialPayments': partialPayments == null
            ? []
            : List<dynamic>.from(partialPayments!.map((x) => x.toJson())),
        'dueAmount': dueAmount,
        'attachmentImage': attachmentImage,
        'signatureImage': signatureImage?.toJson(),
        'templateUrl': templateUrl,
        'InvoiceUrl': invoiceUrl,
        'issueDate': issueDate?.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
        'note': note,
        'prefix': prefix,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class SignatureImage {
  String? id;
  String? name;
  String? business;
  String? signatureImage;
  DateTime? createdAt;
  DateTime? updatedAt;

  SignatureImage({
    this.id,
    this.name,
    this.business,
    this.signatureImage,
    this.createdAt,
    this.updatedAt,
  });

  factory SignatureImage.fromJson(Map<String, dynamic> json) => SignatureImage(
        id: json['_id'],
        name: json['name'],
        business: json['business'],
        signatureImage: json['signatureImage'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
        'business': business,
        'signatureImage': signatureImage,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class Client {
  Address? address;
  String? id;
  String? business;
  String? name;
  String? email;
  String? mobileNumber;
  int? v;

  Client({
    this.address,
    this.id,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
    this.v,
  });

  factory Client.fromJson(Map<String, dynamic> json) => Client(
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        id: json['_id'],
        business: json['business'],
        name: json['name'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
        v: json['__v'],
      );

  Map<String, dynamic> toJson() => {
        'address': address?.toJson(),
        '_id': id,
        'business': business,
        'name': name,
        'email': email,
        'mobileNumber': mobileNumber,
        '__v': v,
      };
}

class AllChargesList {
  String? chargeLbl;
  int? amount;
  String? id;

  AllChargesList({
    this.chargeLbl,
    this.amount,
    this.id,
  });

  factory AllChargesList.fromJson(Map<String, dynamic> json) => AllChargesList(
        chargeLbl: json['chargeLbl'],
        amount: json['amount'],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'chargeLbl': chargeLbl,
        'amount': amount,
        '_id': id,
      };
}

class PartialPayment {
  num? amount;
  String? paymentMethod;
  DateTime? date;
  String? transactionId;
  String? additionalNote;
  String? id;

  PartialPayment({
    this.amount,
    this.paymentMethod,
    this.date,
    this.transactionId,
    this.additionalNote,
    this.id,
  });

  factory PartialPayment.fromJson(Map<String, dynamic> json) => PartialPayment(
        amount: json['amount'],
        paymentMethod: json['paymentMethod'],
        date: json['date'] == null ? null : DateTime.parse(json['date']),
        transactionId: json['transactionId'],
        additionalNote: json['additionalNote'],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'paymentMethod': paymentMethod,
        'date': date?.toIso8601String(),
        'transactionId': transactionId,
        'additionalNote': additionalNote,
        '_id': id,
      };
}

class PaymentDetail {
  List<BankTransfer>? bankTransfer;
  List<Paypal>? paypal;
  List<Cheque>? cheque;
  List<OtherPayment>? otherPayments;
  bool? cash;

  PaymentDetail({
    this.bankTransfer,
    this.paypal,
    this.cheque,
    this.otherPayments,
    this.cash,
  });

  factory PaymentDetail.fromJson(Map<String, dynamic> json) => PaymentDetail(
        bankTransfer: json['bankTransfer'] == null
            ? []
            : List<BankTransfer>.from(
                json['bankTransfer']!.map((x) => BankTransfer.fromJson(x))),
        paypal: json['paypal'] == null
            ? []
            : List<Paypal>.from(json['paypal']!.map((x) => Paypal.fromJson(x))),
        cheque: json['cheque'] == null
            ? []
            : List<Cheque>.from(json['cheque']!.map((x) => Cheque.fromJson(x))),
        otherPayments: json['otherPayments'] == null
            ? []
            : List<OtherPayment>.from(
                json['otherPayments']!.map((x) => OtherPayment.fromJson(x))),
        cash: json['cash'],
      );

  Map<String, dynamic> toJson() => {
        'bankTransfer': bankTransfer == null
            ? []
            : List<dynamic>.from(bankTransfer!.map((x) => x.toJson())),
        'paypal': paypal == null
            ? []
            : List<dynamic>.from(paypal!.map((x) => x.toJson())),
        'cheque': cheque == null
            ? []
            : List<dynamic>.from(cheque!.map((x) => x.toJson())),
        'otherPayments': otherPayments == null
            ? []
            : List<dynamic>.from(otherPayments!.map((x) => x.toJson())),
        'cash': cash,
      };
}

class ProductItem {
  String? product;
  String? productId;
  String? priceWithDiscount;
  String? quantity;
  String? price;
  String? priceType;
  String? basePrice;
  String? sellingPrice;
  String? purchaseBasePrice;

  Discount? discount;
  List<ProductTax>? taxes;

  ProductItem({
    this.product,
    this.productId,
    this.priceWithDiscount,
    this.quantity,
    this.price,
    this.sellingPrice,
    this.purchaseBasePrice,
    this.priceType,
    this.basePrice,
    this.discount,
    this.taxes,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
        product: json['product'],
        productId: json['productId'],
        priceWithDiscount: json['priceWithDiscount'],
        quantity: json['quantity'],
        price: json['price'],
        purchaseBasePrice: json['purchaseBasePrice'],
        sellingPrice: json['sellingPrice'],
        priceType: json['priceType'],
        basePrice: json['basePrice'],
        discount: json['discount'] == null
            ? null
            : Discount.fromJson(json['discount']),
        taxes: json['taxes'] == null
            ? []
            : List<ProductTax>.from(
                json['taxes']!.map((x) => ProductTax.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'basePrice': basePrice,
        'discount': discount?.toJson(),
        'taxes': taxes == null
            ? []
            : List<dynamic>.from(taxes!.map((x) => x.toJson())),
        'product': product,
        'productId': productId,
        'quantity': quantity,
        'priceWithDiscount': priceWithDiscount,
        'price': price,
        'sellingPrice': sellingPrice,
        'purchaseBasePrice': purchaseBasePrice,
        'priceType': priceType,
      };
}

class ServiceItem {
  String? service;
  String? serviceId;
  String? priceWithDiscount;
  String? quantity;
  String? price;
  String? priceType;
  String? basePrice;
  Discount? discount;
  List<ProductTax>? taxes;

  ServiceItem({
    this.service,
    this.serviceId,
    this.quantity,
    this.priceWithDiscount,
    this.price,
    this.basePrice,
    this.discount,
    this.taxes,
    this.priceType,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) => ServiceItem(
        service: json['service'],
        serviceId: json['serviceId'],
        priceWithDiscount: json['priceWithDiscount'],
        quantity: json['quantity'],
        price: json['price'],
        priceType: json['priceType'],
        basePrice: json['basePrice'],
        discount: json['discount'] == null
            ? null
            : Discount.fromJson(json['discount']),
        taxes: json['taxes'] == null
            ? []
            : List<ProductTax>.from(
                json['taxes']!.map((x) => ProductTax.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'basePrice': basePrice,
        'discount': discount?.toJson(),
        'taxes': taxes == null
            ? []
            : List<dynamic>.from(taxes!.map((x) => x.toJson())),
        'service': service,
        'serviceId': serviceId,
        'quantity': quantity,
        'price': price,
        'priceWithDiscount': priceWithDiscount,
        'priceType': priceType,
      };
}
