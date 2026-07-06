// To parse this JSON data, do
//
//     final allServiceResponseModel = allServiceResponseModelFromJson(jsonString);

import 'dart:convert';

import 'all_product_reaponse.dart';

AllServiceResponseModel allServiceResponseModelFromJson(String str) =>
    AllServiceResponseModel.fromJson(json.decode(str));

String allServiceResponseModelToJson(AllServiceResponseModel data) =>
    json.encode(data.toJson());

class AllServiceResponseModel {
  bool? status;
  String? message;
  List<ServiceData>? data;

  AllServiceResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory AllServiceResponseModel.fromJson(Map<String, dynamic> json) =>
      AllServiceResponseModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<ServiceData>.from(
                json['data']!.map((x) => ServiceData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ServiceData {
  String? id;
  String? business;
  List<dynamic>? serviceGroup;
  String? title;
  String? description;
  String? thumbnail;
  num? sellingPrice;
  num? basePrice;
  Discount? discount;
  num? purchaseBasePrice;
  num? purchasePrice;

  // String? priceWithDiscount;
  List<ProductTax>? taxes;
  List<ProductTax>? purchaseTax;
  int? quantity;
  num? finalPrice;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? isSelected;
  int? selectedQuantity;

  ServiceData({
    this.id,
    this.business,
    this.serviceGroup,
    this.title,
    this.description,
    this.thumbnail,
    this.purchaseBasePrice,
    this.purchasePrice,
    this.discount,
    this.sellingPrice,
    this.basePrice,
    // this.priceWithDiscount,
    this.taxes,
    this.purchaseTax,
    this.quantity,
    this.finalPrice,
    this.createdAt,
    this.updatedAt,
    this.isSelected = false,
    this.selectedQuantity = 0,
  });

  factory ServiceData.fromJson(Map<String, dynamic> json) => ServiceData(
        id: json['_id'],
        business: json['business'],
        serviceGroup: json['serviceGroup'],
        title: json['title'],
        description: json['description'],
        thumbnail: json['thumbnail'],
        basePrice: json['basePrice'],
        sellingPrice: json['sellingPrice'],
        discount: json['discount'] == null
            ? null
            : Discount.fromJson(json['discount']),
        purchasePrice: json['purchasePrice'],
        purchaseBasePrice: json['purchaseBasePrice'],
        // priceWithDiscount: json['priceWithDiscount'],
        taxes: json['taxes'] == null
            ? []
            : List<ProductTax>.from(
                json['taxes']!.map((x) => ProductTax.fromJson(x))),
        purchaseTax: json['purchaseTax'] == null
            ? []
            : List<ProductTax>.from(
                json['purchaseTax']!.map((x) => ProductTax.fromJson(x))),
        quantity: json['quantity'],
        finalPrice: json['finalPrice']?.toDouble(),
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
        'serviceGroup': serviceGroup,
        'title': title,
        'description': description,
        'thumbnail': thumbnail,
        'purchaseBasePrice': purchaseBasePrice,
        // 'priceWithDiscount': priceWithDiscount,
        'purchasePrice': purchasePrice,
        'discount': discount?.toJson(),
        'sellingPrice': sellingPrice,
        'basePrice': basePrice,
        'taxes': taxes == null
            ? []
            : List<dynamic>.from(taxes!.map((x) => x.toJson())),
        'purchaseTax': purchaseTax == null
            ? []
            : List<dynamic>.from(purchaseTax!.map((x) => x.toJson())),
        'quantity': quantity,
        'finalPrice': finalPrice,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class Tax {
  String? label;
  num? value;
  int? taxAmount;
  dynamic id;
  DateTime? createdAt;
  DateTime? updatedAt;

  Tax({
    this.label,
    this.value,
    this.taxAmount,
    this.id,
    this.createdAt,
    this.updatedAt,
  });

  factory Tax.fromJson(Map<String, dynamic> json) => Tax(
        label: json['label'],
        value: json['value'],
        taxAmount: json['taxAmount'],
        id: json['_id'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
        'taxAmount': taxAmount,
        '_id': id,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

// class Discount {
//   String? type;
//   num? value;
//   num? discountAmount;
//
//   Discount({
//     this.type,
//     this.value,
//     this.discountAmount,
//   });
//
//   factory Discount.fromJson(Map<String, dynamic> json) => Discount(
//         type: json['type'],
//         value: json['value'],
//         discountAmount: json['discountAmount'],
//       );
//
//   Map<String, dynamic> toJson() => {
//         'type': type,
//         'value': value,
//         'discountAmount': discountAmount,
//       };
// }

class ServiceTax {
  String? label;
  num? value;
  int? taxAmount;
  bool? isSelected;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;

  ServiceTax({
    this.label,
    this.value,
    this.taxAmount,
    this.isSelected = false,
    this.id,
    this.createdAt,
    this.updatedAt,
  });

  factory ServiceTax.fromJson(Map<String, dynamic> json) => ServiceTax(
        label: json['label'],
        value: json['value'],
        taxAmount: json['taxAmount'],
        id: json['_id'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
        'taxAmount': taxAmount,
        '_id': id,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class ServiceDiscount {
  String? type;
  num? value;
  num? discountAmount;

  ServiceDiscount({
    this.type,
    this.value,
    this.discountAmount,
  });

  factory ServiceDiscount.fromJson(Map<String, dynamic> json) => ServiceDiscount(
    type: json['type'],
    value: json['value'],
    discountAmount: json['discountAmount']?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'type': type,
    'value': value,
    'discountAmount': discountAmount,
  };
}