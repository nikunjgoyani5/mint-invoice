// To parse this JSON data, do
//
//     final createInvoiceModel = createInvoiceModelFromJson(jsonString);

import 'dart:convert';

import 'invoice_list_response_model.dart';

CreateInvoiceDataModel createInvoiceModelFromJson(String str) =>
    CreateInvoiceDataModel.fromJson(json.decode(str));

String createInvoiceModelToJson(CreateInvoiceDataModel data) =>
    json.encode(data.toJson());

class CreateInvoiceDataModel {
  bool? status;
  String? message;
  InvoiceData? data;
  String? templateUrl;

  CreateInvoiceDataModel({
    this.status,
    this.message,
    this.data,
    this.templateUrl,
  });

  factory CreateInvoiceDataModel.fromJson(Map<String, dynamic> json) =>
      CreateInvoiceDataModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? null : InvoiceData.fromJson(json['data']),
        templateUrl: json['templateUrl'],
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.toJson(),
        'templateUrl': templateUrl,
      };
}
