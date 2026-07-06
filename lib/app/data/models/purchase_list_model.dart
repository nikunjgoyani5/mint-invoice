// // To parse this JSON data, do
// //
// //     final purchaseListModel = purchaseListModelFromJson(jsonString);
//
// import 'dart:convert';
//
// // import 'all_purchase_record_model.dart';
// import 'all_purchase_return_model.dart';
//
// PurchaseListModel purchaseListModelFromJson(String str) =>
//     PurchaseListModel.fromJson(json.decode(str));
//
// String purchaseListModelToJson(PurchaseListModel data) =>
//     json.encode(data.toJson());
//
// class PurchaseListModel {
//   bool? status;
//   String? message;
//   Data? data;
//
//   PurchaseListModel({
//     this.status,
//     this.message,
//     this.data,
//   });
//
//   factory PurchaseListModel.fromJson(Map<String, dynamic> json) =>
//       PurchaseListModel(
//         status: json['status'],
//         message: json['message'],
//         data: json['data'] == null ? null : Data.fromJson(json['data']),
//       );
//
//   Map<String, dynamic> toJson() => {
//         'status': status,
//         'message': message,
//         'data': data?.toJson(),
//       };
// }
//
// class Data {
//   List<PurchaseListData>? purchaseData;
//   int? paidAmount;
//   int? unpaidAmount;
//   int? totalamount;
//
//   Data({
//     this.purchaseData,
//     this.paidAmount,
//     this.unpaidAmount,
//     this.totalamount,
//   });
//
//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//         purchaseData: json['purchaseData'] == null
//             ? []
//             : List<PurchaseListData>.from(
//                 json['purchaseData']!.map((x) => PurchaseListData.fromJson(x))),
//         paidAmount: json['paidAmount'],
//         unpaidAmount: json['unpaidAmount'],
//         totalamount: json['totalamount'],
//       );
//
//   Map<String, dynamic> toJson() => {
//         'purchaseData': purchaseData == null
//             ? []
//             : List<dynamic>.from(purchaseData!.map((x) => x.toJson())),
//         'paidAmount': paidAmount,
//         'unpaidAmount': unpaidAmount,
//         'totalamount': totalamount,
//       };
// }
//
// class PurchaseListData {
//   String? id;
//   String? businessDetail;
//   bool? isSelectedCashPaymentMethod;
//   String? purchaseListNumber;
//   Client? client;
//   List<ProductItem>? productItems;
//   String? productSubTotal;
//   String? serviceSubTotal;
//   List<ServiceItem>? serviceItems;
//   int? subtotal;
//   String? discountType;
//   Map<String, dynamic>? discountAndChargeValue;
//   int? total;
//   int? dueAmount;
//   String? note;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//
//   PurchaseListData({
//     this.id,
//     this.businessDetail,
//     this.isSelectedCashPaymentMethod,
//     this.purchaseListNumber,
//     this.client,
//     this.productItems,
//     this.productSubTotal,
//     this.serviceSubTotal,
//     this.serviceItems,
//     this.subtotal,
//     this.discountType,
//     this.discountAndChargeValue,
//     this.total,
//     this.dueAmount,
//     this.note,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory PurchaseListData.fromJson(Map<String, dynamic> json) =>
//       PurchaseListData(
//         id: json['_id'],
//         businessDetail: json['businessDetail'],
//         isSelectedCashPaymentMethod: json['isSelectedCashPaymentMethod'],
//         purchaseListNumber: json['purchaseListNumber'],
//         client: json['client'] == null ? null : Client.fromJson(json['client']),
//         productItems: json['productItems'] == null
//             ? []
//             : List<ProductItem>.from(
//                 json['productItems']!.map((x) => ProductItem.fromJson(x))),
//         productSubTotal: json['productSubTotal'],
//         serviceSubTotal: json['serviceSubTotal'],
//         serviceItems: json['serviceItems'] == null
//             ? []
//             : List<ServiceItem>.from(
//                 json['serviceItems']!.map((x) => ServiceItem.fromJson(x))),
//         subtotal: json['subtotal'],
//         discountType: json['discountType'],
//         discountAndChargeValue: json['discountAndChargeValue'],
//         total: json['total'],
//         dueAmount: json['dueAmount'],
//         note: json['note'],
//         createdAt: json['createdAt'] == null
//             ? null
//             : DateTime.parse(json['createdAt']),
//         updatedAt: json['updatedAt'] == null
//             ? null
//             : DateTime.parse(json['updatedAt']),
//       );
//
//   Map<String, dynamic> toJson() => {
//         '_id': id,
//         'businessDetail': businessDetail,
//         'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
//         'purchaseListNumber': purchaseListNumber,
//         'client': client?.toJson(),
//         'productItems': productItems == null
//             ? []
//             : List<dynamic>.from(productItems!.map((x) => x.toJson())),
//         'productSubTotal': productSubTotal,
//         'serviceSubTotal': serviceSubTotal,
//         'serviceItems': serviceItems == null
//             ? []
//             : List<dynamic>.from(serviceItems!.map((x) => x.toJson())),
//         'subtotal': subtotal,
//         'discountType': discountType,
//         'discountAndChargeValue': discountAndChargeValue,
//         'total': total,
//         'dueAmount': dueAmount,
//         'note': note,
//         'createdAt': createdAt?.toIso8601String(),
//         'updatedAt': updatedAt?.toIso8601String(),
//       };
// }

/// *** *** NEW MODEL
library;

// To parse this JSON data, do
//
//     final purchaseListModel = purchaseListModelFromJson(jsonString);
//
// import 'dart:convert';
//
// PurchaseListModel purchaseListModelFromJson(String str) =>
//     PurchaseListModel.fromJson(json.decode(str));
//
// String purchaseListModelToJson(PurchaseListModel data) =>
//     json.encode(data.toJson());
//
// class PurchaseListModel {
//   bool? status;
//   String? message;
//   Data? data;
//
//   PurchaseListModel({
//     this.status,
//     this.message,
//     this.data,
//   });
//
//   factory PurchaseListModel.fromJson(Map<String, dynamic> json) =>
//       PurchaseListModel(
//         status: json["status"],
//         message: json["message"],
//         data: json["data"] == null ? null : Data.fromJson(json["data"]),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "status": status,
//         "message": message,
//         "data": data?.toJson(),
//       };
// }
//
// class Data {
//   List<PurchaseListData>? purchaseData;
//   int? totalamount;
//
//   Data({
//     this.purchaseData,
//     this.totalamount,
//   });
//
//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//         purchaseData: json["purchaseData"] == null
//             ? []
//             : List<PurchaseListData>.from(
//                 json["purchaseData"]!.map((x) => PurchaseListData.fromJson(x))),
//         totalamount: json["totalamount"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "purchaseData": purchaseData == null
//             ? []
//             : List<dynamic>.from(purchaseData!.map((x) => x.toJson())),
//         "totalamount": totalamount,
//       };
// }
//
// class PurchaseListData {
//   bool? isPaid;
//   String? id;
//   String? business;
//   String? purchaseListNumber;
//   Supplier? supplier;
//   List<ProductItem>? productItems;
//   String? productSubTotal;
//   int? subtotal;
//   int? total;
//   int? dueAmount;
//   DateTime? purchaseOrderDate;
//   String? note;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//
//   PurchaseListData({
//     this.isPaid,
//     this.id,
//     this.business,
//     this.purchaseListNumber,
//     this.supplier,
//     this.productItems,
//     this.productSubTotal,
//     this.subtotal,
//     this.total,
//     this.dueAmount,
//     this.purchaseOrderDate,
//     this.note,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory PurchaseListData.fromJson(Map<String, dynamic> json) =>
//       PurchaseListData(
//         isPaid: json["isPaid"],
//         id: json["_id"],
//         business: json["business"],
//         purchaseListNumber: json["purchaseListNumber"],
//         supplier: json["supplier"] == null
//             ? null
//             : Supplier.fromJson(json["supplier"]),
//         productItems: json["productItems"] == null
//             ? []
//             : List<ProductItem>.from(
//                 json["productItems"]!.map((x) => ProductItem.fromJson(x))),
//         productSubTotal: json["productSubTotal"],
//         subtotal: json["subtotal"],
//         total: json["total"],
//         dueAmount: json["dueAmount"],
//         purchaseOrderDate: json["purchaseOrderDate"] == null
//             ? null
//             : DateTime.parse(json["purchaseOrderDate"]),
//         note: json["note"],
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null
//             ? null
//             : DateTime.parse(json["updatedAt"]),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "isPaid": isPaid,
//         "_id": id,
//         "business": business,
//         "purchaseListNumber": purchaseListNumber,
//         "supplier": supplier?.toJson(),
//         "productItems": productItems == null
//             ? []
//             : List<dynamic>.from(productItems!.map((x) => x.toJson())),
//         "productSubTotal": productSubTotal,
//         "subtotal": subtotal,
//         "total": total,
//         "dueAmount": dueAmount,
//         "purchaseOrderDate": purchaseOrderDate?.toIso8601String(),
//         "note": note,
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//       };
// }
//
// class ProductItem {
//   String? product;
//   String? productId;
//   String? quantity;
//   String? price;
//   String? priceType;
//
//   ProductItem({
//     this.product,
//     this.productId,
//     this.quantity,
//     this.price,
//     this.priceType,
//   });
//
//   factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
//         product: json["product"],
//         productId: json["productId"],
//         quantity: json["quantity"],
//         price: json["price"],
//         priceType: json["priceType"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "product": product,
//         "productId": productId,
//         "quantity": quantity,
//         "price": price,
//         "priceType": priceType,
//       };
// }
//
// class Supplier {
//   String? id;
//   Address? address;
//   Business? business;
//   String? name;
//   String? email;
//   String? mobileNumber;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//
//   Supplier({
//     this.id,
//     this.address,
//     this.business,
//     this.name,
//     this.email,
//     this.mobileNumber,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory Supplier.fromJson(Map<String, dynamic> json) => Supplier(
//         id: json["_id"],
//         address:
//             json["address"] == null ? null : Address.fromJson(json["address"]),
//         business: json["business"] == null
//             ? null
//             : Business.fromJson(json["business"]),
//         name: json["name"],
//         email: json["email"],
//         mobileNumber: json["mobileNumber"],
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null
//             ? null
//             : DateTime.parse(json["updatedAt"]),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "_id": id,
//         "address": address?.toJson(),
//         "business": business?.toJson(),
//         "name": name,
//         "email": email,
//         "mobileNumber": mobileNumber,
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//       };
// }
//
// class Address {
//   String? street;
//   String? city;
//   String? state;
//   String? zipCode;
//   String? country;
//   Geo? geo;
//   String? postalCode;
//
//   Address({
//     this.street,
//     this.city,
//     this.state,
//     this.zipCode,
//     this.country,
//     this.geo,
//     this.postalCode,
//   });
//
//   factory Address.fromJson(Map<String, dynamic> json) => Address(
//         street: json["street"],
//         city: json["city"],
//         state: json["state"],
//         zipCode: json["zip-code"],
//         country: json["country"],
//         geo: json["geo"] == null ? null : Geo.fromJson(json["geo"]),
//         postalCode: json["postalCode"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "street": street,
//         "city": city,
//         "state": state,
//         "zip-code": zipCode,
//         "country": country,
//         "geo": geo?.toJson(),
//         "postalCode": postalCode,
//       };
// }
//
// class Geo {
//   String? lat;
//   String? long;
//
//   Geo({
//     this.lat,
//     this.long,
//   });
//
//   factory Geo.fromJson(Map<String, dynamic> json) => Geo(
//         lat: json["lat"],
//         long: json["long"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "lat": lat,
//         "long": long,
//       };
// }
//
// class Business {
//   AnnualRevenue? numberOfEmployee;
//   AnnualRevenue? annualRevenue;
//   Address? address;
//   String? id;
//   String? template;
//   String? user;
//   String? gstinNumber;
//   String? name;
//   String? email;
//   String? website;
//   int? mobileNumber;
//   String? industryType;
//   String? logo;
//   List<String>? productGroups;
//   List<String>? serviceGroups;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   bool? applyTax;
//   String? businessId;
//   String? taxId;
//   int? cellNumber;
//   int? faxNumber;
//
//   Business({
//     this.numberOfEmployee,
//     this.annualRevenue,
//     this.address,
//     this.id,
//     this.template,
//     this.user,
//     this.gstinNumber,
//     this.name,
//     this.email,
//     this.website,
//     this.mobileNumber,
//     this.industryType,
//     this.logo,
//     this.productGroups,
//     this.serviceGroups,
//     this.createdAt,
//     this.updatedAt,
//     this.applyTax,
//     this.businessId,
//     this.taxId,
//     this.cellNumber,
//     this.faxNumber,
//   });
//
//   factory Business.fromJson(Map<String, dynamic> json) => Business(
//         numberOfEmployee: json["numberOfEmployee"] == null
//             ? null
//             : AnnualRevenue.fromJson(json["numberOfEmployee"]),
//         annualRevenue: json["annualRevenue"] == null
//             ? null
//             : AnnualRevenue.fromJson(json["annualRevenue"]),
//         address:
//             json["address"] == null ? null : Address.fromJson(json["address"]),
//         id: json["_id"],
//         template: json["template"],
//         user: json["user"],
//         gstinNumber: json["gstinNumber"],
//         name: json["name"],
//         email: json["email"],
//         website: json["website"],
//         mobileNumber: json["mobileNumber"],
//         industryType: json["industryType"],
//         logo: json["logo"],
//         productGroups: json["productGroups"] == null
//             ? []
//             : List<String>.from(json["productGroups"]!.map((x) => x)),
//         serviceGroups: json["serviceGroups"] == null
//             ? []
//             : List<String>.from(json["serviceGroups"]!.map((x) => x)),
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null
//             ? null
//             : DateTime.parse(json["updatedAt"]),
//         applyTax: json["apply_tax"],
//         businessId: json["business_id"],
//         taxId: json["tax_id"],
//         cellNumber: json["cellNumber"],
//         faxNumber: json["faxNumber"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "numberOfEmployee": numberOfEmployee?.toJson(),
//         "annualRevenue": annualRevenue?.toJson(),
//         "address": address?.toJson(),
//         "_id": id,
//         "template": template,
//         "user": user,
//         "gstinNumber": gstinNumber,
//         "name": name,
//         "email": email,
//         "website": website,
//         "mobileNumber": mobileNumber,
//         "industryType": industryType,
//         "logo": logo,
//         "productGroups": productGroups == null
//             ? []
//             : List<dynamic>.from(productGroups!.map((x) => x)),
//         "serviceGroups": serviceGroups == null
//             ? []
//             : List<dynamic>.from(serviceGroups!.map((x) => x)),
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//         "apply_tax": applyTax,
//         "business_id": businessId,
//         "tax_id": taxId,
//         "cellNumber": cellNumber,
//         "faxNumber": faxNumber,
//       };
// }
//
// class AnnualRevenue {
//   Currency? currency;
//   String? rangeLabel;
//   int? minValue;
//   int? maxValue;
//
//   AnnualRevenue({
//     this.currency,
//     this.rangeLabel,
//     this.minValue,
//     this.maxValue,
//   });
//
//   factory AnnualRevenue.fromJson(Map<String, dynamic> json) => AnnualRevenue(
//         currency: json["currency"] == null
//             ? null
//             : Currency.fromJson(json["currency"]),
//         rangeLabel: json["rangeLabel"],
//         minValue: json["minValue"],
//         maxValue: json["maxValue"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "currency": currency?.toJson(),
//         "rangeLabel": rangeLabel,
//         "minValue": minValue,
//         "maxValue": maxValue,
//       };
// }
//
// class Currency {
//   String? code;
//   String? symbol;
//
//   Currency({
//     this.code,
//     this.symbol,
//   });
//
//   factory Currency.fromJson(Map<String, dynamic> json) => Currency(
//         code: json["code"],
//         symbol: json["symbol"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "code": code,
//         "symbol": symbol,
//       };
// }

/// *** *** *** NEW MODEL
// To parse this JSON data, do
//
//     final purchaseListModel = purchaseListModelFromJson(jsonString);

import 'dart:convert';

import 'all_business_info_response_model.dart';

PurchaseListModel purchaseListModelFromJson(String str) =>
    PurchaseListModel.fromJson(json.decode(str));

String purchaseListModelToJson(PurchaseListModel data) =>
    json.encode(data.toJson());

class PurchaseListModel {
  bool? status;
  String? message;
  Data? data;

  PurchaseListModel({
    this.status,
    this.message,
    this.data,
  });

  factory PurchaseListModel.fromJson(Map<String, dynamic> json) =>
      PurchaseListModel(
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
  List<PurchaseListData>? purchaseData;
  num? totalamount;
  num? clearAmount;
  num? unClearAmount;

  Data({
    this.purchaseData,
    this.totalamount,
    this.clearAmount,
    this.unClearAmount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        purchaseData: json['purchaseData'] == null
            ? []
            : List<PurchaseListData>.from(
                json['purchaseData']!.map((x) => PurchaseListData.fromJson(x))),
        totalamount: json['totalamount'],
        clearAmount: json['clearAmount'],
        unClearAmount: json['unClearAmount'],
      );

  Map<String, dynamic> toJson() => {
        'purchaseData': purchaseData == null
            ? []
            : List<dynamic>.from(purchaseData!.map((x) => x.toJson())),
        'totalamount': totalamount,
        'clearAmount': clearAmount,
        'unClearAmount': unClearAmount,
      };
}

class PurchaseListData {
  String? id;
  String? business;
  String? purchaseListNumber;
  Supplier? supplier;
  List<ProductItem>? productItems;
  String? productSubTotal;
  num? subtotal;
  num? total;
  num? dueAmount;
  DateTime? purchaseOrderDate;
  String? note;
  String? templateUrl;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  PurchaseListData({
    this.id,
    this.business,
    this.purchaseListNumber,
    this.supplier,
    this.productItems,
    this.productSubTotal,
    this.subtotal,
    this.total,
    this.dueAmount,
    this.templateUrl,
    this.purchaseOrderDate,
    this.note,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory PurchaseListData.fromJson(Map<String, dynamic> json) =>
      PurchaseListData(
        id: json['_id'],
        business: json['business'],
        purchaseListNumber: json['purchaseListNumber'],
        supplier: json['supplier'] == null
            ? null
            : Supplier.fromJson(json['supplier']),
        productItems: json['productItems'] == null
            ? []
            : List<ProductItem>.from(
                json['productItems']!.map((x) => ProductItem.fromJson(x))),
        productSubTotal: json['productSubTotal'],
        subtotal: json['subtotal'],
        templateUrl: json['templateUrl'],
        total: json['total'],
        dueAmount: json['dueAmount'],
        purchaseOrderDate: json['purchaseOrderDate'] == null
            ? null
            : DateTime.parse(json['purchaseOrderDate']),
        note: json['note'],
        status: json['status'],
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
        'purchaseListNumber': purchaseListNumber,
        'supplier': supplier?.toJson(),
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'productSubTotal': productSubTotal,
        'subtotal': subtotal,
        'total': total,
        'dueAmount': dueAmount,
        'templateUrl': templateUrl,
        'purchaseOrderDate': purchaseOrderDate?.toIso8601String(),
        'note': note,
        'status': status,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class ProductItem {
  String? product;
  String? productId;
  String? quantity;
  String? price;
  String? priceType;

  ProductItem({
    this.product,
    this.productId,
    this.quantity,
    this.price,
    this.priceType,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
        product: json['product'],
        productId: json['productId'],
        quantity: json['quantity'],
        price: json['price'],
        priceType: json['priceType'],
      );

  Map<String, dynamic> toJson() => {
        'product': product,
        'productId': productId,
        'quantity': quantity,
        'price': price,
        'priceType': priceType,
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

/*class Business {
  AnnualRevenue? numberOfEmployee;
  AnnualRevenue? annualRevenue;
  Address? address;
  String? id;
  String? template;
  String? user;
  String? gstinNumber;
  String? name;
  String? email;
  String? website;
  int? mobileNumber;
  String? industryType;
  String? logo;
  List<String>? productGroups;
  List<String>? serviceGroups;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? applyTax;
  String? businessId;
  String? taxId;
  int? cellNumber;
  int? faxNumber;

  Business({
    this.numberOfEmployee,
    this.annualRevenue,
    this.address,
    this.id,
    this.template,
    this.user,
    this.gstinNumber,
    this.name,
    this.email,
    this.website,
    this.mobileNumber,
    this.industryType,
    this.logo,
    this.productGroups,
    this.serviceGroups,
    this.createdAt,
    this.updatedAt,
    this.applyTax,
    this.businessId,
    this.taxId,
    this.cellNumber,
    this.faxNumber,
  });

  factory Business.fromJson(Map<String, dynamic> json) => Business(
        numberOfEmployee: json['numberOfEmployee'],
        annualRevenue: json['annualRevenue'] == null
            ? null
            : AnnualRevenue.fromJson(json['annualRevenue']),
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        id: json['_id'],
        template: json['template'],
        user: json['user'],
        gstinNumber: json['gstinNumber'],
        name: json['name'],
        email: json['email'],
        website: json['website'],
        mobileNumber: json['mobileNumber'],
        industryType: json['industryType'],
        logo: json['logo'],
        productGroups: json['productGroups'] == null
            ? []
            : List<String>.from(json['productGroups']!.map((x) => x)),
        serviceGroups: json['serviceGroups'] == null
            ? []
            : List<String>.from(json['serviceGroups']!.map((x) => x)),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        applyTax: json['apply_tax'],
        businessId: json['business_id'],
        taxId: json['tax_id'],
        cellNumber: json['cellNumber'],
        faxNumber: json['faxNumber'],
      );

  Map<String, dynamic> toJson() => {
        'numberOfEmployee': numberOfEmployee,
        'annualRevenue': annualRevenue?.toJson(),
        'address': address?.toJson(),
        '_id': id,
        'template': template,
        'user': user,
        'gstinNumber': gstinNumber,
        'name': name,
        'email': email,
        'website': website,
        'mobileNumber': mobileNumber,
        'industryType': industryType,
        'logo': logo,
        'productGroups': productGroups == null
            ? []
            : List<dynamic>.from(productGroups!.map((x) => x)),
        'serviceGroups': serviceGroups == null
            ? []
            : List<dynamic>.from(serviceGroups!.map((x) => x)),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'apply_tax': applyTax,
        'business_id': businessId,
        'tax_id': taxId,
        'cellNumber': cellNumber,
        'faxNumber': faxNumber,
      };
}*/

