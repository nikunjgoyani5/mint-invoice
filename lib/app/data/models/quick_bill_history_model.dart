// To parse this JSON data, do
//
//     final quickBillHistoryModel = quickBillHistoryModelFromJson(jsonString);

import 'dart:convert';

import 'quick_bill_model.dart';

QuickBillHistoryModel quickBillHistoryModelFromJson(String str) =>
    QuickBillHistoryModel.fromJson(json.decode(str));

String quickBillHistoryModelToJson(QuickBillHistoryModel data) =>
    json.encode(data.toJson());

class QuickBillHistoryModel {
  bool? status;
  String? message;
  Pagination? pagination;
  List<QuickBillData>? data;

  QuickBillHistoryModel({
    this.status,
    this.message,
    this.pagination,
    this.data,
  });

  factory QuickBillHistoryModel.fromJson(Map<String, dynamic> json) =>
      QuickBillHistoryModel(
        status: json['status'],
        message: json['message'],
        pagination: json['pagination'] == null
            ? null
            : Pagination.fromJson(json['pagination']),
        data: json['data'] == null
            ? []
            : List<QuickBillData>.from(
                json['data']!.map((x) => QuickBillData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'pagination': pagination?.toJson(),
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Pagination {
  int? currentPage;
  int? rowsPerPage;
  int? totalCount;
  int? totalPages;

  Pagination({
    this.currentPage,
    this.rowsPerPage,
    this.totalCount,
    this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json['currentPage'],
        rowsPerPage: json['rowsPerPage'],
        totalCount: json['totalCount'],
        totalPages: json['totalPages'],
      );

  Map<String, dynamic> toJson() => {
        'currentPage': currentPage,
        'rowsPerPage': rowsPerPage,
        'totalCount': totalCount,
        'totalPages': totalPages,
      };
}
