// To parse this JSON data, do
//
//     final countryBaseTaxModel = countryBaseTaxModelFromJson(jsonString);

import 'dart:convert';

UnitModel countryBaseTaxModelFromJson(String str) =>
    UnitModel.fromJson(json.decode(str));

String countryBaseTaxModelToJson(UnitModel data) => json.encode(data.toJson());

class UnitModel {
  bool? status;
  String? message;
  List<UnitData>? data;

  UnitModel({
    this.status,
    this.message,
    this.data,
  });

  factory UnitModel.fromJson(Map<String, dynamic> json) => UnitModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<UnitData>.from(
                json['data']!.map((x) => UnitData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class UnitData {
  String? id;
  String? unit;
  String? symbol;

  UnitData({
    this.id,
    this.unit,
    this.symbol,
  });

  factory UnitData.fromJson(Map<String, dynamic> json) => UnitData(
        id: json['_id'],
        unit: json['unit'],
        symbol: json['symbol'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'unit': unit,
        'symbol': symbol,
      };
}
