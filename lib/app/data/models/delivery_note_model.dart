// To parse this JSON data, do
//
//     final deliveryNoteModel = deliveryNoteModelFromJson(jsonString);

import 'dart:convert';

import 'all_product_reaponse.dart';

DeliveryNoteModel deliveryNoteModelFromJson(String str) =>
    DeliveryNoteModel.fromJson(json.decode(str));

String deliveryNoteModelToJson(DeliveryNoteModel data) =>
    json.encode(data.toJson());

class DeliveryNoteModel {
  bool? status;
  String? message;
  List<DeliveryNoteData>? data;

  DeliveryNoteModel({
    this.status,
    this.message,
    this.data,
  });

  factory DeliveryNoteModel.fromJson(Map<String, dynamic> json) =>
      DeliveryNoteModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<DeliveryNoteData>.from(
                json['data']!.map((x) => DeliveryNoteData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class DeliveryNoteData {
  String? id;
  String? business;
  Client? client;
  String? deliveryNumber;
  DateTime? deliveryDate;
  DateTime? issueDate;
  String? orderNumber;
  String? deliveryType;
  String? note;
  String? thumbnail;
  List<Item>? productItems;
  String? total;
  String? deliveryStatus;
  bool? hideItemPrice;
  bool? hideItems;
  InvoiceName? invoiceName;
  String? templateUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? deliveryNoteUrl;

  DeliveryNoteData({
    this.id,
    this.business,
    this.client,
    this.deliveryNumber,
    this.deliveryDate,
    this.issueDate,
    this.orderNumber,
    this.deliveryType,
    this.note,
    this.thumbnail,
    this.productItems,
    this.total,
    this.deliveryStatus,
    this.hideItemPrice,
    this.hideItems,
    this.invoiceName,
    this.templateUrl,
    this.createdAt,
    this.updatedAt,
    this.deliveryNoteUrl,
  });

  factory DeliveryNoteData.fromJson(Map<String, dynamic> json) =>
      DeliveryNoteData(
        id: json['_id'],
        business: json['business'],
        client: json['client'] == null ? null : Client.fromJson(json['client']),
        deliveryNumber: json['delivery_number'],
        deliveryDate: json['deliveryDate'] == null
            ? null
            : DateTime.parse(json['deliveryDate']),
        issueDate: json['issue_date'] == null
            ? null
            : DateTime.parse(json['issue_date']),
        orderNumber: json['order_number'],
        deliveryType: json['delivery_type'],
        note: json['note'],
        thumbnail: json['thumbnail'],
        productItems: json['productItems'] == null
            ? []
            : List<Item>.from(
                json['productItems']!.map((x) => Item.fromJson(x))),
        total: json['total'],
        deliveryStatus: json['deliveryStatus'],
        hideItemPrice: json['hideItemPrice'],
        hideItems: json['hideItems'],
        invoiceName: json['invoiceName'] == null
            ? null
            : InvoiceName.fromJson(json['invoiceName']),
        templateUrl: json['templateUrl'],
        deliveryNoteUrl: json['deliveryNoteUrl'],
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
        'client': client?.toJson(),
        'delivery_number': deliveryNumber,
        'deliveryDate': deliveryDate?.toIso8601String(),
        'issue_date': issueDate?.toIso8601String(),
        'order_number': orderNumber,
        'delivery_type': deliveryType,
        'note': note,
        'thumbnail': thumbnail,
        'deliveryNoteUrl': deliveryNoteUrl,
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'total': total,
        'deliveryStatus': deliveryStatus,
        'hideItemPrice': hideItemPrice,
        'hideItems': hideItems,
        'invoiceName': invoiceName?.toJson(),
        'templateUrl': templateUrl,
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
  String? gstNumber;
  int? v;

  Client({
    this.address,
    this.id,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
    this.gstNumber,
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
        gstNumber: json['gstNumber'],
        v: json['__v'],
      );

  Map<String, dynamic> toJson() => {
        'address': address?.toJson(),
        '_id': id,
        'business': business,
        'name': name,
        'email': email,
        'mobileNumber': mobileNumber,
        'gstNumber': gstNumber,
        '__v': v,
      };
}

class Address {
  Geo? geo;
  String? street;
  String? city;
  String? postalCode;
  String? state;
  String? country;

  Address({
    this.geo,
    this.street,
    this.city,
    this.postalCode,
    this.state,
    this.country,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
        street: json['street'],
        city: json['city'],
        postalCode: json['postalCode'],
        state: json['state'],
        country: json['country'],
      );

  Map<String, dynamic> toJson() => {
        'geo': geo?.toJson(),
        'street': street,
        'city': city,
        'postalCode': postalCode,
        'state': state,
        'country': country,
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

class InvoiceName {
  String? id;
  String? businessDetail;
  List<dynamic>? paymentDetail;
  bool? isSelectedCashPaymentMethod;
  String? invoiceNumber;
  String? invoiceStatus;
  String? client;
  List<Item>? productItems;
  String? productSubTotal;
  String? serviceSubTotal;
  List<Item>? serviceItems;
  num? subtotal;
  String? discountType;
  DiscountAndChargeValue? discountAndChargeValue;
  num? total;
  List<dynamic>? partialPayments;
  num? dueAmount;
  String? attachmentImage;
  String? signatureImage;
  bool? isDuplicate;
  DateTime? issueDate;
  DateTime? dueDate;
  String? note;
  String? templateUrl;
  DateTime? createdAt;
  DateTime? updatedAt;

  InvoiceName({
    this.id,
    this.businessDetail,
    this.paymentDetail,
    this.isSelectedCashPaymentMethod,
    this.invoiceNumber,
    this.invoiceStatus,
    this.client,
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
    this.isDuplicate,
    this.issueDate,
    this.dueDate,
    this.note,
    this.templateUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory InvoiceName.fromJson(Map<String, dynamic> json) => InvoiceName(
        id: json['_id'],
        businessDetail: json['businessDetail'],
        paymentDetail: json['paymentDetail'] == null
            ? []
            : List<dynamic>.from(json['paymentDetail']!.map((x) => x)),
        isSelectedCashPaymentMethod: json['isSelectedCashPaymentMethod'],
        invoiceNumber: json['invoiceNumber'],
        invoiceStatus: json['invoiceStatus'],
        client: json['client'],
        productItems: json['productItems'] == null
            ? []
            : List<Item>.from(
                json['productItems']!.map((x) => Item.fromJson(x))),
        productSubTotal: json['productSubTotal'],
        serviceSubTotal: json['serviceSubTotal'],
        serviceItems: json['serviceItems'] == null
            ? []
            : List<Item>.from(
                json['serviceItems']!.map((x) => Item.fromJson(x))),
        subtotal: json['subtotal'],
        discountType: json['discountType'],
        discountAndChargeValue: json['discountAndChargeValue'] == null
            ? null
            : DiscountAndChargeValue.fromJson(json['discountAndChargeValue']),
        total: json['total'],
        partialPayments: json['partialPayments'] == null
            ? []
            : List<dynamic>.from(json['partialPayments']!.map((x) => x)),
        dueAmount: json['dueAmount'],
        attachmentImage: json['attachmentImage'],
        signatureImage: json['signatureImage'],
        isDuplicate: json['isDuplicate'],
        issueDate: json['issueDate'] == null
            ? null
            : DateTime.parse(json['issueDate']),
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        note: json['note'],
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
        'businessDetail': businessDetail,
        'paymentDetail': paymentDetail == null
            ? []
            : List<dynamic>.from(paymentDetail!.map((x) => x)),
        'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
        'invoiceNumber': invoiceNumber,
        'invoiceStatus': invoiceStatus,
        'client': client,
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
        'discountAndChargeValue': discountAndChargeValue?.toJson(),
        'total': total,
        'partialPayments': partialPayments == null
            ? []
            : List<dynamic>.from(partialPayments!.map((x) => x)),
        'dueAmount': dueAmount,
        'attachmentImage': attachmentImage,
        'signatureImage': signatureImage,
        'isDuplicate': isDuplicate,
        'issueDate': issueDate?.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
        'note': note,
        'templateUrl': templateUrl,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class DiscountAndChargeValue {
  num? totalAmount;
  num? grandTotalAmount;
  List<dynamic>? allChargesList;
  bool? isAddCharges;
  bool? isAddDiscount;
  num? totalBalanceAmount;
  bool? isAddTax;
  String? id;

  DiscountAndChargeValue({
    this.totalAmount,
    this.grandTotalAmount,
    this.allChargesList,
    this.isAddCharges,
    this.isAddDiscount,
    this.totalBalanceAmount,
    this.isAddTax,
    this.id,
  });

  factory DiscountAndChargeValue.fromJson(Map<String, dynamic> json) =>
      DiscountAndChargeValue(
        totalAmount: json['totalAmount'],
        grandTotalAmount: json['grandTotalAmount'],
        allChargesList: json['allChargesList'] == null
            ? []
            : List<dynamic>.from(json['allChargesList']!.map((x) => x)),
        isAddCharges: json['isAddCharges'],
        isAddDiscount: json['isAddDiscount'],
        totalBalanceAmount: json['totalBalanceAmount'],
        isAddTax: json['isAddTax'],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'totalAmount': totalAmount,
        'grandTotalAmount': grandTotalAmount,
        'allChargesList': allChargesList == null
            ? []
            : List<dynamic>.from(allChargesList!.map((x) => x)),
        'isAddCharges': isAddCharges,
        'isAddDiscount': isAddDiscount,
        'totalBalanceAmount': totalBalanceAmount,
        'isAddTax': isAddTax,
        '_id': id,
      };
}

class Item {
  String? product;
  String? quantity;
  String? priceWithDiscount;
  String? price;
  String? basePrice;
  String? id;
  String? service;
  String? productId;
  Discount? discount;
  List<ProductTax>? taxes;

  Item(
      {this.product,
      this.quantity,
      this.priceWithDiscount,
      this.price,
      this.basePrice,
      this.id,
      this.service,
      this.productId,
      this.discount,
      this.taxes});

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        product: json['product'],
        priceWithDiscount: json['priceWithDiscount'],
        quantity: json['quantity'],
        price: json['price'],
        basePrice: json['basePrice'],
        id: json['_id'],
        service: json['service'],
        productId: json['productId'],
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
        'quantity': quantity,
        'price': price,
        'basePrice': basePrice,
        'priceWithDiscount': priceWithDiscount,
        '_id': id,
        'service': service,
        'productId': productId,
        'discount': discount?.toJson(),
        'taxes': taxes == null
            ? []
            : List<dynamic>.from(taxes!.map((x) => x.toJson())),
      };
}
