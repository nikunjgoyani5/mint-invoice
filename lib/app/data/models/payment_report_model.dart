// To parse this JSON data, do
//
//     final paymentReportModel = paymentReportModelFromJson(jsonString);

import 'dart:convert';

PaymentReportModel paymentReportModelFromJson(String str) =>
    PaymentReportModel.fromJson(json.decode(str));

String paymentReportModelToJson(PaymentReportModel data) =>
    json.encode(data.toJson());

class PaymentReportModel {
  bool? status;
  String? message;
  List<PaymentReportData>? data;

  PaymentReportModel({
    this.status,
    this.message,
    this.data,
  });

  factory PaymentReportModel.fromJson(Map<String, dynamic> json) =>
      PaymentReportModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<PaymentReportData>.from(
                json['data']!.map((x) => PaymentReportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PaymentReportData {
  String? id;
  String? business;
  String? reportName;
  String? client;
  DateTime? fromDate;
  DateTime? endDate;
  String? reportType;
  List<String>? status;
  String? csvFileUrl;
  String? pdfFileUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? totalPaid;
  int? totalUnPaid;
  int? totalAmount;

  PaymentReportData({
    this.id,
    this.business,
    this.reportName,
    this.client,
    this.fromDate,
    this.endDate,
    this.reportType,
    this.status,
    this.csvFileUrl,
    this.pdfFileUrl,
    this.createdAt,
    this.updatedAt,
    this.totalPaid,
    this.totalUnPaid,
    this.totalAmount,
  });

  factory PaymentReportData.fromJson(Map<String, dynamic> json) =>
      PaymentReportData(
        id: json['_id'],
        business: json['business'],
        reportName: json['reportName'],
        client: json['client'],
        fromDate:
            json['fromDate'] == null ? null : DateTime.parse(json['fromDate']),
        endDate:
            json['endDate'] == null ? null : DateTime.parse(json['endDate']),
        reportType: json['reportType'],
        status: json['status'] == null
            ? []
            : List<String>.from(json['status']!.map((x) => x)),
        csvFileUrl: json['csvFileUrl'],
        pdfFileUrl: json['pdfFileUrl'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        totalPaid: json['totalPaid'],
        totalUnPaid: json['totalUnPaid'],
        totalAmount: json['totalAmount'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'reportName': reportName,
        'client': client,
        'fromDate': fromDate?.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
        'reportType': reportType,
        'status':
            status == null ? [] : List<dynamic>.from(status!.map((x) => x)),
        'csvFileUrl': csvFileUrl,
        'pdfFileUrl': pdfFileUrl,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'totalPaid': totalPaid,
        'totalUnPaid': totalUnPaid,
        'totalAmount': totalAmount,
      };
}
