// To parse this JSON data, do
//
//     final signatureModel = signatureModelFromJson(jsonString);

import 'dart:convert';

SignatureModel signatureModelFromJson(String str) =>
    SignatureModel.fromJson(json.decode(str));

String signatureModelToJson(SignatureModel data) => json.encode(data.toJson());

class SignatureModel {
  bool? status;
  String? message;
  List<SignatureData>? data;

  SignatureModel({
    this.status,
    this.message,
    this.data,
  });

  factory SignatureModel.fromJson(Map<String, dynamic> json) => SignatureModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<SignatureData>.from(
                json['data']!.map((x) => SignatureData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class SignatureData {
  String? id;
  String? name;
  String? business;
  String? signatureImage;
  DateTime? createdAt;
  DateTime? updatedAt;

  SignatureData({
    this.id,
    this.name,
    this.business,
    this.signatureImage,
    this.createdAt,
    this.updatedAt,
  });

  factory SignatureData.fromJson(Map<String, dynamic> json) => SignatureData(
        id: json['_id'],
        name: json['name'],
        business: json['business'],
        signatureImage: json['signatureImage'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
        'business': business,
        'signatureImage': signatureImage,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
