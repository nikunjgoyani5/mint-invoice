import 'dart:convert';

import 'all_purchase_record_model.dart';

PaymentOutModel paymentOutModelFromJson(String str) =>
    PaymentOutModel.fromJson(json.decode(str));

String paymentOutModelToJson(PaymentOutModel data) =>
    json.encode(data.toJson());

class PaymentOutModel {
  bool? status;
  String? message;
  Data? data;

  PaymentOutModel({
    this.status,
    this.message,
    this.data,
  });

  factory PaymentOutModel.fromJson(Map<String, dynamic> json) =>
      PaymentOutModel(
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
  List<PaymentOutData>? data;
  num? totalamount;

  Data({
    this.data,
    this.totalamount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        data: json['data'] == null
            ? []
            : List<PaymentOutData>.from(
                json['data']!.map((x) => PaymentOutData.fromJson(x))),
        totalamount: json['totalamount'],
      );

  Map<String, dynamic> toJson() => {
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        'totalamount': totalamount,
      };
}

class PaymentOutData {
  String? id;
  String? business;
  String? paymentOutNumber;
  Supplier? supplier;
  String? amount;
  String? note;
  String? paymentMethods;
  String? templateUrl;
  bool? isSelectedCashPaymentMethod;
  bool? isPaid;
  DateTime? createdAt;
  DateTime? updatedAt;

  PaymentOutData({
    this.id,
    this.business,
    this.paymentOutNumber,
    this.supplier,
    this.amount,
    this.note,
    this.paymentMethods,
    this.templateUrl,
    this.isSelectedCashPaymentMethod,
    this.isPaid,
    this.createdAt,
    this.updatedAt,
  });

  factory PaymentOutData.fromJson(Map<String, dynamic> json) => PaymentOutData(
        id: json['_id'],
        business: json['business'],
        paymentOutNumber: json['paymentOutNumber'],
        supplier: json['supplier'] == null
            ? null
            : Supplier.fromJson(json['supplier']),
        amount: json['amount'],
        note: json['note'],
        paymentMethods: json['paymentMethods'],
        isSelectedCashPaymentMethod: json['isSelectedCashPaymentMethod'],
        isPaid: json['isPaid'],
        templateUrl: json['templateUrl'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'paymentOutNumber': paymentOutNumber,
        'supplier': supplier?.toJson(),
        'amount': amount,
        'note': note,
        'paymentMethods': paymentMethods,
        'templateUrl': templateUrl,
        'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
        'isPaid': isPaid,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class Address {
  String? street;
  String? city;
  String? state;
  String? zipCode;
  String? country;
  Geo? geo;
  String? postalCode;

  Address({
    this.street,
    this.city,
    this.state,
    this.zipCode,
    this.country,
    this.geo,
    this.postalCode,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        street: json['street'],
        city: json['city'],
        state: json['state'],
        zipCode: json['zip-code'],
        country: json['country'],
        geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
        postalCode: json['postalCode'],
      );

  Map<String, dynamic> toJson() => {
        'street': street,
        'city': city,
        'state': state,
        'zip-code': zipCode,
        'country': country,
        'geo': geo?.toJson(),
        'postalCode': postalCode,
      };
}

class Geo {
  String? lat;
  String? long;

  Geo({
    this.lat,
    this.long,
  });

  factory Geo.fromJson(Map<String, dynamic> json) => Geo(
        lat: json['lat'],
        long: json['long'],
      );

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'long': long,
      };
}
