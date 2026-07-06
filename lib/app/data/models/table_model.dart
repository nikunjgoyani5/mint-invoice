// To parse this JSON data, do
//
//     final allTableModel = allTableModelFromJson(jsonString);

import 'dart:convert';

AllTableModel allTableModelFromJson(String str) =>
    AllTableModel.fromJson(json.decode(str));

String allTableModelToJson(AllTableModel data) => json.encode(data.toJson());

class AllTableModel {
  bool? status;
  String? message;
  List<TableData>? data;

  AllTableModel({
    this.status,
    this.message,
    this.data,
  });

  factory AllTableModel.fromJson(Map<String, dynamic> json) => AllTableModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<TableData>.from(
                json['data']!.map((x) => TableData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class TableData {
  String? id;
  String? business;
  String? name;
  int? v;

  TableData({
    this.id,
    this.business,
    this.name,
    this.v,
  });

  factory TableData.fromJson(Map<String, dynamic> json) => TableData(
        id: json['_id'],
        business: json['business'],
        name: json['name'],
        v: json['__v'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'name': name,
        '__v': v,
      };
}
