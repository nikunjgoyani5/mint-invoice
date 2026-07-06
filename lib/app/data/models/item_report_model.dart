// To parse this JSON data, do
//
//     final itemReportModel = itemReportModelFromJson(jsonString);

import 'dart:convert';

import 'all_product_reaponse.dart';
import 'client_detail_model.dart';

ItemReportModel itemReportModelFromJson(String str) =>
    ItemReportModel.fromJson(json.decode(str));

String itemReportModelToJson(ItemReportModel data) =>
    json.encode(data.toJson());

class ItemReportModel {
  bool? status;
  String? message;
  List<ItemReportData>? data;

  ItemReportModel({
    this.status,
    this.message,
    this.data,
  });

  factory ItemReportModel.fromJson(Map<String, dynamic> json) =>
      ItemReportModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<ItemReportData>.from(
                json['data']!.map((x) => ItemReportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ItemReportData {
  String? id;
  String? business;
  Client? client;
  List<Product>? product;
  String? reportName;
  DateTime? fromDate;
  DateTime? endDate;
  String? reportType;
  String? csvFileUrl;
  String? pdfFileUrl;
  DateTime? createdAt;
  DateTime? updatedAt;

  ItemReportData({
    this.id,
    this.business,
    this.client,
    this.product,
    this.reportName,
    this.fromDate,
    this.endDate,
    this.reportType,
    this.csvFileUrl,
    this.pdfFileUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory ItemReportData.fromJson(Map<String, dynamic> json) => ItemReportData(
        id: json['_id'],
        business: json['business'],
        client: json['client'] == null ? null : Client.fromJson(json['client']),
        product: json['product'] == null
            ? []
            : List<Product>.from(
                json['product']!.map((x) => Product.fromJson(x))),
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
        'client': client?.toJson(),
        'product': product == null
            ? []
            : List<dynamic>.from(product!.map((x) => x.toJson())),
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
