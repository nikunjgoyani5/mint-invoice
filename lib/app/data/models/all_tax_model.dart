// // To parse this JSON data, do
// //
// //     final allTax = allTaxFromJson(jsonString);
//
// import 'dart:convert';
//
// AllTax allTaxFromJson(String str) => AllTax.fromJson(json.decode(str));
//
// String allTaxToJson(AllTax data) => json.encode(data.toJson());
//
// class AllTax {
//   bool? status;
//   String? message;
//   List<TaxData>? data;
//
//   AllTax({
//     this.status,
//     this.message,
//     this.data,
//   });
//
//   factory AllTax.fromJson(Map<String, dynamic> json) => AllTax(
//         status: json["status"],
//         message: json["message"],
//         data: json["data"] == null
//             ? []
//             : List<TaxData>.from(json["data"]!.map((x) => TaxData.fromJson(x))),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "status": status,
//         "message": message,
//         "data": data == null
//             ? []
//             : List<dynamic>.from(data!.map((x) => x.toJson())),
//       };
// }
//
// class TaxData {
//   Tax? tax;
//   String? id;
//   String? business;
//   bool? applyTax;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//
//   TaxData({
//     this.tax,
//     this.id,
//     this.business,
//     this.applyTax,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory TaxData.fromJson(Map<String, dynamic> json) => TaxData(
//         tax: json["tax"] == null ? null : Tax.fromJson(json["tax"]),
//         id: json["_id"],
//         business: json["business"],
//         applyTax: json["apply_tax"],
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null
//             ? null
//             : DateTime.parse(json["updatedAt"]),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "tax": tax?.toJson(),
//         "_id": id,
//         "business": business,
//         "apply_tax": applyTax,
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//       };
// }
//
// class Tax {
//   String? name;
//   int? percentage;
//
//   Tax({
//     this.name,
//     this.percentage,
//   });
//
//   factory Tax.fromJson(Map<String, dynamic> json) => Tax(
//         name: json["name"],
//         percentage: json["percentage"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "name": name,
//         "percentage": percentage,
//       };
// }

// To parse this JSON data, do
//
//     final allTax = allTaxFromJson(jsonString);

import 'dart:convert';

AllTax allTaxFromJson(String str) => AllTax.fromJson(json.decode(str));

String allTaxToJson(AllTax data) => json.encode(data.toJson());

class AllTax {
  bool? status;
  String? message;
  Data? data;

  AllTax({
    this.status,
    this.message,
    this.data,
  });

  factory AllTax.fromJson(Map<String, dynamic> json) => AllTax(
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
  String? business;
  bool? applyTax;
  List<TaxData>? tax;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.business,
    this.applyTax,
    this.tax,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json['_id'],
        business: json['business'],
        applyTax: json['apply_tax'],
        tax: json['tax'] == null
            ? []
            : List<TaxData>.from(json['tax']!.map((x) => TaxData.fromJson(x))),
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
        'apply_tax': applyTax,
        'tax':
            tax == null ? [] : List<dynamic>.from(tax!.map((x) => x.toJson())),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class TaxData {
  bool? applyTax;
  String? id;
  String? name;
  double? percentage;
  // int? percentage;
  DateTime? beginsYear;

  TaxData({
    this.applyTax,
    this.id,
    this.name,
    this.percentage,
    this.beginsYear,
  });

  factory TaxData.fromJson(Map<String, dynamic> json) => TaxData(
        applyTax: json['apply_tax'],
        id: json['_id'],
        name: json['name'],
        percentage: double.parse(json['percentage'].toString()),
        beginsYear: json['begins_year'] == null
            ? null
            : DateTime.parse(json['begins_year']),
      );

  Map<String, dynamic> toJson() => {
        'apply_tax': applyTax,
        '_id': id,
        'name': name,
        'percentage': percentage,
        'begins_year': beginsYear?.toIso8601String(),
      };
}
