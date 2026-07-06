// import '../../../exports.dart';
//
// class AllClientsOfBusinessDTO {
//   final bool? status;
//   final String? message;
//   final List<BusinessClient>? data;
//
//   AllClientsOfBusinessDTO({
//     this.status,
//     this.message,
//     this.data,
//   });
//
//   factory AllClientsOfBusinessDTO.fromJson(Map<String, dynamic> json) =>
//       AllClientsOfBusinessDTO(
//         status: json['status'],
//         message: json['message'],
//         data: json['data'] == null
//             ? []
//             : List<BusinessClient>.from(
//                 json['data']!.map((x) => BusinessClient.fromJson(x))),
//       );
//
//   Map<String, dynamic> toJson() => {
//         'status': status,
//         'message': message,
//         'data': data == null
//             ? []
//             : List<dynamic>.from(data!.map((x) => x.toJson())),
//       };
// }
//
// class BusinessClient {
//   Address? address;
//   String? id;
//   String? business;
//   String? name;
//   String? email;
//   String? mobileNumber;
//   int? v;
//   int? totalInvoices;
//   int? totalAmount;
//
//   BusinessClient({
//     this.address,
//     this.id,
//     this.business,
//     this.name,
//     this.email,
//     this.mobileNumber,
//     this.v,
//     this.totalInvoices,
//     this.totalAmount,
//   });
//
//   factory BusinessClient.fromJson(Map<String, dynamic> json) => BusinessClient(
//         address:
//             json['address'] == null ? null : Address.fromJson(json['address']),
//         id: json['_id'],
//         business: json['business'],
//         name: json['name'],
//         email: json['email'],
//         mobileNumber: json['mobileNumber'],
//         v: json['__v'],
//         totalInvoices: json['totalInvoices'],
//         totalAmount: json['totalAmount'],
//       );
//
//   Map<String, dynamic> toJson() => {
//         'address': address?.toJson(),
//         '_id': id,
//         'business': business,
//         'name': name,
//         'email': email,
//         'mobileNumber': mobileNumber,
//         '__v': v,
//         'totalInvoices': totalInvoices,
//         'totalAmount': totalAmount,
//       };
// }

/// == == == NEW MODEL * AFTER ADD GST NUMBER
library;

import 'dart:convert';
import 'all_business_info_response_model.dart';

AllClientsOfBusinessDTO allClientsOfBusinessDtoFromJson(String str) =>
    AllClientsOfBusinessDTO.fromJson(json.decode(str));

String allClientsOfBusinessDtoToJson(AllClientsOfBusinessDTO data) =>
    json.encode(data.toJson());

class AllClientsOfBusinessDTO {
  bool? status;
  String? message;
  List<BusinessClient>? data;

  AllClientsOfBusinessDTO({
    this.status,
    this.message,
    this.data,
  });

  factory AllClientsOfBusinessDTO.fromJson(Map<String, dynamic> json) =>
      AllClientsOfBusinessDTO(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<BusinessClient>.from(
                json['data']!.map((x) => BusinessClient.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class BusinessClient {
  Address? address;
  String? gstNumber;
  String? id;
  String? business;
  String? name;
  String? email;
  String? mobileNumber;
  int? v;
  int? totalInvoices;
  num? totalAmount;
  num? ledgerTotalAmount;
  bool? isPhoneBook;
  String? countryCode;
  String? phoneCode;

  BusinessClient({
    this.address,
    this.gstNumber,
    this.id,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
    this.v,
    this.totalInvoices,
    this.ledgerTotalAmount,
    this.totalAmount,
    this.countryCode = 'IN',
    this.phoneCode = '91',
    this.isPhoneBook = false,
  });

  factory BusinessClient.fromJson(Map<String, dynamic> json) => BusinessClient(
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        gstNumber: json['gstNumber'],
        id: json['_id'],
        business: json['business'],
        name: json['name'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
        v: json['__v'],
        totalInvoices: json['totalInvoices'],
        ledgerTotalAmount: json['ledgerTotal'],
        countryCode: json['countryCode'],
        phoneCode: json['phoneCode'],
        totalAmount: json['totalAmount'],
      );

  Map<String, dynamic> toJson() => {
        'address': address?.toJson(),
        'gstNumber': gstNumber,
        '_id': id,
        'business': business,
        'name': name,
        'email': email,
        'mobileNumber': mobileNumber,
        '__v': v,
        'totalInvoices': totalInvoices,
        'ledgerTotal': ledgerTotalAmount,
        'phoneCode': phoneCode,
        'countryCode': countryCode,
        'totalAmount': totalAmount,
      };
}
