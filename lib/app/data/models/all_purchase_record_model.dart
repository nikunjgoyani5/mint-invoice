import 'dart:convert';

import 'all_product_reaponse.dart';

import 'all_business_info_response_model.dart';
import 'supplier_model.dart';

AllPurchaseRecord allPurchaseRecordFromJson(String str) =>
    AllPurchaseRecord.fromJson(json.decode(str));

String allPurchaseRecordToJson(AllPurchaseRecord data) =>
    json.encode(data.toJson());

class AllPurchaseRecord {
  bool? status;
  String? message;
  Data? data;

  AllPurchaseRecord({
    this.status,
    this.message,
    this.data,
  });

  factory AllPurchaseRecord.fromJson(Map<String, dynamic> json) =>
      AllPurchaseRecord(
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
  List<PurchaseData>? purchaseData;
  num? totalamount;
  dynamic paidAmount;
  dynamic dueAmount;

  Data({
    this.purchaseData,
    this.totalamount,
    this.paidAmount,
    this.dueAmount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        purchaseData: json['purchaseData'] == null
            ? []
            : List<PurchaseData>.from(
                json['purchaseData']!.map((x) => PurchaseData.fromJson(x))),
        totalamount: json['totalAmount'],
        paidAmount: json['paidAmount'],
        dueAmount: json['dueAmount'],
      );

  Map<String, dynamic> toJson() => {
        'purchaseData': purchaseData == null
            ? []
            : List<dynamic>.from(purchaseData!.map((x) => x.toJson())),
        'totalamount': totalamount,
        'paidAmount': paidAmount,
        'dueAmount': dueAmount,
      };
}

class PurchaseData {
  String? id;
  String? business;
  String? purchaseName;
  Supplier? supplier;
  List<ProductItem>? productItems;
  String? productSubTotal;
  num? subtotal;
  num? total;
  DateTime? dueDate;
  DateTime? purchaseDate;
  String? note;
  String? templateUrl;
  String? purchaseOrderUrl;
  bool? isPaid;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? status;

  PurchaseData({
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
    this.templateUrl,
    this.note,
    this.isPaid,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.purchaseOrderUrl,
  });

  factory PurchaseData.fromJson(Map<String, dynamic> json) => PurchaseData(
        id: json['_id'],
        business: json['business'],
        purchaseName: json['purchaseName'],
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
        purchaseOrderUrl: json['purchaseOrderUrl'],
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        purchaseDate: json['purchaseDate'] == null
            ? null
            : DateTime.parse(json['purchaseDate']),
        note: json['note'],
        isPaid: json['isPaid'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        status: json['status'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'purchaseName': purchaseName,
        'supplier': supplier?.toJson(),
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'productSubTotal': productSubTotal,
        'subtotal': subtotal,
        'templateUrl': templateUrl,
        'purchaseOrderUrl': purchaseOrderUrl,
        'total': total,
        'dueDate': dueDate?.toIso8601String(),
        'purchaseDate': purchaseDate?.toIso8601String(),
        'note': note,
        'isPaid': isPaid,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'status': status,
      };
}

class ProductItem {
  String? product;
  String? productId;
  String? quantity;
  String? price;
  String? purchaseBasePrice;
  String? sellingPrice;
  String? basePrice;
  String? priceWithDiscount;
  Discount? discount;
  List<ProductTax>? taxes;

  ProductItem({
    this.product,
    this.productId,
    this.quantity,
    this.price,
    this.purchaseBasePrice,
    this.sellingPrice,
    this.basePrice,
    this.priceWithDiscount,
    this.discount,
    this.taxes,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
        product: json['product'],
        productId: json['productId'],
        quantity: json['quantity'],
        price: json['price'],
        purchaseBasePrice: json['purchaseBasePrice'],
        sellingPrice: json['sellingPrice'],
        basePrice: json['basePrice'],
        priceWithDiscount: json['priceWithDiscount'],
        discount: json['discount'] == null
            ? null
            : Discount.fromJson(json['discount']),
        taxes: json['taxes'] == null
            ? []
            : List<ProductTax>.from(
                json['taxes']!.map((x) => ProductTax.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'product': product,
        'productId': productId,
        'quantity': quantity,
        'price': price,
        'purchaseBasePrice': purchaseBasePrice,
        'sellingPrice': sellingPrice,
        'basePrice': basePrice,
        'priceWithDiscount': priceWithDiscount,
        'discount': discount?.toJson(),
        'taxes': taxes == null
            ? []
            : List<dynamic>.from(taxes!.map((x) => x.toJson())),
      };
}

class Supplier {
  String? id;
  SupplierAddress? address;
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
        address: json['address'] == null
            ? null
            : SupplierAddress.fromJson(json['address']),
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

class AnnualRevenue {
  Currency? currency;
  String? rangeLabel;
  int? minValue;
  int? maxValue;

  AnnualRevenue({
    this.currency,
    this.rangeLabel,
    this.minValue,
    this.maxValue,
  });

  factory AnnualRevenue.fromJson(Map<String, dynamic> json) => AnnualRevenue(
        currency: json['currency'] == null
            ? null
            : Currency.fromJson(json['currency']),
        rangeLabel: json['rangeLabel'],
        minValue: json['minValue'],
        maxValue: json['maxValue'],
      );

  Map<String, dynamic> toJson() => {
        'currency': currency?.toJson(),
        'rangeLabel': rangeLabel,
        'minValue': minValue,
        'maxValue': maxValue,
      };
}

class Currency {
  String? code;
  String? symbol;

  Currency({
    this.code,
    this.symbol,
  });

  factory Currency.fromJson(Map<String, dynamic> json) => Currency(
        code: json['code'],
        symbol: json['symbol'],
      );

  Map<String, dynamic> toJson() => {
        'code': code,
        'symbol': symbol,
      };
}
