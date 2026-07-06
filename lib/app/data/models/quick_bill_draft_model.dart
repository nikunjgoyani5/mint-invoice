// To parse this JSON data, do
//
//     final quickBillDraftModel = quickBillDraftModelFromJson(jsonString);

import 'dart:convert';

QuickBillDraftModel quickBillDraftModelFromJson(String str) =>
    QuickBillDraftModel.fromJson(json.decode(str));

String quickBillDraftModelToJson(QuickBillDraftModel data) =>
    json.encode(data.toJson());

class QuickBillDraftModel {
  bool? status;
  String? message;
  List<QuickBillDraftData>? data;

  QuickBillDraftModel({
    this.status,
    this.message,
    this.data,
  });

  factory QuickBillDraftModel.fromJson(Map<String, dynamic> json) =>
      QuickBillDraftModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<QuickBillDraftData>.from(
                json['data']!.map((x) => QuickBillDraftData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class QuickBillDraftData {
  String? id;
  String? business;
  String? orderNumber;
  Discount? discount;
  Taxes? taxes;
  String? orderType;
  DateTime? date;
  num? subTotal;
  double? total;
  int? items;
  List<DraftProduct>? products;
  bool? isDraft;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic totalQuanity;

  QuickBillDraftData({
    this.id,
    this.business,
    this.orderNumber,
    this.discount,
    this.taxes,
    this.orderType,
    this.date,
    this.subTotal,
    this.total,
    this.items,
    this.products,
    this.isDraft,
    this.createdAt,
    this.updatedAt,
    this.totalQuanity,
  });

  factory QuickBillDraftData.fromJson(Map<String, dynamic> json) =>
      QuickBillDraftData(
        id: json['_id'],
        business: json['business'],
        orderNumber: json['orderNumber'],
        discount: json['discount'] == null
            ? null
            : Discount.fromJson(json['discount']),
        taxes: json['taxes'] == null ? null : Taxes.fromJson(json['taxes']),
        orderType: json['orderType'],
        date: json['date'] == null ? null : DateTime.parse(json['date']),
        subTotal: json['subTotal'],
        total: json['total']?.toDouble(),
        items: json['items'],
        products: json['products'] == null
            ? []
            : List<DraftProduct>.from(
                json['products']!.map((x) => DraftProduct.fromJson(x))),
        isDraft: json['isDraft'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        totalQuanity: json['totalQuanity'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'orderNumber': orderNumber,
        'discount': discount?.toJson(),
        'taxes': taxes?.toJson(),
        'orderType': orderType,
        'date': date?.toIso8601String(),
        'subTotal': subTotal,
        'total': total,
        'items': items,
        'products': products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
        'isDraft': isDraft,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'totalQuanity': totalQuanity,
      };
}

class Discount {
  String? type;
  var value;

  Discount({
    this.type,
    this.value,
  });

  factory Discount.fromJson(Map<String, dynamic> json) => Discount(
        type: json['type'],
        value: json['value'],
      );

  Map<String, dynamic> toJson() => {
        'type': type,
        'value': value,
      };
}

class DraftProduct {
  String? product;
  String? quantity;
  String? price;
  String? id;
  String? productName;

  DraftProduct({
    this.product,
    this.quantity,
    this.price,
    this.id,
    this.productName,
  });

  factory DraftProduct.fromJson(Map<String, dynamic> json) => DraftProduct(
        product: json['product'],
        quantity: json['quantity'],
        price: json['price'],
        id: json['_id'],
        productName: json['productName'],
      );

  Map<String, dynamic> toJson() => {
        'product': product,
        'quantity': quantity,
        'price': price,
        '_id': id,
        'productName': productName,
      };
}

class Taxes {
  String? label;
  double? value;

  Taxes({
    this.label,
    this.value,
  });

  factory Taxes.fromJson(Map<String, dynamic> json) => Taxes(
        label: json['label'],
        value: json['value']?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
      };
}
