// To parse this JSON data, do
//
//     final inventoryReportModel = inventoryReportModelFromJson(jsonString);

import 'dart:convert';

import 'all_product_reaponse.dart';

InventoryReportModel inventoryReportModelFromJson(String str) =>
    InventoryReportModel.fromJson(json.decode(str));

String inventoryReportModelToJson(InventoryReportModel data) =>
    json.encode(data.toJson());

class InventoryReportModel {
  bool? status;
  String? message;
  List<InventoryReportData>? data;

  InventoryReportModel({
    this.status,
    this.message,
    this.data,
  });

  factory InventoryReportModel.fromJson(Map<String, dynamic> json) =>
      InventoryReportModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<InventoryReportData>.from(
                json['data']!.map((x) => InventoryReportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class InventoryReportData {
  String? id;
  String? business;
  List<Product>? product;
  String? reportName;
  String? reportType;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? fromDate;
  DateTime? endDate;

  InventoryReportData({
    this.id,
    this.business,
    this.product,
    this.reportName,
    this.reportType,
    this.createdAt,
    this.updatedAt,
    this.fromDate,
    this.endDate,
  });

  factory InventoryReportData.fromJson(Map<String, dynamic> json) =>
      InventoryReportData(
        id: json['_id'],
        business: json['business'],
        product: json['product'] == null
            ? []
            : List<Product>.from(
                json['product']!.map((x) => Product.fromJson(x))),
        reportName: json['reportName'],
        reportType: json['reportType'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        fromDate:
            json['fromDate'] == null ? null : DateTime.parse(json['fromDate']),
        endDate:
            json['endDate'] == null ? null : DateTime.parse(json['endDate']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'product': product == null
            ? []
            : List<dynamic>.from(product!.map((x) => x.toJson())),
        'reportName': reportName,
        'reportType': reportType,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'fromDate': fromDate?.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
      };
}
