// To parse this JSON data, do
//
//     final allProductResponseModel = allProductResponseModelFromJson(jsonString);

import 'dart:convert';

AllProductResponseModel allProductResponseModelFromJson(String str) =>
    AllProductResponseModel.fromJson(json.decode(str));

String allProductResponseModelToJson(AllProductResponseModel data) =>
    json.encode(data.toJson());

class AllProductResponseModel {
  String? message;
  List<Product>? data;

  AllProductResponseModel({
    this.message,
    this.data,
  });

  factory AllProductResponseModel.fromJson(Map<String, dynamic> json) =>
      AllProductResponseModel(
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<Product>.from(json['data']!.map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Product {
  String? id;
  String? business;
  dynamic productGroup;
  String? sku;
  String? hsnOrSacNumber;
  String? invoiceStatus;
  String? title;
  dynamic description;
  String? thumbnail;
  String? companyName;
  num? sellingPrice;
  num? basePrice;
  Discount? discount;
  num? purchasePrice;
  num? purchaseBasePrice;
  Unit? unit;

  // String? priceWithDiscount;
  List<ProductTax>? taxes;
  num? quantity;
  List<Attribute>? attributes;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? expireDate;
  int? selectedQuantity;
  List<ProductTax>? purchaseTax;
  bool? isSelected = false;

  Product({
    this.id,
    this.business,
    this.productGroup,
    this.sku,
    this.hsnOrSacNumber,
    this.title,
    this.unit,
    this.description,
    this.thumbnail,
    this.companyName,
    this.sellingPrice,
    this.basePrice,
    // this.priceWithDiscount,
    this.discount,
    this.purchasePrice,
    this.purchaseBasePrice,
    this.taxes,
    this.invoiceStatus,
    this.quantity,
    this.attributes,
    this.createdAt,
    this.updatedAt,
    this.expireDate,
    this.isSelected = false,
    this.selectedQuantity = 0,
    this.purchaseTax,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['_id'],
        business: json['business'],
        productGroup: json['productGroup'],
        purchaseTax: json['purchaseTax'] == null
            ? []
            : List<ProductTax>.from(
                json['purchaseTax']!.map((x) => ProductTax.fromJson(x))),
        invoiceStatus: json['invoiceStatus'],
        sku: json['sku'],
        hsnOrSacNumber: json['hsnOrSacNumber'],
        title: json['title'],
        description: json['description'],
        thumbnail: json['thumbnail'],
        companyName: json['companyName'],
        // priceWithDiscount: json['priceWithDiscount'],
        sellingPrice: json['sellingPrice']?.toDouble(),
        unit: json['unit'] == null ? null : Unit.fromJson(json['unit']),
        basePrice: json['basePrice']?.toDouble(),
        discount: json['discount'] == null
            ? null
            : Discount.fromJson(json['discount']),
        purchasePrice: json['purchasePrice'],
        purchaseBasePrice: num.parse(json['purchaseBasePrice'].toString()),
        // purchaseBasePrice: json['purchaseBasePrice']?.toDouble(),
        taxes: json['taxes'] == null
            ? []
            : List<ProductTax>.from(
                json['taxes']!.map((x) => ProductTax.fromJson(x))),
        quantity: json['quantity'],
        attributes: json['attributes'] == null
            ? []
            : List<Attribute>.from(
                json['attributes']!.map((x) => Attribute.fromJson(x))),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        expireDate: json['expireDate'] == null
            ? null
            : DateTime.parse(json['expireDate']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'productGroup': productGroup,
        'purchaseTax': purchaseTax == null
            ? []
            : List<dynamic>.from(purchaseTax!.map((x) => x.toJson())),
        'sku': sku,
        'invoiceStatus': invoiceStatus,
        'hsnOrSacNumber': hsnOrSacNumber,
        'title': title,
        'description': description,
        'thumbnail': thumbnail,
        'companyName': companyName,
        'unit': unit?.toJson(),
        'sellingPrice': sellingPrice,
        // 'priceWithDiscount': priceWithDiscount,
        'basePrice': basePrice,
        'discount': discount?.toJson(),
        'purchasePrice': purchasePrice,
        'purchaseBasePrice': purchaseBasePrice,
        'taxes': taxes == null
            ? []
            : List<dynamic>.from(taxes!.map((x) => x.toJson())),
        'quantity': quantity,
        'attributes': attributes == null
            ? []
            : List<dynamic>.from(attributes!.map((x) => x.toJson())),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'expireDate': expireDate?.toIso8601String(),
      };
}

class Unit {
  String? name;
  String? symbol;

  Unit({
    this.name,
    this.symbol,
  });

  factory Unit.fromJson(Map<String, dynamic> json) => Unit(
        name: json['name'],
        symbol: json['symbol'],
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'symbol': symbol,
      };
}

class Attribute {
  String? label;
  String? value;
  String? id;

  Attribute({
    this.label,
    this.value,
    this.id,
  });

  factory Attribute.fromJson(Map<String, dynamic> json) => Attribute(
        label: json['label'],
        value: json['value'],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
        '_id': id,
      };
}

class Discount {
  String? type;
  num? value;
  num? discountAmount;

  Discount({
    this.type,
    this.value,
    this.discountAmount,
  });

  factory Discount.fromJson(Map<String, dynamic> json) => Discount(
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

class ProductTax {
  String? label;
  double? value;
  num? taxAmount;

  // double? taxAmount;
  String? id;
  String? taxId;
  bool? isSelected = false;
  int? taxDeduction = 0;

  ProductTax({
    this.label,
    this.value,
    this.taxAmount = 0.0,
    this.id,
    this.taxId,
    this.taxDeduction = 0,
    this.isSelected = false,
  });

  factory ProductTax.fromJson(Map<String, dynamic> json) => ProductTax(
        label: json['label'],
        value: json['value']?.toDouble(),
        taxAmount: double.parse('${json['taxAmount']?.toString() ?? 0.0}'),
        taxDeduction: json['taxDeduction'] ?? 0,
        id: json['_id'] ?? json['id'],
        taxId: json['id'] ?? json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
        'taxAmount': taxAmount,
        'taxDeduction': taxDeduction,
        '_id': id,
        'id': taxId,
      };
}

class PurchaseTax {
  String? label;
  double? value;
  num? taxAmount;

  // double? taxAmount;
  String? id;
  String? taxId;
  bool? isSelected = false;
  int? taxDeduction = 0;

  PurchaseTax({
    this.label,
    this.value,
    this.taxAmount = 0.0,
    this.id,
    this.taxId,
    this.taxDeduction = 0,
    this.isSelected = false,
  });

  factory PurchaseTax.fromJson(Map<String, dynamic> json) => PurchaseTax(
        label: json['label'],
        value: json['value']?.toDouble(),
        taxAmount: json['taxAmount']?.toDouble() ?? 0.0,
        taxDeduction: json['taxDeduction'] ?? 0,
        id: json['_id'],
        taxId: json['id'] ?? json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
        'taxAmount': taxAmount,
        'taxDeduction': taxDeduction,
        '_id': id,
        'id': taxId,
      };
}
