// To parse this JSON data, do
//
//     final getSingleSalesReturnModel = getSingleSalesReturnModelFromJson(jsonString);

import 'dart:convert';

import 'all_sales_return_model.dart';

GetSingleSalesReturnModel getSingleSalesReturnModelFromJson(String str) =>
    GetSingleSalesReturnModel.fromJson(json.decode(str));

String getSingleSalesReturnModelToJson(GetSingleSalesReturnModel data) =>
    json.encode(data.toJson());

class GetSingleSalesReturnModel {
  bool? status;
  String? message;
  Data? data;

  GetSingleSalesReturnModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetSingleSalesReturnModel.fromJson(Map<String, dynamic> json) =>
      GetSingleSalesReturnModel(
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
  SalesName? salesName;
  String? salesReturnNumber;
  Client? client;
  List<SalesDatumProductItem>? productItems;
  String? productSubTotal;
  int? subtotal;
  int? total;
  DateTime? dueDate;
  DateTime? salesReturnDate;
  String? note;
  bool? isPaid;
  String? templateUrl;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.business,
    this.salesName,
    this.salesReturnNumber,
    this.client,
    this.productItems,
    this.productSubTotal,
    this.subtotal,
    this.total,
    this.dueDate,
    this.salesReturnDate,
    this.note,
    this.isPaid,
    this.templateUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json['_id'],
        business: json['business'],
        salesName: json['salesName'] == null
            ? null
            : SalesName.fromJson(json['salesName']),
        salesReturnNumber: json['salesReturnNumber'],
        client: json['client'] == null ? null : Client.fromJson(json['client']),
        productItems: json['productItems'] == null
            ? []
            : List<SalesDatumProductItem>.from(json['productItems']!
                .map((x) => SalesDatumProductItem.fromJson(x))),
        productSubTotal: json['productSubTotal'],
        subtotal: json['subtotal'],
        total: json['total'],
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        salesReturnDate: json['salesReturnDate'] == null
            ? null
            : DateTime.parse(json['salesReturnDate']),
        note: json['note'],
        isPaid: json['isPaid'],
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
        'business': business,
        'salesName': salesName?.toJson(),
        'salesReturnNumber': salesReturnNumber,
        'client': client?.toJson(),
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'productSubTotal': productSubTotal,
        'subtotal': subtotal,
        'total': total,
        'dueDate': dueDate?.toIso8601String(),
        'salesReturnDate': salesReturnDate?.toIso8601String(),
        'note': note,
        'isPaid': isPaid,
        'templateUrl': templateUrl,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class Client {
  Address? address;
  bool? isDeleted;
  String? id;
  Business? business;
  String? name;
  String? email;
  String? mobileNumber;
  String? countryCode;
  String? phoneCode;
  dynamic gstNumber;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? ledgerTotal;
  int? totalAmount;

  Client({
    this.address,
    this.isDeleted,
    this.id,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
    this.countryCode,
    this.phoneCode,
    this.gstNumber,
    this.createdAt,
    this.updatedAt,
    this.ledgerTotal,
    this.totalAmount,
  });

  factory Client.fromJson(Map<String, dynamic> json) => Client(
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        isDeleted: json['isDeleted'],
        id: json['_id'],
        business: json['business'] == null
            ? null
            : Business.fromJson(json['business']),
        name: json['name'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
        countryCode: json['countryCode'],
        phoneCode: json['phoneCode'],
        gstNumber: json['gstNumber'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        ledgerTotal: json['ledgerTotal'],
        totalAmount: json['totalAmount'],
      );

  Map<String, dynamic> toJson() => {
        'address': address?.toJson(),
        'isDeleted': isDeleted,
        '_id': id,
        'business': business?.toJson(),
        'name': name,
        'email': email,
        'mobileNumber': mobileNumber,
        'countryCode': countryCode,
        'phoneCode': phoneCode,
        'gstNumber': gstNumber,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'ledgerTotal': ledgerTotal,
        'totalAmount': totalAmount,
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

class Business {
  AnnualRevenue? annualRevenue;
  Address? address;
  String? id;
  String? user;
  String? tinNumber;
  String? fssaiNumber;
  String? gstinNumber;
  String? name;
  dynamic businessId;
  String? email;
  dynamic website;
  int? mobileNumber;
  dynamic faxNumber;
  dynamic cellNumber;
  dynamic industryType;
  bool? applyTax;
  dynamic taxId;
  dynamic numberOfEmployee;
  String? logo;
  String? countryCode;
  DateTime? createdAt;
  DateTime? updatedAt;

  Business({
    this.annualRevenue,
    this.address,
    this.id,
    this.user,
    this.tinNumber,
    this.fssaiNumber,
    this.gstinNumber,
    this.name,
    this.businessId,
    this.email,
    this.website,
    this.mobileNumber,
    this.faxNumber,
    this.cellNumber,
    this.industryType,
    this.applyTax,
    this.taxId,
    this.numberOfEmployee,
    this.logo,
    this.countryCode,
    this.createdAt,
    this.updatedAt,
  });

  factory Business.fromJson(Map<String, dynamic> json) => Business(
        annualRevenue: json['annualRevenue'] == null
            ? null
            : AnnualRevenue.fromJson(json['annualRevenue']),
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        id: json['_id'],
        user: json['user'],
        tinNumber: json['tinNumber'],
        fssaiNumber: json['fssaiNumber'],
        gstinNumber: json['gstinNumber'],
        name: json['name'],
        businessId: json['business_id'],
        email: json['email'],
        website: json['website'],
        mobileNumber: json['mobileNumber'],
        faxNumber: json['faxNumber'],
        cellNumber: json['cellNumber'],
        industryType: json['industryType'],
        applyTax: json['apply_tax'],
        taxId: json['tax_id'],
        numberOfEmployee: json['numberOfEmployee'],
        logo: json['logo'],
        countryCode: json['countryCode'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        'annualRevenue': annualRevenue?.toJson(),
        'address': address?.toJson(),
        '_id': id,
        'user': user,
        'tinNumber': tinNumber,
        'fssaiNumber': fssaiNumber,
        'gstinNumber': gstinNumber,
        'name': name,
        'business_id': businessId,
        'email': email,
        'website': website,
        'mobileNumber': mobileNumber,
        'faxNumber': faxNumber,
        'cellNumber': cellNumber,
        'industryType': industryType,
        'apply_tax': applyTax,
        'tax_id': taxId,
        'numberOfEmployee': numberOfEmployee,
        'logo': logo,
        'countryCode': countryCode,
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

// class ProductItem {
//   String? product;
//   String? quantity;
//   String? price;
//   String? id;
//   String? productId;
//   dynamic priceWithDiscount;
//
//   ProductItem({
//     this.product,
//     this.quantity,
//     this.price,
//     this.id,
//     this.productId,
//     this.priceWithDiscount,
//   });
//
//   factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
//         product: json["product"],
//         quantity: json["quantity"],
//         price: json["price"],
//         id: json["_id"],
//         productId: json["productId"],
//         priceWithDiscount: json["priceWithDiscount"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "product": product,
//         "quantity": quantity,
//         "price": price,
//         "_id": id,
//         "productId": productId,
//         "priceWithDiscount": priceWithDiscount,
//       };
// }

class SalesName {
  dynamic invoiceUrl;
  String? id;
  String? business;
  List<String>? paymentDetail;
  bool? isSelectedCashPaymentMethod;
  String? invoiceNumber;
  String? invoiceStatus;
  String? client;
  List<SalesDatumProductItem>? productItems;
  String? productSubTotal;
  double? subtotal;
  String? discountType;
  DiscountAndChargeValue? discountAndChargeValue;
  double? total;
  double? dueAmount;
  String? attachmentImage;
  String? signatureImage;
  bool? isDuplicate;
  DateTime? issueDate;
  DateTime? dueDate;
  String? note;
  String? templateUrl;
  double? subTotalClient;
  String? color;
  String? label;
  List<dynamic>? serviceItems;
  List<dynamic>? partialPayments;
  DateTime? createdAt;
  DateTime? updatedAt;

  SalesName({
    this.invoiceUrl,
    this.id,
    this.business,
    this.paymentDetail,
    this.isSelectedCashPaymentMethod,
    this.invoiceNumber,
    this.invoiceStatus,
    this.client,
    this.productItems,
    this.productSubTotal,
    this.subtotal,
    this.discountType,
    this.discountAndChargeValue,
    this.total,
    this.dueAmount,
    this.attachmentImage,
    this.signatureImage,
    this.isDuplicate,
    this.issueDate,
    this.dueDate,
    this.note,
    this.templateUrl,
    this.subTotalClient,
    this.color,
    this.label,
    this.serviceItems,
    this.partialPayments,
    this.createdAt,
    this.updatedAt,
  });

  factory SalesName.fromJson(Map<String, dynamic> json) => SalesName(
        invoiceUrl: json['InvoiceUrl'],
        id: json['_id'],
        business: json['business'],
        paymentDetail: json['paymentDetail'] == null
            ? []
            : List<String>.from(json['paymentDetail']!.map((x) => x)),
        isSelectedCashPaymentMethod: json['isSelectedCashPaymentMethod'],
        invoiceNumber: json['invoiceNumber'],
        invoiceStatus: json['invoiceStatus'],
        client: json['client'],
        productItems: json['productItems'] == null
            ? []
            : List<SalesDatumProductItem>.from(json['productItems']!
                .map((x) => SalesDatumProductItem.fromJson(x))),
        productSubTotal: json['productSubTotal'],
        subtotal: json['subtotal']?.toDouble(),
        discountType: json['discountType'],
        discountAndChargeValue: json['discountAndChargeValue'] == null
            ? null
            : DiscountAndChargeValue.fromJson(json['discountAndChargeValue']),
        total: json['total']?.toDouble(),
        dueAmount: json['dueAmount']?.toDouble(),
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
        subTotalClient: json['subTotalClient']?.toDouble(),
        color: json['color'],
        label: json['label'],
        serviceItems: json['serviceItems'] == null
            ? []
            : List<dynamic>.from(json['serviceItems']!.map((x) => x)),
        partialPayments: json['partialPayments'] == null
            ? []
            : List<dynamic>.from(json['partialPayments']!.map((x) => x)),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        'InvoiceUrl': invoiceUrl,
        '_id': id,
        'business': business,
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
        'subtotal': subtotal,
        'discountType': discountType,
        'discountAndChargeValue': discountAndChargeValue?.toJson(),
        'total': total,
        'dueAmount': dueAmount,
        'attachmentImage': attachmentImage,
        'signatureImage': signatureImage,
        'isDuplicate': isDuplicate,
        'issueDate': issueDate?.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
        'note': note,
        'templateUrl': templateUrl,
        'subTotalClient': subTotalClient,
        'color': color,
        'label': label,
        'serviceItems': serviceItems == null
            ? []
            : List<dynamic>.from(serviceItems!.map((x) => x)),
        'partialPayments': partialPayments == null
            ? []
            : List<dynamic>.from(partialPayments!.map((x) => x)),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class DiscountAndChargeValue {
  int? discount;
  int? tax;
  int? charges;
  double? totalAmount;
  double? grandTotalAmount;
  int? taxAmount;
  String? taxLbl;
  List<dynamic>? allChargesList;
  bool? isAddCharges;
  bool? isAddDiscount;
  double? totalBalanceAmount;
  bool? isAddTax;
  List<dynamic>? allTaxList;
  String? id;

  DiscountAndChargeValue({
    this.discount,
    this.tax,
    this.charges,
    this.totalAmount,
    this.grandTotalAmount,
    this.taxAmount,
    this.taxLbl,
    this.allChargesList,
    this.isAddCharges,
    this.isAddDiscount,
    this.totalBalanceAmount,
    this.isAddTax,
    this.allTaxList,
    this.id,
  });

  factory DiscountAndChargeValue.fromJson(Map<String, dynamic> json) =>
      DiscountAndChargeValue(
        discount: json['discount'],
        tax: json['tax'],
        charges: json['charges'],
        totalAmount: json['totalAmount']?.toDouble(),
        grandTotalAmount: json['grandTotalAmount']?.toDouble(),
        taxAmount: json['taxAmount'],
        taxLbl: json['taxLbl'],
        allChargesList: json['allChargesList'] == null
            ? []
            : List<dynamic>.from(json['allChargesList']!.map((x) => x)),
        isAddCharges: json['isAddCharges'],
        isAddDiscount: json['isAddDiscount'],
        totalBalanceAmount: json['totalBalanceAmount']?.toDouble(),
        isAddTax: json['isAddTax'],
        allTaxList: json['allTaxList'] == null
            ? []
            : List<dynamic>.from(json['allTaxList']!.map((x) => x)),
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'discount': discount,
        'tax': tax,
        'charges': charges,
        'totalAmount': totalAmount,
        'grandTotalAmount': grandTotalAmount,
        'taxAmount': taxAmount,
        'taxLbl': taxLbl,
        'allChargesList': allChargesList == null
            ? []
            : List<dynamic>.from(allChargesList!.map((x) => x)),
        'isAddCharges': isAddCharges,
        'isAddDiscount': isAddDiscount,
        'totalBalanceAmount': totalBalanceAmount,
        'isAddTax': isAddTax,
        'allTaxList': allTaxList == null
            ? []
            : List<dynamic>.from(allTaxList!.map((x) => x)),
        '_id': id,
      };
}
