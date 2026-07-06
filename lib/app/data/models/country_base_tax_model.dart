// To parse this JSON data, do
//
//     final countryBaseTaxModel = countryBaseTaxModelFromJson(jsonString);

import 'dart:convert';

import 'all_product_reaponse.dart';

CountryBaseTaxModel countryBaseTaxModelFromJson(String str) =>
    CountryBaseTaxModel.fromJson(json.decode(str));

String countryBaseTaxModelToJson(CountryBaseTaxModel data) =>
    json.encode(data.toJson());

class CountryBaseTaxModel {
  bool? status;
  String? message;
  List<ProductTax>? data;

  CountryBaseTaxModel({
    this.status,
    this.message,
    this.data,
  });

  factory CountryBaseTaxModel.fromJson(Map<String, dynamic> json) =>
      CountryBaseTaxModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<ProductTax>.from(
                json['data']!.map((x) => ProductTax.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}
