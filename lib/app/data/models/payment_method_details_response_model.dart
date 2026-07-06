// To parse this JSON data, do
//
//     final paymentMethodDetailsModel = paymentMethodDetailsModelFromJson(jsonString);

import 'dart:convert';

PaymentMethodDetailsModel paymentMethodDetailsModelFromJson(String str) =>
    PaymentMethodDetailsModel.fromJson(json.decode(str));

String paymentMethodDetailsModelToJson(PaymentMethodDetailsModel data) =>
    json.encode(data.toJson());

class PaymentMethodDetailsModel {
  bool? status;
  String? message;
  Data? data;

  PaymentMethodDetailsModel({
    this.status,
    this.message,
    this.data,
  });

  factory PaymentMethodDetailsModel.fromJson(Map<String, dynamic> json) =>
      PaymentMethodDetailsModel(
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
  List<BankTransfer>? bankTransfer;
  List<Paypal>? paypal;
  List<Cheque>? cheque;
  List<OtherPayment>? otherPayments;
  bool? cash;

  Data({
    this.bankTransfer,
    this.paypal,
    this.cheque,
    this.otherPayments,
    this.cash,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        bankTransfer: json['bankTransfer'] == null
            ? []
            : List<BankTransfer>.from(
                json['bankTransfer']!.map((x) => BankTransfer.fromJson(x))),
        paypal: json['paypal'] == null
            ? []
            : List<Paypal>.from(json['paypal']!.map((x) => Paypal.fromJson(x))),
        cheque: json['cheque'] == null
            ? []
            : List<Cheque>.from(json['cheque']!.map((x) => Cheque.fromJson(x))),
        otherPayments: json['otherPayments'] == null
            ? []
            : List<OtherPayment>.from(
                json['otherPayments']!.map((x) => OtherPayment.fromJson(x))),
        cash: json['cash'],
      );

  Map<String, dynamic> toJson() => {
        'bankTransfer': bankTransfer == null
            ? []
            : List<dynamic>.from(bankTransfer!.map((x) => x.toJson())),
        'paypal': paypal == null
            ? []
            : List<dynamic>.from(paypal!.map((x) => x.toJson())),
        'cheque': cheque == null
            ? []
            : List<dynamic>.from(cheque!.map((x) => x.toJson())),
        'otherPayments': otherPayments == null
            ? []
            : List<dynamic>.from(otherPayments!.map((x) => x.toJson())),
        'cash': cash,
      };
}

class BankTransfer {
  String? id;
  String? bankName;
  String? branchName;
  String? accountNumber;
  String? ifscCode;
  String? accountHolderName;
  bool? isSelected;

  BankTransfer({
    this.id,
    this.bankName,
    this.branchName,
    this.accountNumber,
    this.ifscCode,
    this.accountHolderName,
    this.isSelected = false,
  });

  factory BankTransfer.fromJson(Map<String, dynamic> json) => BankTransfer(
        id: json['_id'],
        bankName: json['bankName'],
        branchName: json['branchName'],
        accountNumber: json['accountNumber'],
        ifscCode: json['IFSCCode'],
        accountHolderName: json['accountHolderName'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'bankName': bankName,
        'branchName': branchName,
        'accountNumber': accountNumber,
        'IFSCCode': ifscCode,
        'accountHolderName': accountHolderName,
      };
}

class Cheque {
  String? id;
  String? accountHolderName;
  String? chequeId;
  bool? isSelected;

  Cheque({
    this.id,
    this.accountHolderName,
    this.chequeId,
    this.isSelected = false,
  });

  factory Cheque.fromJson(Map<String, dynamic> json) => Cheque(
        id: json['_id'],
        accountHolderName: json['accountHolderName'],
        chequeId: json['chequeId'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'accountHolderName': accountHolderName,
        'chequeId': chequeId,
      };
}

class OtherPayment {
  String? id;
  String? mode;
  String? address;
  bool? isSelected;

  OtherPayment({
    this.id,
    this.mode,
    this.address,
    this.isSelected = false,
  });

  factory OtherPayment.fromJson(Map<String, dynamic> json) => OtherPayment(
        id: json['_id'],
        mode: json['mode'],
        address: json['address'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'mode': mode,
        'address': address,
      };
}

class Paypal {
  String? id;
  String? accountHolderName;
  String? paypalId;
  bool? isSelected;

  Paypal({
    this.id,
    this.accountHolderName,
    this.paypalId,
    this.isSelected = false,
  });

  factory Paypal.fromJson(Map<String, dynamic> json) => Paypal(
        id: json['_id'],
        accountHolderName: json['accountHolderName'],
        paypalId: json['id'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'accountHolderName': accountHolderName,
        'id': paypalId,
      };
}

class AllPaymentMethods {
  String? id;
  String? mode;
  String? address;
  bool? isSelected;
  String? accountHolderName;
  String? paypalId;
  String? chequeId;
  String? bankName;
  String? branchName;
  String? accountNumber;
  String? ifscCode;

  AllPaymentMethods({
    this.id,
    this.mode,
    this.address,
    this.isSelected = false,
    this.branchName,
    this.accountHolderName,
    this.paypalId,
    this.chequeId,
    this.bankName,
    this.accountNumber,
    this.ifscCode,
  });

  factory AllPaymentMethods.fromJson(Map<String, dynamic> json) =>
      AllPaymentMethods(
        id: json['_id'],
        mode: json['mode'],
        address: json['address'],
        branchName: json['branchName'],
        accountHolderName: json['accountHolderName'],
        paypalId: json['paypalId'],
        chequeId: json['chequeId'],
        bankName: json['bankName'],
        accountNumber: json['accountNumber'],
        ifscCode: json['ifscCode'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'mode': mode,
        'address': address,
        'branchName': branchName,
        'accountHolderName': accountHolderName,
        'paypalId': paypalId,
        'chequeId': chequeId,
        'bankName': bankName,
        'accountNumber': accountNumber,
        'ifscCode': ifscCode,
      };
}
