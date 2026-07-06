// To parse this JSON data, do
//
//     final quickBillModel = quickBillModelFromJson(jsonString);

import 'dart:convert';

QuickBillModel quickBillModelFromJson(String str) =>
    QuickBillModel.fromJson(json.decode(str));

String quickBillModelToJson(QuickBillModel data) => json.encode(data.toJson());

class QuickBillModel {
  bool? status;
  String? message;
  QuickBillData? data;
  String? reciptUrl;
  String? type;

  QuickBillModel({
    this.status,
    this.message,
    this.data,
    this.reciptUrl,
    this.type,
  });

  factory QuickBillModel.fromJson(Map<String, dynamic> json) => QuickBillModel(
        status: json['status'],
        message: json['message'],
        data:
            json['data'] == null ? null : QuickBillData.fromJson(json['data']),
        reciptUrl: json['recipt_url'],
        type: json['type'],
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.toJson(),
        'recipt_url': reciptUrl,
        'type': type,
      };
}

class QuickBillData {
  String? business;
  String? orderNumber;
  Discount? discount;
  Taxes? taxes;
  String? orderType;
  DateTime? date;
  num? subTotal;
  num? total;
  num? items;
  List<QuickBillProduct>? products;
  bool? isDraft;
  String? note;
  String? paidBy;
  String? tableNumber;
  String? tokenNumber;
  String? waiterName;
  String? reciptUrl;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;

  QuickBillData({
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
    this.note,
    this.paidBy,
    this.tableNumber,
    this.tokenNumber,
    this.waiterName,
    this.reciptUrl,
    this.id,
    this.createdAt,
    this.updatedAt,
  });

  factory QuickBillData.fromJson(Map<String, dynamic> json) => QuickBillData(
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
            : List<QuickBillProduct>.from(
                json['products']!.map((x) => QuickBillProduct.fromJson(x))),
        isDraft: json['isDraft'],
        note: json['note'],
        paidBy: json['paidBy'],
        tableNumber: json['tableNumber'],
        tokenNumber: json['tokenNumber'],
        waiterName: json['waiterName'],
        reciptUrl: json['recipt_url'],
        id: json['_id'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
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
        'note': note,
        'paidBy': paidBy,
        'tableNumber': tableNumber,
        'tokenNumber': tokenNumber,
        'waiterName': waiterName,
        'recipt_url': reciptUrl,
        '_id': id,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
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

class QuickBillProduct {
  String? product;
  String? quantity;
  String? price;
  String? id;
  String? title;

  QuickBillProduct({
    this.product,
    this.quantity,
    this.price,
    this.id,
    this.title,
  });

  factory QuickBillProduct.fromJson(Map<String, dynamic> json) =>
      QuickBillProduct(
        product: json['product'],
        quantity: json['quantity'],
        price: json['price'],
        id: json['_id'],
        title: json['productName'],
      );

  Map<String, dynamic> toJson() => {
        'product': product,
        'quantity': quantity,
        'price': price,
        '_id': id,
        'productName': title,
      };
}

class Taxes {
  String? label;
  num? value;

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
