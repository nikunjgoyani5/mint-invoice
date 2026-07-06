// To parse this JSON data, do
//
//     final allProductCollectionResponseModel = allProductCollectionResponseModelFromJson(jsonString);

import 'dart:convert';

import 'all_product_reaponse.dart';

AllProductCollectionResponseModel allProductCollectionResponseModelFromJson(
        String str) =>
    AllProductCollectionResponseModel.fromJson(json.decode(str));

String allProductCollectionResponseModelToJson(
        AllProductCollectionResponseModel data) =>
    json.encode(data.toJson());

class AllProductCollectionResponseModel {
  bool? status;
  String? message;
  List<ProductCollectionData>? data;

  AllProductCollectionResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory AllProductCollectionResponseModel.fromJson(
          Map<String, dynamic> json) =>
      AllProductCollectionResponseModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<ProductCollectionData>.from(
                json['data']!.map((x) => ProductCollectionData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ProductCollectionData {
  String? id;
  String? business;
  String? name;
  String? thumbnail;
  List<Product>? products;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? easyAccess;

  ProductCollectionData({
    this.id,
    this.business,
    this.name,
    this.thumbnail,
    this.products,
    this.createdAt,
    this.updatedAt,
    this.easyAccess = false,
  });

  factory ProductCollectionData.fromJson(Map<String, dynamic> json) =>
      ProductCollectionData(
        id: json['_id'],
        business: json['business']!,
        name: json['name'],
        thumbnail: json['thumbnail'],
        products: json['products'] == null
            ? []
            : List<Product>.from(
                json['products']!.map((x) => Product.fromJson(x))),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
        easyAccess: json['easyAccess'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'name': name,
        'thumbnail': thumbnail,
        'products': products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'easyAccess': easyAccess,
      };
}
