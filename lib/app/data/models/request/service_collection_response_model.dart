// To parse this JSON data, do
//
//     final allServiceCollectioResponseModel = allServiceCollectioResponseModelFromJson(jsonString);

import 'dart:convert';

import '../all_service_response_model.dart';

AllServiceCollectioResponseModel allServiceCollectioResponseModelFromJson(
        String str) =>
    AllServiceCollectioResponseModel.fromJson(json.decode(str));

String allServiceCollectioResponseModelToJson(
        AllServiceCollectioResponseModel data) =>
    json.encode(data.toJson());

class AllServiceCollectioResponseModel {
  bool? status;
  String? message;
  List<ServiceCollectionData>? data;

  AllServiceCollectioResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory AllServiceCollectioResponseModel.fromJson(
          Map<String, dynamic> json) =>
      AllServiceCollectioResponseModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<ServiceCollectionData>.from(
                json['data']!.map((x) => ServiceCollectionData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ServiceCollectionData {
  String? id;
  String? business;
  String? name;
  String? thumbnail;
  List<ServiceData>? services;
  bool? isSelected;
  DateTime? createdAt;
  DateTime? updatedAt;

  ServiceCollectionData({
    this.id,
    this.business,
    this.name,
    this.thumbnail,
    this.services,
    this.createdAt,
    this.isSelected = false,
    this.updatedAt,
  });

  factory ServiceCollectionData.fromJson(Map<String, dynamic> json) =>
      ServiceCollectionData(
        id: json['_id'],
        business: json['business'],
        name: json['name'],
        thumbnail: json['thumbnail'],
        services: json['services'] == null
            ? []
            : List<ServiceData>.from(
                json['services']!.map((x) => ServiceData.fromJson(x))),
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
        'name': name,
        'thumbnail': thumbnail,
        'services': services == null
            ? []
            : List<dynamic>.from(services!.map((x) => x.toJson())),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
