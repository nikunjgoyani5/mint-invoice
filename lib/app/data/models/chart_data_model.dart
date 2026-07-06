// To parse this JSON data, do
//
//     final signatureModel = signatureModelFromJson(jsonString);

import 'dart:convert';

ChartDataModel signatureModelFromJson(String str) =>
    ChartDataModel.fromJson(json.decode(str));

String signatureModelToJson(ChartDataModel data) => json.encode(data.toJson());

class ChartDataModel {
  bool? status;
  String? message;
  Data? data;

  ChartDataModel({
    this.status,
    this.message,
    this.data,
  });

  factory ChartDataModel.fromJson(Map<String, dynamic> json) => ChartDataModel(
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
  List<EGraphData>? invoiceGraphData;
  List<EGraphData>? estimateGraphData;

  Data({
    this.invoiceGraphData,
    this.estimateGraphData,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        invoiceGraphData: json['invoiceGraphData'] == null
            ? []
            : List<EGraphData>.from(
                json['invoiceGraphData']!.map((x) => EGraphData.fromJson(x))),
        estimateGraphData: json['estimateGraphData'] == null
            ? []
            : List<EGraphData>.from(
                json['estimateGraphData']!.map((x) => EGraphData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'invoiceGraphData': invoiceGraphData == null
            ? []
            : List<dynamic>.from(invoiceGraphData!.map((x) => x.toJson())),
        'estimateGraphData': estimateGraphData == null
            ? []
            : List<dynamic>.from(estimateGraphData!.map((x) => x.toJson())),
      };
}

class EGraphData {
  DateTime? label;
  int? value;

  EGraphData({
    this.label,
    this.value,
  });

  factory EGraphData.fromJson(Map<String, dynamic> json) => EGraphData(
        label:
            json['dateTime'] == null ? null : DateTime.parse(json['dateTime']),
        value: json['value'],
      );

  Map<String, dynamic> toJson() => {
        'dateTime': label?.toIso8601String(),
        'value': value,
      };
}
