// To parse this JSON data, do
//
//     final expenseModel = expenseModelFromJson(jsonString);

import 'dart:convert';

ExpenseModel expenseModelFromJson(String str) =>
    ExpenseModel.fromJson(json.decode(str));

String expenseModelToJson(ExpenseModel data) => json.encode(data.toJson());

class ExpenseModel {
  bool? status;
  String? message;
  List<ExpenseData>? data;

  ExpenseModel({
    this.status,
    this.message,
    this.data,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) => ExpenseModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<ExpenseData>.from(
                json['data']!.map((x) => ExpenseData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ExpenseData {
  String? id;
  String? business;
  String? expenceNumber;
  DateTime? expenceDate;
  String? vendorName;
  String? categories;
  DateTime? date;
  bool? isPaid;
  String? taxPercentage;
  String? taxAmount;
  String? description;
  String? thumbnail;
  DateTime? createdAt;
  DateTime? updatedAt;

  ExpenseData({
    this.id,
    this.business,
    this.expenceNumber,
    this.expenceDate,
    this.vendorName,
    this.categories,
    this.date,
    this.isPaid,
    this.taxPercentage,
    this.taxAmount,
    this.description,
    this.thumbnail,
    this.createdAt,
    this.updatedAt,
  });

  factory ExpenseData.fromJson(Map<String, dynamic> json) => ExpenseData(
        id: json['_id'],
        business: json['business'],
        expenceNumber: json['expense_number'],
        expenceDate: json['expense_date'] == null
            ? null
            : DateTime.parse(json['expense_date']),
        vendorName: json['vendor_name'],
        categories: json['categories'],
        date: json['date'] == null ? null : DateTime.parse(json['date']),
        isPaid: json['is_paid'],
        taxPercentage: json['tax_percentage'],
        taxAmount: json['tax_amount'],
        description: json['description'],
        thumbnail: json['thumbnail'],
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
        'expence_number': expenceNumber,
        'expence_date': expenceDate?.toIso8601String(),
        'vendor_name': vendorName,
        'categories': categories,
        'date': date?.toIso8601String(),
        'is_paid': isPaid,
        'tax_percentage': taxPercentage,
        'tax_amount': taxAmount,
        'description': description,
        'thumbnail': thumbnail,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
