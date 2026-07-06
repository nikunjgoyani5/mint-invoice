// To parse this JSON data, do
//
//     final salesReportModel = salesReportModelFromJson(jsonString);

import 'dart:convert';

SalesReportModel salesReportModelFromJson(String str) =>
    SalesReportModel.fromJson(json.decode(str));

String salesReportModelToJson(SalesReportModel data) =>
    json.encode(data.toJson());

class SalesReportModel {
  bool? status;
  String? message;
  List<SalesReportData>? data;

  SalesReportModel({
    this.status,
    this.message,
    this.data,
  });

  factory SalesReportModel.fromJson(Map<String, dynamic> json) =>
      SalesReportModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<SalesReportData>.from(
                json['data']!.map((x) => SalesReportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class SalesReportData {
  String? id;
  String? business;
  String? reportName;
  DateTime? fromDate;
  DateTime? endDate;
  String? reportType;
  String? csvFileUrl;
  String? pdfFileUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? totalPaid;
  int? totalUnPaid;
  int? totalAmount;

  SalesReportData({
    this.id,
    this.business,
    this.reportName,
    this.fromDate,
    this.endDate,
    this.reportType,
    this.csvFileUrl,
    this.pdfFileUrl,
    this.createdAt,
    this.updatedAt,
    this.totalPaid,
    this.totalUnPaid,
    this.totalAmount,
  });

  factory SalesReportData.fromJson(Map<String, dynamic> json) =>
      SalesReportData(
        id: json['_id'],
        business: json['business'],
        reportName: json['reportName'],
        fromDate:
            json['fromDate'] == null ? null : DateTime.parse(json['fromDate']),
        endDate:
            json['endDate'] == null ? null : DateTime.parse(json['endDate']),
        reportType: json['reportType'],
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
        'fromDate': fromDate?.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
        'reportType': reportType,
        'csvFileUrl': csvFileUrl,
        'pdfFileUrl': pdfFileUrl,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'totalPaid': totalPaid,
        'totalUnPaid': totalUnPaid,
        'totalAmount': totalAmount,
      };
}
