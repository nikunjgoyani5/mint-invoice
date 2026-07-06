import 'dart:convert';
import 'all_product_reaponse.dart';
import 'all_business_info_response_model.dart';
import 'invoice_list_response_model.dart';

EstimatesModel estimatesModelFromJson(String str) =>
    EstimatesModel.fromJson(json.decode(str));

String estimatesModelToJson(EstimatesModel data) => json.encode(data.toJson());

class EstimatesModel {
  bool? status;
  String? message;
  List<EstimateData>? data;

  EstimatesModel({
    this.status,
    this.message,
    this.data,
  });

  factory EstimatesModel.fromJson(Map<String, dynamic> json) => EstimatesModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<EstimateData>.from(
                json['data']!.map((x) => EstimateData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class EstimateData {
  String? id;

  // String? businessDetail;
  PaymentDetail? paymentDetail;
  bool? isSelectedCashPaymentMethod;
  String? estimateNumber;
  String? prefix;

  Client? client;
  List<ProductItem>? productItems;
  String? productSubTotal;
  String? serviceSubTotal;
  List<ServiceItem>? serviceItems;
  num? subtotal;
  String? discountType;
  Map<String, dynamic>? discountAndChargeValue;
  num? total;
  double? dueAmount;
  String? attachmentImage;
  SignatureImage? signatureImage;
  String? templateUrl;
  String? estimateUrl;
  DateTime? issueDate;
  DateTime? dueDate;
  String? note;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? estimateStatus;

  EstimateData({
    this.id,
    // this.businessDetail,
    this.paymentDetail,
    this.isSelectedCashPaymentMethod,
    this.estimateNumber,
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
    this.attachmentImage,
    this.signatureImage,
    this.templateUrl,
    this.issueDate,
    this.dueDate,
    this.note,
    this.createdAt,
    this.updatedAt,
    this.estimateStatus,
    this.prefix,
    this.estimateUrl,
  });

  factory EstimateData.fromJson(Map<String, dynamic> json) => EstimateData(
        id: json['_id'],
        // businessDetail: json['businessDetail'],
        paymentDetail: json['paymentDetail'] == null
            ? null
            : PaymentDetail.fromJson(json['paymentDetail']),
        isSelectedCashPaymentMethod: json['isSelectedCashPaymentMethod'],
        estimateNumber: json['estimateNumber'],
        prefix: json['prefix'],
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
        dueAmount: json['dueAmount']?.toDouble(),
        attachmentImage: json['attachmentImage'],
        signatureImage:
            json['signatureImage'] != null && json['signatureImage'] != ''
                ? SignatureImage.fromJson(json['signatureImage'])
                : null,
        estimateStatus: json['estimateStatus'],
        templateUrl: json['templateUrl'],
        estimateUrl: json['estimateUrl'],
        issueDate: json['issueDate'] == null
            ? null
            : DateTime.parse(json['issueDate']),
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        note: json['note'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        // 'businessDetail': businessDetail,
        'paymentDetail': paymentDetail?.toJson(),
        'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
        'estimateNumber': estimateNumber,
        'prefix': prefix,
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
        'dueAmount': dueAmount,
        'attachmentImage': attachmentImage,
        'signatureImage': signatureImage?.toJson(),
        'templateUrl': templateUrl,
        'estimateUrl': estimateUrl,
        'issueDate': issueDate?.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
        'note': note,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'estimateStatus': estimateStatus,
      };
}

class SignatureImage {
  String? id;
  String? name;
  String? business;
  String? signatureImage;
  DateTime? createdAt;
  DateTime? updatedAt;

  SignatureImage({
    this.id,
    this.name,
    this.business,
    this.signatureImage,
    this.createdAt,
    this.updatedAt,
  });

  factory SignatureImage.fromJson(Map<String, dynamic> json) => SignatureImage(
        id: json['_id'],
        name: json['name'],
        business: json['business'],
        signatureImage: json['signatureImage'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
        'business': business,
        'signatureImage': signatureImage,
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
  int? v;

  Client({
    this.address,
    this.id,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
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
        v: json['__v'],
      );

  Map<String, dynamic> toJson() => {
        'address': address?.toJson(),
        '_id': id,
        'business': business,
        'name': name,
        'email': email,
        'mobileNumber': mobileNumber,
        '__v': v,
      };
}

// class ProductItem {
//   String? product;
//   String? productId;
//   String? quantity;
//   String? price;
//
//   ProductItem({
//     this.product,
//     this.productId,
//     this.quantity,
//     this.price,
//   });
//
//   factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
//         product: json["product"],
//         productId: json["productId"],
//         quantity: json["quantity"],
//         price: json["price"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "product": product,
//         "productId": productId,
//         "quantity": quantity,
//         "price": price,
//       };
// }

class ServiceItem {
  String? service;
  String? serviceId;
  String? priceWithDiscount;
  String? quantity;
  String? price;
  String? priceType;
  String? basePrice;
  Discount? discount;
  List<ProductTax>? taxes;

  ServiceItem({
    this.service,
    this.serviceId,
    this.quantity,
    this.priceWithDiscount,
    this.price,
    this.basePrice,
    this.discount,
    this.taxes,
    this.priceType,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) => ServiceItem(
        service: json['service'],
        serviceId: json['serviceId'],
        priceWithDiscount: json['priceWithDiscount'],
        quantity: json['quantity'],
        price: json['price'],
        priceType: json['priceType'],
        basePrice: json['basePrice'],
        discount: json['discount'] == null
            ? null
            : Discount.fromJson(json['discount']),
        taxes: json['taxes'] == null
            ? []
            : List<ProductTax>.from(
                json['taxes']!.map((x) => ProductTax.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'basePrice': basePrice,
        'discount': discount?.toJson(),
        'taxes': taxes == null
            ? []
            : List<dynamic>.from(taxes!.map((x) => x.toJson())),
        'service': service,
        'serviceId': serviceId,
        'quantity': quantity,
        'price': price,
        'priceWithDiscount': priceWithDiscount,
        'priceType': priceType,
      };
}
