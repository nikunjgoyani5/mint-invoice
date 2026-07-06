// To parse this JSON data, do
//
//     final gstReportModel = gstReportModelFromJson(jsonString);

import 'dart:convert';

GstReportModel gstReportModelFromJson(String str) =>
    GstReportModel.fromJson(json.decode(str));

String gstReportModelToJson(GstReportModel data) => json.encode(data.toJson());

class GstReportModel {
  bool? status;
  String? message;
  List<GstReportData>? data;

  GstReportModel({
    this.status,
    this.message,
    this.data,
  });

  factory GstReportModel.fromJson(Map<String, dynamic> json) => GstReportModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<GstReportData>.from(
                json['data']!.map((x) => GstReportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class GstReportData {
  String? id;
  String? business;
  String? reportName;
  DateTime? fromDate;
  DateTime? endDate;
  String? csvFileUrl;
  String? pdfFileUrl;
  DateTime? createdAt;
  DateTime? updatedAt;

  GstReportData({
    this.id,
    this.business,
    this.reportName,
    this.fromDate,
    this.endDate,
    this.csvFileUrl,
    this.pdfFileUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory GstReportData.fromJson(Map<String, dynamic> json) => GstReportData(
        id: json['_id'],
        business: json['business'],
        reportName: json['reportName'],
        csvFileUrl: json['csvFileUrl'],
        pdfFileUrl: json['pdfFileUrl'],
        fromDate:
            json['fromDate'] == null ? null : DateTime.parse(json['fromDate']),
        endDate:
            json['endDate'] == null ? null : DateTime.parse(json['endDate']),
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
        'csvFileUrl': csvFileUrl,
        'pdfFileUrl': pdfFileUrl,
        'fromDate': fromDate?.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
