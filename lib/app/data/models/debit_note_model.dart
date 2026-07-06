// To parse this JSON data, do
//
//     final debitNoteModel = debitNoteModelFromJson(jsonString);

import 'dart:convert';

import 'invoice_list_response_model.dart';

DebitNoteModel debitNoteModelFromJson(String str) =>
    DebitNoteModel.fromJson(json.decode(str));

String debitNoteModelToJson(DebitNoteModel data) => json.encode(data.toJson());

class DebitNoteModel {
  bool? status;
  String? message;
  Data? data;

  DebitNoteModel({
    this.status,
    this.message,
    this.data,
  });

  factory DebitNoteModel.fromJson(Map<String, dynamic> json) => DebitNoteModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? null : Data.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.toJson(),
      };
}

class Data {
  List<DebitNoteDatum>? debitNoteData;
  int? paidAmount;
  int? unpaidAmount;
  int? totalamount;

  Data({
    this.debitNoteData,
    this.paidAmount,
    this.unpaidAmount,
    this.totalamount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        debitNoteData: json['debitNoteData'] == null
            ? []
            : List<DebitNoteDatum>.from(
                json['debitNoteData']!.map((x) => DebitNoteDatum.fromJson(x))),
        paidAmount: json['paidAmount'],
        unpaidAmount: json['unpaidAmount'],
        totalamount: json['totalamount'],
      );

  Map<String, dynamic> toJson() => {
        'debitNoteData': debitNoteData == null
            ? []
            : List<dynamic>.from(debitNoteData!.map((x) => x.toJson())),
        'paidAmount': paidAmount,
        'unpaidAmount': unpaidAmount,
        'totalamount': totalamount,
      };
}

class DebitNoteDatum {
  String? id;
  String? businessDetail;
  PaymentDetail? paymentDetail;
  bool? isSelectedCashPaymentMethod;
  String? debitNoteNumber;
  Client? client;
  List<ProductItem>? productItems;
  String? productSubTotal;
  String? serviceSubTotal;
  List<ServiceItem>? serviceItems;
  int? subtotal;
  String? discountType;
  Map<String, dynamic>? discountAndChargeValue;
  int? total;
  DateTime? dueAmount;
  String? note;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? debitNoteDate;
  List<PartialPayment>? partialPayments;

  DebitNoteDatum({
    this.id,
    this.businessDetail,
    this.paymentDetail,
    this.isSelectedCashPaymentMethod,
    this.debitNoteNumber,
    this.client,
    this.productItems,
    this.productSubTotal,
    this.serviceSubTotal,
    this.serviceItems,
    this.subtotal,
    this.discountType,
    this.discountAndChargeValue,
    this.total,
    this.dueAmount,
    this.note,
    this.createdAt,
    this.updatedAt,
    this.debitNoteDate,
    this.partialPayments,
  });

  factory DebitNoteDatum.fromJson(Map<String, dynamic> json) => DebitNoteDatum(
        id: json['_id'],
        businessDetail: json['businessDetail'],
        paymentDetail: json['paymentDetail'] == null
            ? null
            : PaymentDetail.fromJson(json['paymentDetail']),
        isSelectedCashPaymentMethod: json['isSelectedCashPaymentMethod'],
        debitNoteNumber: json['debitNoteNumber'],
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
        subtotal: json['subtotal'],
        discountType: json['discountType'],
        discountAndChargeValue: json['discountAndChargeValue'],
        total: json['total'],
        dueAmount: json['dueAmount'] == null
            ? null
            : DateTime.parse(json['dueAmount']),
        note: json['note'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        debitNoteDate: json['debitNoteDate'] == null
            ? null
            : DateTime.parse(json['debitNoteDate']),
        partialPayments: json['partialPayments'] == null
            ? []
            : List<PartialPayment>.from(json['partialPayments']!
                .map((x) => PartialPayment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'businessDetail': businessDetail,
        'paymentDetail': paymentDetail?.toJson(),
        'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
        'debitNoteNumber': debitNoteNumber,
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
        'dueAmount': dueAmount?.toIso8601String(),
        'note': note,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'debitNoteDate': debitNoteDate?.toIso8601String(),
        'partialPayments': partialPayments == null
            ? []
            : List<dynamic>.from(partialPayments!.map((x) => x.toJson())),
      };
}
