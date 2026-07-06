import 'dart:convert';

ClientDetailModel clientDetailModelFromJson(String str) =>
    ClientDetailModel.fromJson(json.decode(str));

String clientDetailModelToJson(ClientDetailModel data) =>
    json.encode(data.toJson());

class ClientDetailModel {
  bool? status;
  String? message;
  Data? data;
  TotalCount? totalCount;
  Amounts? amounts;

  ClientDetailModel({
    this.status,
    this.message,
    this.data,
    this.totalCount,
    this.amounts,
  });

  factory ClientDetailModel.fromJson(Map<String, dynamic> json) =>
      ClientDetailModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? null : Data.fromJson(json['data']),
        totalCount: json['totalCount'] == null
            ? null
            : TotalCount.fromJson(json['totalCount']),
        amounts:
            json['amounts'] == null ? null : Amounts.fromJson(json['amounts']),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.toJson(),
        'totalCount': totalCount?.toJson(),
        'amounts': amounts?.toJson(),
      };
}

class Amounts {
  var invoiceTotal;
  double? estimateTotal;
  var deliveryNoteTotal;

  Amounts({
    this.invoiceTotal,
    this.estimateTotal,
    this.deliveryNoteTotal,
  });

  factory Amounts.fromJson(Map<String, dynamic> json) => Amounts(
        invoiceTotal: json['invoiceTotal'],
        estimateTotal: json['estimateTotal']?.toDouble(),
        deliveryNoteTotal: json['deliveryNoteTotal'],
      );

  Map<String, dynamic> toJson() => {
        'invoiceTotal': invoiceTotal,
        'estimateTotal': estimateTotal,
        'deliveryNoteTotal': deliveryNoteTotal,
      };
}

class Data {
  Client? client;
  List<Invoice>? invoices;
  List<Estimate>? estimates;
  List<DeliveryNote>? deliveryNotes;

  Data({
    this.client,
    this.invoices,
    this.estimates,
    this.deliveryNotes,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        client: json['client'] == null ? null : Client.fromJson(json['client']),
        invoices: json['invoices'] == null
            ? []
            : List<Invoice>.from(
                json['invoices']!.map((x) => Invoice.fromJson(x))),
        estimates: json['estimates'] == null
            ? []
            : List<Estimate>.from(
                json['estimates']!.map((x) => Estimate.fromJson(x))),
        deliveryNotes: json['deliveryNotes'] == null
            ? []
            : List<DeliveryNote>.from(
                json['deliveryNotes']!.map((x) => DeliveryNote.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'client': client?.toJson(),
        'invoices': invoices == null
            ? []
            : List<dynamic>.from(invoices!.map((x) => x.toJson())),
        'estimates': estimates == null
            ? []
            : List<dynamic>.from(estimates!.map((x) => x.toJson())),
        'deliveryNotes': deliveryNotes == null
            ? []
            : List<dynamic>.from(deliveryNotes!.map((x) => x.toJson())),
      };
}

class Client {
  AddressAddress? address;
  String? id;
  String? business;
  String? name;
  String? email;
  String? mobileNumber;
  String? gstNumber;
  String? countryCode;
  String? phoneCode;
  num? billAmount;
  num? ledgerTotal;
  num? dueAmount;
  var v;

  Client({
    this.address,
    this.id,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
    this.gstNumber,
    this.countryCode,
    this.phoneCode,
    this.billAmount,
    this.ledgerTotal,
    this.dueAmount,
    this.v,
  });

  factory Client.fromJson(Map<String, dynamic> json) => Client(
        address: json['address'] == null
            ? null
            : AddressAddress.fromJson(json['address']),
        id: json['_id'],
        business: json['business'],
        name: json['name'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
        gstNumber: json['gstNumber'],
        countryCode: json['countryCode'],
        phoneCode: json['phoneCode'],
        billAmount: json['billAmount'],
        dueAmount: json['dueAmount'],
        ledgerTotal: json['ledgerTotal'],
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
        'countryCode': countryCode,
        'phoneCode': phoneCode,
        'billAmount': billAmount,
        'ledgerTotal': ledgerTotal,
        '__v': v,
      };
}

class AddressAddress {
  Geo? geo;
  String? street;
  String? city;
  String? state;
  String? postalCode;
  String? country;

  AddressAddress({
    this.geo,
    this.street,
    this.city,
    this.state,
    this.postalCode,
    this.country,
  });

  factory AddressAddress.fromJson(Map<String, dynamic> json) => AddressAddress(
    geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
    street: json['street'],
    city: json['city'],
    state: json['state'],
    postalCode: json['postalCode'],
    country: json['country'],
      );

  Map<String, dynamic> toJson() => {
    'geo': geo?.toJson(),
    'street': street,
    'city': city,
    'state': state,
    'postalCode': postalCode,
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

class DeliveryNote {
  String? id;
  String? business;
  String? client;
  String? deliveryNumber;
  DateTime? deliveryDate;
  DateTime? issueDate;
  String? orderNumber;
  String? deliveryType;
  String? note;
  String? thumbnail;
  List<Item>? productItems;
  String? total;
  String? delieveryStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? templateUrl;

  DeliveryNote({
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
    this.createdAt,
    this.delieveryStatus,
    this.updatedAt,
    this.templateUrl,
  });

  factory DeliveryNote.fromJson(Map<String, dynamic> json) => DeliveryNote(
        id: json['_id'],
        business: json['business'],
        client: json['client'],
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
        delieveryStatus: json['deliveryStatus'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        templateUrl: json['templateUrl'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'client': client,
        'delivery_number': deliveryNumber,
        'deliveryDate': deliveryDate?.toIso8601String(),
        'issue_date': issueDate?.toIso8601String(),
        'order_number': orderNumber,
        'delieveryStatus': delieveryStatus,
        'delivery_type': deliveryType,
        'note': note,
        'thumbnail': thumbnail,
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'total': total,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'templateUrl': templateUrl,
      };
}

class Item {
  String? product;
  String? quantity;
  String? price;
  String? id;
  String? service;

  Item({
    this.product,
    this.quantity,
    this.price,
    this.id,
    this.service,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        product: json['product'],
        quantity: json['quantity'],
        price: json['price'],
        id: json['_id'],
        service: json['service'],
      );

  Map<String, dynamic> toJson() => {
        'product': product,
        'quantity': quantity,
        'price': price,
        '_id': id,
        'service': service,
      };
}

class Estimate {
  String? id;
  String? businessDetail;
  List<String>? paymentDetail;
  bool? isSelectedCashPaymentMethod;
  String? estimateNumber;
  String? client;
  List<Item>? productItems;
  String? productSubTotal;
  String? serviceSubTotal;
  List<Item>? serviceItems;
  double? subtotal;
  String? discountType;
  DiscountAndChargeValue? discountAndChargeValue;
  double? total;
  var dueAmount;
  String? attachmentImage;
  String? signatureImage;
  DateTime? issueDate;
  DateTime? dueDate;
  String? note;
  String? estimateStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? templateUrl;

  Estimate({
    this.id,
    this.businessDetail,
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
    this.issueDate,
    this.dueDate,
    this.note,
    this.estimateStatus,
    this.createdAt,
    this.updatedAt,
    this.templateUrl,
  });

  factory Estimate.fromJson(Map<String, dynamic> json) => Estimate(
        id: json['_id'],
        businessDetail: json['businessDetail'],
        paymentDetail: json['paymentDetail'] == null
            ? []
            : List<String>.from(json['paymentDetail']!.map((x) => x)),
        isSelectedCashPaymentMethod: json['isSelectedCashPaymentMethod'],
        estimateNumber: json['estimateNumber'],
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
        subtotal: json['subtotal']?.toDouble(),
        discountType: json['discountType'],
        discountAndChargeValue: json['discountAndChargeValue'] == null
            ? null
            : DiscountAndChargeValue.fromJson(json['discountAndChargeValue']),
        total: json['total']?.toDouble(),
        dueAmount: json['dueAmount'],
        attachmentImage: json['attachmentImage'],
        signatureImage: json['signatureImage'],
        issueDate: json['issueDate'] == null
            ? null
            : DateTime.parse(json['issueDate']),
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        note: json['note'],
        estimateStatus: json['estimateStatus'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        templateUrl: json['templateUrl'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'businessDetail': businessDetail,
        'paymentDetail': paymentDetail == null
            ? []
            : List<dynamic>.from(paymentDetail!.map((x) => x)),
        'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
        'estimateNumber': estimateNumber,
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
        'dueAmount': dueAmount,
        'attachmentImage': attachmentImage,
        'signatureImage': signatureImage,
        'issueDate': issueDate?.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
        'note': note,
        'estimateStatus': estimateStatus,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'templateUrl': templateUrl,
      };
}

class DiscountAndChargeValue {
  var discount;
  var tax;
  var charges;
  var totalAmount;
  var grandTotalAmount;
  var discountAmount;
  var taxAmount;
  String? taxLbl;
  List<AllChargesList>? allChargesList;
  bool? isAddCharges;
  bool? isAddDiscount;
  var totalBalanceAmount;
  bool? isAddTax;
  String? id;
  var chargeAmount;
  String? chargeItem;
  var flatAmount;

  DiscountAndChargeValue({
    this.discount,
    this.tax,
    this.charges,
    this.totalAmount,
    this.grandTotalAmount,
    this.discountAmount,
    this.taxAmount,
    this.taxLbl,
    this.allChargesList,
    this.isAddCharges,
    this.isAddDiscount,
    this.totalBalanceAmount,
    this.isAddTax,
    this.id,
    this.chargeAmount,
    this.chargeItem,
    this.flatAmount,
  });

  factory DiscountAndChargeValue.fromJson(Map<String, dynamic> json) =>
      DiscountAndChargeValue(
        discount: json['discount'],
        tax: json['tax'],
        charges: json['charges'],
        totalAmount: json['totalAmount'],
        grandTotalAmount: json['grandTotalAmount'],
        discountAmount: json['discountAmount'],
        taxAmount: json['taxAmount'],
        taxLbl: json['taxLbl'],
        allChargesList: json['allChargesList'] == null
            ? []
            : List<AllChargesList>.from(
                json['allChargesList']!.map((x) => AllChargesList.fromJson(x))),
        isAddCharges: json['isAddCharges'],
        isAddDiscount: json['isAddDiscount'],
        totalBalanceAmount: json['totalBalanceAmount'],
        isAddTax: json['isAddTax'],
        id: json['_id'],
        chargeAmount: json['chargeAmount'],
        chargeItem: json['chargeItem'],
        flatAmount: json['flatAmount'],
      );

  Map<String, dynamic> toJson() => {
        'discount': discount,
        'tax': tax,
        'charges': charges,
        'totalAmount': totalAmount,
        'grandTotalAmount': grandTotalAmount,
        'discountAmount': discountAmount,
        'taxAmount': taxAmount,
        'taxLbl': taxLbl,
        'allChargesList': allChargesList == null
            ? []
            : List<dynamic>.from(allChargesList!.map((x) => x.toJson())),
        'isAddCharges': isAddCharges,
        'isAddDiscount': isAddDiscount,
        'totalBalanceAmount': totalBalanceAmount,
        'isAddTax': isAddTax,
        '_id': id,
        'chargeAmount': chargeAmount,
        'chargeItem': chargeItem,
        'flatAmount': flatAmount,
      };
}

class AllChargesList {
  String? chargeLbl;
  var amount;
  String? id;

  AllChargesList({
    this.chargeLbl,
    this.amount,
    this.id,
  });

  factory AllChargesList.fromJson(Map<String, dynamic> json) => AllChargesList(
        chargeLbl: json['chargeLbl'],
        amount: json['amount'],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'chargeLbl': chargeLbl,
        'amount': amount,
        '_id': id,
      };
}

class Invoice {
  String? id;
  String? businessDetail;
  List<String>? paymentDetail;
  bool? isSelectedCashPaymentMethod;
  String? invoiceNumber;
  String? invoiceStatus;
  String? client;
  List<Item>? productItems;
  String? productSubTotal;
  String? serviceSubTotal;
  List<Item>? serviceItems;
  var subtotal;
  String? discountType;
  DiscountAndChargeValue? discountAndChargeValue;
  var total;
  List<PartialPayment>? partialPayments;
  var dueAmount;
  String? attachmentImage;
  String? signatureImage;
  String? templateUrl;
  DateTime? issueDate;
  DateTime? dueDate;
  String? note;
  DateTime? createdAt;
  DateTime? updatedAt;

  Invoice({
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
    this.templateUrl,
    this.issueDate,
    this.dueDate,
    this.note,
    this.createdAt,
    this.updatedAt,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) => Invoice(
        id: json['_id'],
        businessDetail: json['businessDetail'],
        paymentDetail: json['paymentDetail'] == null
            ? []
            : List<String>.from(json['paymentDetail']!.map((x) => x)),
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
            : List<PartialPayment>.from(json['partialPayments']!
                .map((x) => PartialPayment.fromJson(x))),
        dueAmount: json['dueAmount'],
        attachmentImage: json['attachmentImage'],
        signatureImage: json['signatureImage'],
        templateUrl: json['templateUrl'],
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
            : List<dynamic>.from(partialPayments!.map((x) => x.toJson())),
        'dueAmount': dueAmount,
        'attachmentImage': attachmentImage,
        'signatureImage': signatureImage,
        'templateUrl': templateUrl,
        'issueDate': issueDate?.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
        'note': note,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class PartialPayment {
  var amount;
  String? paymentMethod;
  DateTime? date;
  String? transactionId;
  String? additionalNote;
  String? id;

  PartialPayment({
    this.amount,
    this.paymentMethod,
    this.date,
    this.transactionId,
    this.additionalNote,
    this.id,
  });

  factory PartialPayment.fromJson(Map<String, dynamic> json) => PartialPayment(
        amount: json['amount'],
        paymentMethod: json['paymentMethod'],
        date: json['date'] == null ? null : DateTime.parse(json['date']),
        transactionId: json['transactionId'],
        additionalNote: json['additionalNote'],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'paymentMethod': paymentMethod,
        'date': date?.toIso8601String(),
        'transactionId': transactionId,
        'additionalNote': additionalNote,
        '_id': id,
      };
}

class TotalCount {
  var invoices;
  var estimates;
  var deliveryNotes;

  TotalCount({
    this.invoices,
    this.estimates,
    this.deliveryNotes,
  });

  factory TotalCount.fromJson(Map<String, dynamic> json) => TotalCount(
        invoices: json['invoices'],
        estimates: json['estimates'],
        deliveryNotes: json['deliveryNotes'],
      );

  Map<String, dynamic> toJson() => {
        'invoices': invoices,
        'estimates': estimates,
        'deliveryNotes': deliveryNotes,
      };
}
