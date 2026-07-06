// To parse this JSON data, do
//
//     final lossReportModel = lossReportModelFromJson(jsonString);

import 'dart:convert';

LossReportModel lossReportModelFromJson(String str) =>
    LossReportModel.fromJson(json.decode(str));

String lossReportModelToJson(LossReportModel data) =>
    json.encode(data.toJson());

class LossReportModel {
  bool? status;
  String? message;
  List<LossReportData>? data;

  LossReportModel({
    this.status,
    this.message,
    this.data,
  });

  factory LossReportModel.fromJson(Map<String, dynamic> json) =>
      LossReportModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<LossReportData>.from(
                json['data']!.map((x) => LossReportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class LossReportData {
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

  LossReportData({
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
  });

  factory LossReportData.fromJson(Map<String, dynamic> json) => LossReportData(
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
      };
}
