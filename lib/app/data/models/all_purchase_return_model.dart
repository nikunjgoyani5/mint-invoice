
library;

// To parse this JSON data, do
//
//     final allPurchaseReturnModel = allPurchaseReturnModelFromJson(jsonString);

import 'dart:convert';

import 'all_purchase_record_model.dart';

import 'all_business_info_response_model.dart';
// import 'invoice_list_response_model.dart';

AllPurchaseReturnModel allPurchaseReturnModelFromJson(String str) =>
    AllPurchaseReturnModel.fromJson(json.decode(str));

String allPurchaseReturnModelToJson(AllPurchaseReturnModel data) =>
    json.encode(data.toJson());

class AllPurchaseReturnModel {
  bool? status;
  String? message;
  Data? data;

  AllPurchaseReturnModel({
    this.status,
    this.message,
    this.data,
  });

  factory AllPurchaseReturnModel.fromJson(Map<String, dynamic> json) =>
      AllPurchaseReturnModel(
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
  List<PurchaseReturnData>? purchaseReturnData;
  num? totalamount;

  Data({
    this.purchaseReturnData,
    this.totalamount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        purchaseReturnData: json['purchaseData'] == null
            ? []
            : List<PurchaseReturnData>.from(json['purchaseData']!
                .map((x) => PurchaseReturnData.fromJson(x))),
        totalamount: json['totalamount'],
      );

  Map<String, dynamic> toJson() => {
        'purchaseData': purchaseReturnData == null
            ? []
            : List<dynamic>.from(purchaseReturnData!.map((x) => x.toJson())),
        'totalamount': totalamount,
      };
}

class PurchaseReturnData {
  bool? isPaid;
  String? id;
  String? businessDetail;
  PurchaseName? purchaseName;
  String? purchaseReturnNumber;
  Supplier? supplier;
  List<ProductItem>? productItems;
  String? productSubTotal;
  String? templateUrl;
  String? purchaseReturnUrl;
  num? subtotal;
  num? total;
  DateTime? dueDate;
  DateTime? purchaseReturnDate;
  String? note;
  DateTime? createdAt;
  DateTime? updatedAt;

  PurchaseReturnData({
    this.isPaid,
    this.id,
    this.businessDetail,
    this.purchaseName,
    this.purchaseReturnNumber,
    this.supplier,
    this.productItems,
    this.productSubTotal,
    this.templateUrl,
    this.subtotal,
    this.total,
    this.dueDate,
    this.purchaseReturnDate,
    this.note,
    this.createdAt,
    this.updatedAt,
    this.purchaseReturnUrl,
  });

  factory PurchaseReturnData.fromJson(Map<String, dynamic> json) =>
      PurchaseReturnData(
        isPaid: json['isPaid'],
        id: json['_id'],
        businessDetail: json['businessDetail'],
        purchaseName: json['purchaseName'] == null
            ? null
            : PurchaseName.fromJson(json['purchaseName']),
        purchaseReturnNumber: json['purchaseReturnNumber'],
        supplier: json['supplier'] == null
            ? null
            : Supplier.fromJson(json['supplier']),
        productItems: json['productItems'] == null
            ? []
            : List<ProductItem>.from(
                json['productItems']!.map((x) => ProductItem.fromJson(x))),
        productSubTotal: json['productSubTotal'],
        subtotal: json['subtotal'],
        total: json['total'],
        templateUrl: json['templateUrl'],
        purchaseReturnUrl: json['purchaseReturnUrl'],
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        purchaseReturnDate: json['purchaseReturnDate'] == null
            ? null
            : DateTime.parse(json['purchaseReturnDate']),
        note: json['note'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        'isPaid': isPaid,
        '_id': id,
        'businessDetail': businessDetail,
        'purchaseName': purchaseName?.toJson(),
        'purchaseReturnNumber': purchaseReturnNumber,
        'supplier': supplier?.toJson(),
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'productSubTotal': productSubTotal,
        'subtotal': subtotal,
        'templateUrl': templateUrl,
        'purchaseReturnUrl': purchaseReturnUrl,
        'total': total,
        'dueDate': dueDate?.toIso8601String(),
        'purchaseReturnDate': purchaseReturnDate?.toIso8601String(),
        'note': note,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

// class ProductItem {
//   String? product;
//   String? productId;
//   String? quantity;
//   String? price;
//   String? id;
//
//   ProductItem({
//     this.product,
//     this.productId,
//     this.quantity,
//     this.price,
//     this.id,
//   });
//
//   factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
//         product: json["product"],
//         productId: json["productId"],
//         quantity: json["quantity"],
//         price: json["price"],
//         id: json["_id"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "product": product,
//         "productId": productId,
//         "quantity": quantity,
//         "price": price,
//         "_id": id,
//       };
// }

class PurchaseName {
  bool? isPaid;
  String? id;
  String? business;
  String? purchaseName;
  String? supplier;
  List<ProductItem>? productItems;
  String? productSubTotal;
  num? subtotal;
  num? total;
  DateTime? dueDate;
  DateTime? purchaseDate;
  String? note;
  DateTime? createdAt;
  DateTime? updatedAt;

  PurchaseName({
    this.isPaid,
    this.id,
    this.business,
    this.purchaseName,
    this.supplier,
    this.productItems,
    this.productSubTotal,
    this.subtotal,
    this.total,
    this.dueDate,
    this.purchaseDate,
    this.note,
    this.createdAt,
    this.updatedAt,
  });

  factory PurchaseName.fromJson(Map<String, dynamic> json) => PurchaseName(
        isPaid: json['isPaid'],
        id: json['_id'],
        business: json['business'],
        purchaseName: json['purchaseName'],
        supplier: json['supplier'],
        productItems: json['productItems'] == null
            ? []
            : List<ProductItem>.from(
                json['productItems']!.map((x) => ProductItem.fromJson(x))),
        productSubTotal: json['productSubTotal'],
        subtotal: json['subtotal'],
        total: json['total'],
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        purchaseDate: json['purchaseDate'] == null
            ? null
            : DateTime.parse(json['purchaseDate']),
        note: json['note'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        'isPaid': isPaid,
        '_id': id,
        'business': business,
        'purchaseName': purchaseName,
        'supplier': supplier,
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'productSubTotal': productSubTotal,
        'subtotal': subtotal,
        'total': total,
        'dueDate': dueDate?.toIso8601String(),
        'purchaseDate': purchaseDate?.toIso8601String(),
        'note': note,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class Supplier {
  String? id;
  Address? address;
  BusinessInfo? business;
  String? name;
  String? email;
  String? mobileNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  Supplier({
    this.id,
    this.address,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) => Supplier(
        id: json['_id'],
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        business: json['business'] == null
            ? null
            : BusinessInfo.fromJson(json['business']),
        name: json['name'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'address': address?.toJson(),
        'business': business?.toJson(),
        'name': name,
        'email': email,
        'mobileNumber': mobileNumber,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
