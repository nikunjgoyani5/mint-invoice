// To parse this JSON data, do
//
//     final batchModel = batchModelFromJson(jsonString);

import 'dart:convert';

import 'all_product_reaponse.dart';

BatchModel batchModelFromJson(String str) =>
    BatchModel.fromJson(json.decode(str));

String batchModelToJson(BatchModel data) => json.encode(data.toJson());

class BatchModel {
  bool? status;
  String? message;
  List<BatchData>? data;

  BatchModel({
    this.status,
    this.message,
    this.data,
  });

  factory BatchModel.fromJson(Map<String, dynamic> json) => BatchModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<BatchData>.from(
                json['data']!.map((x) => BatchData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class BatchData {
  String? id;
  String? business;
  Product? product;
  String? name;
  int? quantity;
  DateTime? expireDate;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  BatchData({
    this.id,
    this.business,
    this.product,
    this.name,
    this.quantity,
    this.expireDate,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory BatchData.fromJson(Map<String, dynamic> json) => BatchData(
        id: json['_id'],
        business: json['business'],
        product:
            json['product'] == null ? null : Product.fromJson(json['product']),
        name: json['name'],
        quantity: json['quantity'],
        expireDate: json['expireDate'] == null
            ? null
            : DateTime.parse(json['expireDate']),
        status: json['status'],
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
        'product': product?.toJson(),
        'name': name,
        'quantity': quantity,
        'expireDate': expireDate?.toIso8601String(),
        'status': status,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
