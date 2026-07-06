// To parse this JSON data, do
//
//     final typeWiseDataModel = typeWiseDataModelFromJson(jsonString);

import 'dart:convert';

TypeWiseDataModel typeWiseDataModelFromJson(String str) =>
    TypeWiseDataModel.fromJson(json.decode(str));

String typeWiseDataModelToJson(TypeWiseDataModel data) =>
    json.encode(data.toJson());

class TypeWiseDataModel {
  bool? status;
  String? message;
  Pagination? pagination;
  List<TypeWiseData>? data;

  TypeWiseDataModel({
    this.status,
    this.message,
    this.pagination,
    this.data,
  });

  factory TypeWiseDataModel.fromJson(Map<String, dynamic> json) =>
      TypeWiseDataModel(
        status: json['status'],
        message: json['message'],
        pagination: json['pagination'] == null
            ? null
            : Pagination.fromJson(json['pagination']),
        data: json['data'] == null
            ? []
            : List<TypeWiseData>.from(
                json['data']!.map((x) => TypeWiseData.fromJson(x))),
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

class TypeWiseData {
  String? itemId;
  String? itemName;
  String? client;
  String? vendorName;
  var total;
  String? issueDate;
  String? dueDate;
  String? status;
  String? templateUrl;

  TypeWiseData({
    this.itemId,
    this.itemName,
    this.client,
    this.vendorName,
    this.total,
    this.issueDate,
    this.dueDate,
    this.status,
    this.templateUrl,
  });

  factory TypeWiseData.fromJson(Map<String, dynamic> json) => TypeWiseData(
        itemId: json['itemId'],
        itemName: json['itemName'],
        vendorName: json['cliet'],
        client: json['client'],
        total: json['total'],
        issueDate: json['issueDate'],
        dueDate: json['dueDate'],
        status: json['status'],
        templateUrl: json['templateUrl'],
      );

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'itemName': itemName,
        'client': client,
        'cliet': vendorName,
        'total': total,
        'issueDate': issueDate,
        'dueDate': dueDate,
        'status': status,
        'templateUrl': templateUrl,
      };
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalCount;

  Pagination({
    this.currentPage,
    this.totalPages,
    this.totalCount,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json['currentPage'],
        totalPages: json['totalPages'],
        totalCount: json['totalCount'],
      );

  Map<String, dynamic> toJson() => {
        'currentPage': currentPage,
        'totalPages': totalPages,
        'totalCount': totalCount,
      };
}
