
import 'dart:convert';

GetSupportModel getSupportModelFromJson(String str) => GetSupportModel.fromJson(json.decode(str));

String getSupportModelToJson(GetSupportModel data) => json.encode(data.toJson());

class GetSupportModel {
  bool? status;
  String? message;
  List<SupportData>? data;

  GetSupportModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetSupportModel.fromJson(Map<String, dynamic> json) => GetSupportModel(
    status: json['status'],
    message: json['message'],
    data: json['data'] == null ? [] : List<SupportData>.from(json['data']!.map((x) => SupportData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class SupportData {
  String? id;
  String? email;
  String? subject;
  String? description;
  String? status;
  String? userId;
  String? businessId;
  String? createdAt;
  String? updatedAt;
  int? v;

  SupportData({
    this.id,
    this.email,
    this.subject,
    this.description,
    this.status,
    this.userId,
    this.businessId,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SupportData.fromJson(Map<String, dynamic> json) => SupportData(
    id: json['_id'],
    email: json['email'],
    subject: json['subject'],
    description: json['description'],
    status: json['status'],
    userId: json['userId'],
    businessId: json['businessId'],
    createdAt: json['createdAt'],
    updatedAt: json['updatedAt'],
    v: json['__v'],
  );

  Map<String, dynamic> toJson() => {
    '_id': id,
    'email': email,
    'subject': subject,
    'description': description,
    'status': status,
    'userId': userId,
    'businessId': businessId,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    '__v': v,
  };
}
