// To parse this JSON data, do
//
//     final purchaseRecordDetails = purchaseRecordDetailsFromJson(jsonString);

import 'dart:convert';

import 'all_business_info_response_model.dart';

PurchaseRecordDetails purchaseRecordDetailsFromJson(String str) =>
    PurchaseRecordDetails.fromJson(json.decode(str));

String purchaseRecordDetailsToJson(PurchaseRecordDetails data) =>
    json.encode(data.toJson());

class PurchaseRecordDetails {
  bool? status;
  String? message;
  Data? data;

  PurchaseRecordDetails({
    this.status,
    this.message,
    this.data,
  });

  factory PurchaseRecordDetails.fromJson(Map<String, dynamic> json) =>
      PurchaseRecordDetails(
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
  String? id;
  String? business;
  String? purchaseName;
  String? invoiceName;
  Supplier? supplier;
  List<ProductItem>? productItems;
  String? productSubTotal;
  int? subtotal;
  int? total;
  DateTime? dueDate;
  DateTime? purchaseDate;
  String? note;
  String? templateUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic businessDetail;

  Data({
    this.id,
    this.business,
    this.purchaseName,
    this.invoiceName,
    this.supplier,
    this.productItems,
    this.productSubTotal,
    this.subtotal,
    this.total,
    this.dueDate,
    this.purchaseDate,
    this.note,
    this.templateUrl,
    this.createdAt,
    this.updatedAt,
    this.businessDetail,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json['_id'],
        business: json['business'],
        purchaseName: json['purchaseName'],
        invoiceName: json['invoiceName'],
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
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        purchaseDate: json['purchaseDate'] == null
            ? null
            : DateTime.parse(json['purchaseDate']),
        note: json['note'],
        templateUrl: json['templateUrl'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        businessDetail: json['businessDetail'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'purchaseName': purchaseName,
        'invoiceName': invoiceName,
        'supplier': supplier?.toJson(),
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'productSubTotal': productSubTotal,
        'subtotal': subtotal,
        'total': total,
        'templateUrl': templateUrl,
        'dueDate': dueDate?.toIso8601String(),
        'purchaseDate': purchaseDate?.toIso8601String(),
        'note': note,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'businessDetail': businessDetail,
      };
}

class ProductItem {
  String? product;
  String? quantity;
  String? price;
  String? id;
  String? productId;

  ProductItem({
    this.product,
    this.quantity,
    this.price,
    this.id,
    this.productId,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
        product: json['product'],
        quantity: json['quantity'],
        price: json['price'],
        id: json['_id'],
        productId: json['productId'],
      );

  Map<String, dynamic> toJson() => {
        'product': product,
        'quantity': quantity,
        'price': price,
        '_id': id,
        'productId': productId,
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
