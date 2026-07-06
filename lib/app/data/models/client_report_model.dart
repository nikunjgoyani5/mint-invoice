// To parse this JSON data, do
//
//     final clientReportModel = clientReportModelFromJson(jsonString);

import 'dart:convert';

import 'all_clients_of_business_response_model.dart';

ClientReportModel clientReportModelFromJson(String str) =>
    ClientReportModel.fromJson(json.decode(str));

String clientReportModelToJson(ClientReportModel data) =>
    json.encode(data.toJson());

class ClientReportModel {
  bool? status;
  String? message;
  List<ClientReportData>? data;

  ClientReportModel({
    this.status,
    this.message,
    this.data,
  });

  factory ClientReportModel.fromJson(Map<String, dynamic> json) =>
      ClientReportModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<ClientReportData>.from(
                json['data']!.map((x) => ClientReportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ClientReportData {
  String? id;
  String? business;
  List<BusinessClient>? client;
  bool? clientWithNoSales;
  String? reportName;
  DateTime? fromDate;
  DateTime? endDate;
  String? reportType;
  String? csvFileUrl;
  String? pdfFileUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  ReportDate? reportDate;

  ClientReportData({
    this.id,
    this.business,
    this.client,
    this.clientWithNoSales,
    this.reportName,
    this.fromDate,
    this.endDate,
    this.reportType,
    this.csvFileUrl,
    this.pdfFileUrl,
    this.createdAt,
    this.updatedAt,
    this.reportDate,
  });

  factory ClientReportData.fromJson(Map<String, dynamic> json) =>
      ClientReportData(
        id: json['_id'],
        business: json['business']!,
        client: json['client'] == null
            ? []
            : List<BusinessClient>.from(
                json['client']!.map((x) => BusinessClient.fromJson(x))),
        clientWithNoSales: json['clientWithNoSales'],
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
        reportDate: json['reportDate'] == null
            ? null
            : ReportDate.fromJson(json['reportDate']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'client': client == null
            ? []
            : List<dynamic>.from(client!.map((x) => x.toJson())),
        'clientWithNoSales': clientWithNoSales,
        'reportName': reportName,
        'fromDate': fromDate?.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
        'reportType': reportType,
        'csvFileUrl': csvFileUrl,
        'pdfFileUrl': pdfFileUrl,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'reportDate': reportDate?.toJson(),
      };
}

class ReportDate {
  int? totalPaid;
  int? totalUnPaid;
  int? totalAmount;

  ReportDate({
    this.totalPaid,
    this.totalUnPaid,
    this.totalAmount,
  });

  factory ReportDate.fromJson(Map<String, dynamic> json) => ReportDate(
        totalPaid: json['totalPaid'],
        totalUnPaid: json['totalUnPaid'],
        totalAmount: json['totalAmount'],
      );

  Map<String, dynamic> toJson() => {
        'totalPaid': totalPaid,
        'totalUnPaid': totalUnPaid,
        'totalAmount': totalAmount,
      };
}
