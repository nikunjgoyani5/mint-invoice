import 'dart:convert';

LedgerList ledgerDataFromJson(String str) =>
    LedgerList.fromJson(json.decode(str));

String ledgerDataToJson(LedgerList data) => json.encode(data.toJson());

class LedgerList {
  bool? status;
  String? message;
  List<LedgerData>? data;
  num? totalAmount;
  num? dueAmount;

  LedgerList(
      {this.status, this.message, this.data, this.totalAmount, this.dueAmount});

  factory LedgerList.fromJson(Map<String, dynamic> json) => LedgerList(
        status: json['status'],
        message: json['message'],
        totalAmount: json['totalAmount'],
        dueAmount: json['dueAmount'],
        data: json['data'] == null
            ? []
            : List<LedgerData>.from(
                json['data']!.map((x) => LedgerData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'totalAmount': totalAmount,
        'dueAmount': dueAmount,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class LedgerData {
  String? id;
  String? paymentId;
  String? client;
  DateTime? paymentDate;
  String? paymentType;
  num? amount;
  num? dueAmount;
  String? type;
  String? templateUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  num? index;
  LedgerInvoiceData? invoice;

  LedgerData({
    this.id,
    this.paymentId,
    this.client,
    this.paymentDate,
    this.paymentType,
    this.amount,
    this.dueAmount,
    this.type,
    this.templateUrl,
    this.createdAt,
    this.updatedAt,
    this.index,
    this.invoice,
  });

  factory LedgerData.fromJson(Map<String, dynamic> json) => LedgerData(
        id: json['_id'],
        paymentId: json['paymentId'],
        client: json['client'],
        paymentDate: json['paymentDate'] == null
            ? null
            : DateTime.parse(json['paymentDate']),
        paymentType: json['paymentType'],
        amount: json['amount'],
        dueAmount: json['dueAmount'],
        type: json['type'],
        templateUrl: json['templateUrl'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        index: json['index'],
        invoice: json['invoice'] == null
            ? null
            : LedgerInvoiceData.fromJson(json['invoice']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'paymentId': paymentId,
        'client': client,
        'paymentDate': paymentDate?.toIso8601String(),
        'paymentType': paymentType,
        'amount': amount,
        'dueAmount': dueAmount,
        'type': type,
        'templateUrl': templateUrl,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'index': index,
        'invoice': invoice?.toJson(),
      };
}

class LedgerInvoiceData {
  String? id;
  String? invoiceNumber;
  num? subtotal;
  DateTime? createdAt;

  LedgerInvoiceData({
    this.id,
    this.invoiceNumber,
    this.subtotal,
    this.createdAt,
  });

  factory LedgerInvoiceData.fromJson(Map<String, dynamic> json) =>
      LedgerInvoiceData(
        id: json['_id'],
        invoiceNumber: json['invoiceNumber'],
        subtotal: json['subtotal'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'invoiceNumber': invoiceNumber,
        'subtotal': subtotal,
        'createdAt': createdAt?.toIso8601String(),
      };
}

class TotalAmount {
  String? id;
  num? totalAmount;

  TotalAmount({
    this.id,
    this.totalAmount,
  });

  factory TotalAmount.fromJson(Map<String, dynamic> json) => TotalAmount(
        id: json['_id'],
        totalAmount: json['totalAmount'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'totalAmount': totalAmount,
      };
}
