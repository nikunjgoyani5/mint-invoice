import 'dart:convert';

AllWaiterModel allWaiterModelFromJson(String str) =>
    AllWaiterModel.fromJson(json.decode(str));

String allWaiterModelToJson(AllWaiterModel data) => json.encode(data.toJson());

class AllWaiterModel {
  bool? status;
  String? message;
  List<WaiterData>? data;

  AllWaiterModel({
    this.status,
    this.message,
    this.data,
  });

  factory AllWaiterModel.fromJson(Map<String, dynamic> json) => AllWaiterModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<WaiterData>.from(
                json['data']!.map((x) => WaiterData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class WaiterData {
  String? id;
  String? business;
  String? name;
  int? v;

  WaiterData({
    this.id,
    this.business,
    this.name,
    this.v,
  });

  factory WaiterData.fromJson(Map<String, dynamic> json) => WaiterData(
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
