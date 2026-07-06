// To parse this JSON data, do
//
//     final supplierDetailModel = supplierDetailModelFromJson(jsonString);

import 'dart:convert';

import 'all_business_info_response_model.dart';

SupplierDetailModel supplierDetailModelFromJson(String str) =>
    SupplierDetailModel.fromJson(json.decode(str));

String supplierDetailModelToJson(SupplierDetailModel data) =>
    json.encode(data.toJson());

class SupplierDetailModel {
  bool? status;
  String? message;
  Data? data;

  SupplierDetailModel({
    this.status,
    this.message,
    this.data,
  });

  factory SupplierDetailModel.fromJson(Map<String, dynamic> json) =>
      SupplierDetailModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? null : Data.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.toJson(),
      };
}

class Data {
  String? id;
  Address? address;
  BusinessInfo? business;
  String? name;
  String? email;
  String? mobileNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.address,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json['_id'],
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        business: json['business'] == null
            ? null
            : BusinessInfo.fromJson(json['business']),
        name: json['name'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'address': address?.toJson(),
        'business': business?.toJson(),
        'name': name,
        'email': email,
        'mobileNumber': mobileNumber,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class Address {
  String? street;
  String? city;
  String? state;
  String? zipCode;
  String? country;
  Geo? geo;
  String? postalCode;

  Address({
    this.street,
    this.city,
    this.state,
    this.zipCode,
    this.country,
    this.geo,
    this.postalCode,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        street: json['street'],
        city: json['city'],
        state: json['state'],
        zipCode: json['zip-code'],
        country: json['country'],
        geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
        postalCode: json['postalCode'],
      );

  Map<String, dynamic> toJson() => {
        'street': street,
        'city': city,
        'state': state,
        'zip-code': zipCode,
        'country': country,
        'geo': geo?.toJson(),
        'postalCode': postalCode,
      };
}

class Geo {
  String? lat;
  String? long;

  Geo({
    this.lat,
    this.long,
  });

  factory Geo.fromJson(Map<String, dynamic> json) => Geo(
        lat: json['lat'],
        long: json['long'],
      );

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'long': long,
      };
}
