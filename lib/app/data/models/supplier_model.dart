// // // // To parse this JSON data, do
// // // //
// // // //     final supplierModel = supplierModelFromJson(jsonString);
// // //
// // // import 'dart:convert';
// // //
// // // import 'all_business_info_response_model.dart';
// // //
// // // SupplierModel supplierModelFromJson(String str) =>
// // //     SupplierModel.fromJson(json.decode(str));
// // //
// // // String supplierModelToJson(SupplierModel data) => json.encode(data.toJson());
// // //
// // // class SupplierModel {
// // //   bool? status;
// // //   String? message;
// // //   List<SupplierData>? data;
// // //
// // //   SupplierModel({
// // //     this.status,
// // //     this.message,
// // //     this.data,
// // //   });
// // //
// // //   factory SupplierModel.fromJson(Map<String, dynamic> json) => SupplierModel(
// // //         status: json['status'],
// // //         message: json['message'],
// // //         data: json['data'] == null
// // //             ? []
// // //             : List<SupplierData>.from(
// // //                 json['data']!.map((x) => SupplierData.fromJson(x))),
// // //       );
// // //
// // //   Map<String, dynamic> toJson() => {
// // //         'status': status,
// // //         'message': message,
// // //         'data': data == null
// // //             ? []
// // //             : List<dynamic>.from(data!.map((x) => x.toJson())),
// // //       };
// // // }
// // //
// // // class SupplierData {
// // //   String? id;
// // //   SupplierAddress? address;
// // //   BusinessInfo? business;
// // //   String? name;
// // //   String? email;
// // //   String? mobileNumber;
// // //   DateTime? createdAt;
// // //   DateTime? updatedAt;
// // //
// // //   SupplierData({
// // //     this.id,
// // //     this.address,
// // //     this.business,
// // //     this.name,
// // //     this.email,
// // //     this.mobileNumber,
// // //     this.createdAt,
// // //     this.updatedAt,
// // //   });
// // //
// // //   factory SupplierData.fromJson(Map<String, dynamic> json) => SupplierData(
// // //         id: json['_id'],
// // //         address: json['address'] == null
// // //             ? null
// // //             : SupplierAddress.fromJson(json['address']),
// // //         business: json['business'] == null
// // //             ? null
// // //             : BusinessInfo.fromJson(json['business']),
// // //         name: json['name'],
// // //         email: json['email'],
// // //         mobileNumber: json['mobileNumber'],
// // //         createdAt: json['createdAt'] == null
// // //             ? null
// // //             : DateTime.parse(json['createdAt']),
// // //         updatedAt: json['updatedAt'] == null
// // //             ? null
// // //             : DateTime.parse(json['updatedAt']),
// // //       );
// // //
// // //   Map<String, dynamic> toJson() => {
// // //         '_id': id,
// // //         'address': address?.toJson(),
// // //         'business': business?.toJson(),
// // //         'name': name,
// // //         'email': email,
// // //         'mobileNumber': mobileNumber,
// // //         'createdAt': createdAt?.toIso8601String(),
// // //         'updatedAt': updatedAt?.toIso8601String(),
// // //       };
// // // }
// // //
// // // class SupplierAddress {
// // //   Geo? geo;
// // //   String? street;
// // //   String? city;
// // //   String? zipCode;
// // //   String? state;
// // //   String? country;
// // //
// // //   SupplierAddress({
// // //     this.geo,
// // //     this.street,
// // //     this.city,
// // //     this.zipCode,
// // //     this.state,
// // //     this.country,
// // //   });
// // //
// // //   factory SupplierAddress.fromJson(Map<String, dynamic> json) =>
// // //       SupplierAddress(
// // //         geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
// // //         street: json['street'],
// // //         city: json['city'],
// // //         zipCode: json['zip-code'],
// // //         state: json['state'],
// // //         country: json['country'],
// // //       );
// // //
// // //   Map<String, dynamic> toJson() => {
// // //         'geo': geo?.toJson(),
// // //         'street': street,
// // //         'city': city,
// // //         'zip-code': zipCode,
// // //         'state': state,
// // //         'country': country,
// // //       };
// // // }
// //
// // /// *** *** *** NEW MODEL
// //
// // // To parse this JSON data, do
// // //
// // //     final supplierModel = supplierModelFromJson(jsonString);
// //
// // import 'dart:convert';
// //
// // import 'all_business_info_response_model.dart';
// //
// // SupplierModel supplierModelFromJson(String str) =>
// //     SupplierModel.fromJson(json.decode(str));
// //
// // String supplierModelToJson(SupplierModel data) => json.encode(data.toJson());
// //
// // class SupplierModel {
// //   bool? status;
// //   String? message;
// //   Data? data;
// //
// //   SupplierModel({
// //     this.status,
// //     this.message,
// //     this.data,
// //   });
// //
// //   factory SupplierModel.fromJson(Map<String, dynamic> json) => SupplierModel(
// //         status: json["status"],
// //         message: json["message"],
// //         data: json["data"] == null ? null : Data.fromJson(json["data"]),
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "status": status,
// //         "message": message,
// //         "data": data?.toJson(),
// //       };
// // }
// //
// // class Data {
// //   List<SupplierData>? suppliers;
// //   int? total;
// //   int? totalclear;
// //   int? totalUnclear;
// //
// //   Data({
// //     this.suppliers,
// //     this.total,
// //     this.totalclear,
// //     this.totalUnclear,
// //   });
// //
// //   factory Data.fromJson(Map<String, dynamic> json) => Data(
// //         suppliers: json["suppliers"] == null
// //             ? []
// //             : List<SupplierData>.from(
// //                 json["suppliers"]!.map((x) => SupplierData.fromJson(x))),
// //         total: json["total"],
// //         totalclear: json["totalclear"],
// //         totalUnclear: json["totalUnclear"],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "suppliers": suppliers == null
// //             ? []
// //             : List<dynamic>.from(suppliers!.map((x) => x.toJson())),
// //         "total": total,
// //         "totalclear": totalclear,
// //         "totalUnclear": totalUnclear,
// //       };
// // }
// //
// // class SupplierData {
// //   String? id;
// //   SupplierAddress? address;
// //   Business? business;
// //   String? name;
// //   String? email;
// //   String? mobileNumber;
// //   DateTime? createdAt;
// //   DateTime? updatedAt;
// //   int? totalAmount;
// //   int? clear;
// //   int? unclear;
// //
// //   SupplierData({
// //     this.id,
// //     this.address,
// //     this.business,
// //     this.name,
// //     this.email,
// //     this.mobileNumber,
// //     this.createdAt,
// //     this.updatedAt,
// //     this.totalAmount,
// //     this.clear,
// //     this.unclear,
// //   });
// //
// //   factory SupplierData.fromJson(Map<String, dynamic> json) => SupplierData(
// //         id: json["_id"],
// //         address: json["address"] == null
// //             ? null
// //             : SupplierAddress.fromJson(json["address"]),
// //         business: json["business"] == null
// //             ? null
// //             : Business.fromJson(json["business"]),
// //         name: json["name"],
// //         email: json["email"],
// //         mobileNumber: json["mobileNumber"],
// //         createdAt: json["createdAt"] == null
// //             ? null
// //             : DateTime.parse(json["createdAt"]),
// //         updatedAt: json["updatedAt"] == null
// //             ? null
// //             : DateTime.parse(json["updatedAt"]),
// //         totalAmount: json["totalAmount"],
// //         clear: json["clear"],
// //         unclear: json["unclear"],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "_id": id,
// //         "address": address?.toJson(),
// //         "business": business?.toJson(),
// //         "name": name,
// //         "email": email,
// //         "mobileNumber": mobileNumber,
// //         "createdAt": createdAt?.toIso8601String(),
// //         "updatedAt": updatedAt?.toIso8601String(),
// //         "totalAmount": totalAmount,
// //         "clear": clear,
// //         "unclear": unclear,
// //       };
// // }
// //
// // class SupplierAddress {
// //   Geo? geo;
// //   String? street;
// //   String? city;
// //   String? zipCode;
// //   String? state;
// //   String? country;
// //
// //   SupplierAddress({
// //     this.geo,
// //     this.street,
// //     this.city,
// //     this.zipCode,
// //     this.state,
// //     this.country,
// //   });
// //
// //   factory SupplierAddress.fromJson(Map<String, dynamic> json) =>
// //       SupplierAddress(
// //         geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
// //         street: json['street'],
// //         city: json['city'],
// //         zipCode: json['zip-code'],
// //         state: json['state'],
// //         country: json['country'],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         'geo': geo?.toJson(),
// //         'street': street,
// //         'city': city,
// //         'zip-code': zipCode,
// //         'state': state,
// //         'country': country,
// //       };
// // }
// //
// // //
// // // class Address {
// // //   String? street;
// // //   City? city;
// // //   State? state;
// // //   String? zipCode;
// // //   Country? country;
// // //   Geo? geo;
// // //   String? postalCode;
// // //
// // //   Address({
// // //     this.street,
// // //     this.city,
// // //     this.state,
// // //     this.zipCode,
// // //     this.country,
// // //     this.geo,
// // //     this.postalCode,
// // //   });
// // //
// // //   factory Address.fromJson(Map<String, dynamic> json) => Address(
// // //         street: json["street"],
// // //         city: cityValues.map[json["city"]]!,
// // //         state: stateValues.map[json["state"]]!,
// // //         zipCode: json["zip-code"],
// // //         country: countryValues.map[json["country"]]!,
// // //         geo: json["geo"] == null ? null : Geo.fromJson(json["geo"]),
// // //         postalCode: json["postalCode"],
// // //       );
// // //
// // //   Map<String, dynamic> toJson() => {
// // //         "street": street,
// // //         "city": cityValues.reverse[city],
// // //         "state": stateValues.reverse[state],
// // //         "zip-code": zipCode,
// // //         "country": countryValues.reverse[country],
// // //         "geo": geo?.toJson(),
// // //         "postalCode": postalCode,
// // //       };
// // // }
// // //
// // // class Geo {
// // //   Lat? lat;
// // //   Long? long;
// // //
// // //   Geo({
// // //     this.lat,
// // //     this.long,
// // //   });
// // //
// // //   factory Geo.fromJson(Map<String, dynamic> json) => Geo(
// // //         lat: latValues.map[json["lat"]]!,
// // //         long: longValues.map[json["long"]]!,
// // //       );
// // //
// // //   Map<String, dynamic> toJson() => {
// // //         "lat": latValues.reverse[lat],
// // //         "long": longValues.reverse[long],
// // //       };
// // // }
// //
// // class Business {
// //   AnnualRevenue? numberOfEmployee;
// //   AnnualRevenue? annualRevenue;
// //   Address? address;
// //   String? id;
// //   String? template;
// //   String? user;
// //   String? gstinNumber;
// //   String? name;
// //   String? email;
// //   String? website;
// //   int? mobileNumber;
// //   String? industryType;
// //   String? logo;
// //   List<String>? productGroups;
// //   List<String>? serviceGroups;
// //   DateTime? createdAt;
// //   DateTime? updatedAt;
// //   bool? applyTax;
// //   String? businessId;
// //   String? taxId;
// //   int? cellNumber;
// //   int? faxNumber;
// //
// //   Business({
// //     this.numberOfEmployee,
// //     this.annualRevenue,
// //     this.address,
// //     this.id,
// //     this.template,
// //     this.user,
// //     this.gstinNumber,
// //     this.name,
// //     this.email,
// //     this.website,
// //     this.mobileNumber,
// //     this.industryType,
// //     this.logo,
// //     this.productGroups,
// //     this.serviceGroups,
// //     this.createdAt,
// //     this.updatedAt,
// //     this.applyTax,
// //     this.businessId,
// //     this.taxId,
// //     this.cellNumber,
// //     this.faxNumber,
// //   });
// //
// //   factory Business.fromJson(Map<String, dynamic> json) => Business(
// //         numberOfEmployee: json["numberOfEmployee"] == null
// //             ? null
// //             : AnnualRevenue.fromJson(json["numberOfEmployee"]),
// //         annualRevenue: json["annualRevenue"] == null
// //             ? null
// //             : AnnualRevenue.fromJson(json["annualRevenue"]),
// //         address:
// //             json["address"] == null ? null : Address.fromJson(json["address"]),
// //         id: json["_id"],
// //         template: json["template"],
// //         user: json["user"],
// //         gstinNumber: json["gstinNumber"],
// //         name: json["name"],
// //         email: json["email"],
// //         website: json["website"],
// //         mobileNumber: json["mobileNumber"],
// //         industryType: json["industryType"],
// //         logo: json["logo"],
// //         productGroups: json["productGroups"] == null
// //             ? []
// //             : List<String>.from(json["productGroups"]!.map((x) => x)),
// //         serviceGroups: json["serviceGroups"] == null
// //             ? []
// //             : List<String>.from(json["serviceGroups"]!.map((x) => x)),
// //         createdAt: json["createdAt"] == null
// //             ? null
// //             : DateTime.parse(json["createdAt"]),
// //         updatedAt: json["updatedAt"] == null
// //             ? null
// //             : DateTime.parse(json["updatedAt"]),
// //         applyTax: json["apply_tax"],
// //         businessId: json["business_id"],
// //         taxId: json["tax_id"],
// //         cellNumber: json["cellNumber"],
// //         faxNumber: json["faxNumber"],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "numberOfEmployee": numberOfEmployee?.toJson(),
// //         "annualRevenue": annualRevenue?.toJson(),
// //         "address": address?.toJson(),
// //         "_id": id,
// //         "template": template,
// //         "user": user,
// //         "gstinNumber": gstinNumber,
// //         "name": name,
// //         "email": email,
// //         "website": website,
// //         "mobileNumber": mobileNumber,
// //         "industryType": industryType,
// //         "logo": logo,
// //         "productGroups": productGroups == null
// //             ? []
// //             : List<dynamic>.from(productGroups!.map((x) => x)),
// //         "serviceGroups": serviceGroups == null
// //             ? []
// //             : List<dynamic>.from(serviceGroups!.map((x) => x)),
// //         "createdAt": createdAt?.toIso8601String(),
// //         "updatedAt": updatedAt?.toIso8601String(),
// //         "apply_tax": applyTax,
// //         "business_id": businessId,
// //         "tax_id": taxId,
// //         "cellNumber": cellNumber,
// //         "faxNumber": faxNumber,
// //       };
// // }
// //
// // // class AnnualRevenue {
// // //   Currency? currency;
// // //   RangeLabel? rangeLabel;
// // //   int? minValue;
// // //   int? maxValue;
// // //
// // //   AnnualRevenue({
// // //     this.currency,
// // //     this.rangeLabel,
// // //     this.minValue,
// // //     this.maxValue,
// // //   });
// // //
// // //   factory AnnualRevenue.fromJson(Map<String, dynamic> json) => AnnualRevenue(
// // //         currency: json["currency"] == null
// // //             ? null
// // //             : Currency.fromJson(json["currency"]),
// // //         rangeLabel: rangeLabelValues.map[json["rangeLabel"]]!,
// // //         minValue: json["minValue"],
// // //         maxValue: json["maxValue"],
// // //       );
// // //
// // //   Map<String, dynamic> toJson() => {
// // //         "currency": currency?.toJson(),
// // //         "rangeLabel": rangeLabelValues.reverse[rangeLabel],
// // //         "minValue": minValue,
// // //         "maxValue": maxValue,
// // //       };
// // // }
// //
// // class Currency {
// //   String? code;
// //   String? symbol;
// //
// //   Currency({
// //     this.code,
// //     this.symbol,
// //   });
// //
// //   factory Currency.fromJson(Map<String, dynamic> json) => Currency(
// //         code: json["code"],
// //         symbol: json["symbol"],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "code": code,
// //         "symbol": symbol,
// //       };
// // }
//
// /// == == == == NEW MODEL
// // To parse this JSON data, do
// //
// //     final supplierModel = supplierModelFromJson(jsonString);
//
// import 'dart:convert';
//
// import 'all_business_info_response_model.dart';
//
// SupplierModel supplierModelFromJson(String str) =>
//     SupplierModel.fromJson(json.decode(str));
//
// String supplierModelToJson(SupplierModel data) => json.encode(data.toJson());
//
// class SupplierModel {
//   bool? status;
//   String? message;
//   Data? data;
//
//   SupplierModel({
//     this.status,
//     this.message,
//     this.data,
//   });
//
//   factory SupplierModel.fromJson(Map<String, dynamic> json) => SupplierModel(
//         status: json["status"],
//         message: json["message"],
//         data: json["data"] == null ? null : Data.fromJson(json["data"]),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "status": status,
//         "message": message,
//         "data": data?.toJson(),
//       };
// }
//
// class Data {
//   List<SupplierData>? suppliers;
//   int? total;
//   int? totalclear;
//   int? totalUnclear;
//   int? totalPurchases;
//
//   Data({
//     this.suppliers,
//     this.total,
//     this.totalclear,
//     this.totalUnclear,
//     this.totalPurchases,
//   });
//
//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//         suppliers: json["suppliers"] == null
//             ? []
//             : List<SupplierData>.from(
//                 json["suppliers"]!.map((x) => SupplierData.fromJson(x))),
//         total: json["total"],
//         totalclear: json["totalclear"],
//         totalUnclear: json["totalUnclear"],
//         totalPurchases: json["totalPurchases"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "suppliers": suppliers == null
//             ? []
//             : List<dynamic>.from(suppliers!.map((x) => x.toJson())),
//         "total": total,
//         "totalclear": totalclear,
//         "totalUnclear": totalUnclear,
//         "totalPurchases": totalPurchases,
//       };
// }
//
// class SupplierData {
//   String? id;
//   String? gstNumber;
//   SupplierAddress? address;
//   Business? business;
//   String? name;
//   String? email;
//   String? mobileNumber;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   int? totalAmount;
//   int? clear;
//   int? unclear;
//   List<Purchase>? purchases;
//
//   SupplierData({
//     this.id,
//     this.gstNumber,
//     this.address,
//     this.business,
//     this.name,
//     this.email,
//     this.mobileNumber,
//     this.createdAt,
//     this.updatedAt,
//     this.totalAmount,
//     this.clear,
//     this.unclear,
//     this.purchases,
//   });
//
//   factory SupplierData.fromJson(Map<String, dynamic> json) => SupplierData(
//         id: json["_id"],
//         gstNumber: json['gstNumber'],
//         address: json["address"] == null
//             ? null
//             : SupplierAddress.fromJson(json["address"]),
//         business: json["business"] == null
//             ? null
//             : Business.fromJson(json["business"]),
//         name: json["name"],
//         email: json["email"],
//         mobileNumber: json["mobileNumber"],
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null
//             ? null
//             : DateTime.parse(json["updatedAt"]),
//         totalAmount: json["totalAmount"],
//         clear: json["clear"],
//         unclear: json["unclear"],
//         purchases: json["purchases"] == null
//             ? []
//             : List<Purchase>.from(
//                 json["purchases"]!.map((x) => Purchase.fromJson(x))),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "_id": id,
//         "address": address?.toJson(),
//         "business": business?.toJson(),
//         "name": name,
//         "email": email,
//         "mobileNumber": mobileNumber,
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//         "totalAmount": totalAmount,
//         "clear": clear,
//         "gstNumber": gstNumber,
//         "unclear": unclear,
//         "purchases": purchases == null
//             ? []
//             : List<dynamic>.from(purchases!.map((x) => x.toJson())),
//       };
// }
//
// class SupplierAddress {
//   String? street;
//   String? city;
//   String? state;
//   String? zipCode;
//   String? country;
//   Geo? geo;
//   String? postalCode;
//
//   SupplierAddress({
//     this.street,
//     this.city,
//     this.state,
//     this.zipCode,
//     this.country,
//     this.geo,
//     this.postalCode,
//   });
//
//   factory SupplierAddress.fromJson(Map<String, dynamic> json) =>
//       SupplierAddress(
//         street: json["street"],
//         city: json["city"]!,
//         state: json["state"]!,
//         zipCode: json["zip-code"],
//         country: json["country"]!,
//         geo: json["geo"] == null ? null : Geo.fromJson(json["geo"]),
//         postalCode: json["postalCode"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "street": street,
//         "city": city,
//         "state": state,
//         "zip-code": zipCode,
//         "country": country,
//         "geo": geo?.toJson(),
//         "postalCode": postalCode,
//       };
// }
//
// class Business {
//   AnnualRevenue? numberOfEmployee;
//   AnnualRevenue? annualRevenue;
//   Address? address;
//   String? id;
//   String? template;
//   String? user;
//   String? gstinNumber;
//   String? name;
//   String? email;
//   String? website;
//   int? mobileNumber;
//   String? industryType;
//   String? logo;
//   List<String>? productGroups;
//   List<String>? serviceGroups;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   bool? applyTax;
//   String? businessId;
//   String? taxId;
//   int? cellNumber;
//   int? faxNumber;
//
//   Business({
//     this.numberOfEmployee,
//     this.annualRevenue,
//     this.address,
//     this.id,
//     this.template,
//     this.user,
//     this.gstinNumber,
//     this.name,
//     this.email,
//     this.website,
//     this.mobileNumber,
//     this.industryType,
//     this.logo,
//     this.productGroups,
//     this.serviceGroups,
//     this.createdAt,
//     this.updatedAt,
//     this.applyTax,
//     this.businessId,
//     this.taxId,
//     this.cellNumber,
//     this.faxNumber,
//   });
//
//   factory Business.fromJson(Map<String, dynamic> json) => Business(
//         numberOfEmployee: json["numberOfEmployee"] == null
//             ? null
//             : AnnualRevenue.fromJson(json["numberOfEmployee"]),
//         annualRevenue: json["annualRevenue"] == null
//             ? null
//             : AnnualRevenue.fromJson(json["annualRevenue"]),
//         address:
//             json["address"] == null ? null : Address.fromJson(json["address"]),
//         id: json["_id"],
//         template: json["template"],
//         user: json["user"],
//         gstinNumber: json["gstinNumber"],
//         name: json["name"],
//         email: json["email"],
//         website: json["website"],
//         mobileNumber: json["mobileNumber"],
//         industryType: json["industryType"],
//         logo: json["logo"],
//         productGroups: json["productGroups"] == null
//             ? []
//             : List<String>.from(json["productGroups"]!.map((x) => x)),
//         serviceGroups: json["serviceGroups"] == null
//             ? []
//             : List<String>.from(json["serviceGroups"]!.map((x) => x)),
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null
//             ? null
//             : DateTime.parse(json["updatedAt"]),
//         applyTax: json["apply_tax"],
//         businessId: json["business_id"],
//         taxId: json["tax_id"],
//         cellNumber: json["cellNumber"],
//         faxNumber: json["faxNumber"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "numberOfEmployee": numberOfEmployee?.toJson(),
//         "annualRevenue": annualRevenue?.toJson(),
//         "address": address?.toJson(),
//         "_id": id,
//         "template": template,
//         "user": user,
//         "gstinNumber": gstinNumber,
//         "name": name,
//         "email": email,
//         "website": website,
//         "mobileNumber": mobileNumber,
//         "industryType": industryType,
//         "logo": logo,
//         "productGroups": productGroups == null
//             ? []
//             : List<dynamic>.from(productGroups!.map((x) => x)),
//         "serviceGroups": serviceGroups == null
//             ? []
//             : List<dynamic>.from(serviceGroups!.map((x) => x)),
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//         "apply_tax": applyTax,
//         "business_id": businessId,
//         "tax_id": taxId,
//         "cellNumber": cellNumber,
//         "faxNumber": faxNumber,
//       };
// }
//
// class AnnualRevenue {
//   Currency? currency;
//   RangeLabel? rangeLabel;
//   int? minValue;
//   int? maxValue;
//
//   AnnualRevenue({
//     this.currency,
//     this.rangeLabel,
//     this.minValue,
//     this.maxValue,
//   });
//
//   factory AnnualRevenue.fromJson(Map<String, dynamic> json) => AnnualRevenue(
//         currency: json["currency"] == null
//             ? null
//             : Currency.fromJson(json["currency"]),
//         rangeLabel: rangeLabelValues.map[json["rangeLabel"]]!,
//         minValue: json["minValue"],
//         maxValue: json["maxValue"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "currency": currency?.toJson(),
//         "rangeLabel": rangeLabelValues.reverse[rangeLabel],
//         "minValue": minValue,
//         "maxValue": maxValue,
//       };
// }
//
// class Currency {
//   String? code;
//   String? symbol;
//
//   Currency({
//     this.code,
//     this.symbol,
//   });
//
//   factory Currency.fromJson(Map<String, dynamic> json) => Currency(
//         code: json["code"],
//         symbol: json["symbol"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "code": code,
//         "symbol": symbol,
//       };
// }
//
// enum RangeLabel { THE_24, THE_50000100000 }
//
// final rangeLabelValues = EnumValues({
//   "2 - 4": RangeLabel.THE_24,
//   "$50,000 - $100,000": RangeLabel.THE_50000100000
// });
//
// class Purchase {
//   String? id;
//   String? business;
//   String? purchaseName;
//   String? supplier;
//   List<ProductItem>? productItems;
//   String? productSubTotal;
//   int? subtotal;
//   int? total;
//   DateTime? dueDate;
//   DateTime? purchaseDate;
//   String? note;
//   bool? isPaid;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//
//   Purchase({
//     this.id,
//     this.business,
//     this.purchaseName,
//     this.supplier,
//     this.productItems,
//     this.productSubTotal,
//     this.subtotal,
//     this.total,
//     this.dueDate,
//     this.purchaseDate,
//     this.note,
//     this.isPaid,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory Purchase.fromJson(Map<String, dynamic> json) => Purchase(
//         id: json["_id"],
//         business: json["business"],
//         purchaseName: json["purchaseName"],
//         supplier: json["supplier"],
//         productItems: json["productItems"] == null
//             ? []
//             : List<ProductItem>.from(
//                 json["productItems"]!.map((x) => ProductItem.fromJson(x))),
//         productSubTotal: json["productSubTotal"],
//         subtotal: json["subtotal"],
//         total: json["total"],
//         dueDate:
//             json["dueDate"] == null ? null : DateTime.parse(json["dueDate"]),
//         purchaseDate: json["purchaseDate"] == null
//             ? null
//             : DateTime.parse(json["purchaseDate"]),
//         note: json["note"],
//         isPaid: json["isPaid"],
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null
//             ? null
//             : DateTime.parse(json["updatedAt"]),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "_id": id,
//         "business": business,
//         "purchaseName": purchaseName,
//         "supplier": supplier,
//         "productItems": productItems == null
//             ? []
//             : List<dynamic>.from(productItems!.map((x) => x.toJson())),
//         "productSubTotal": productSubTotal,
//         "subtotal": subtotal,
//         "total": total,
//         "dueDate": dueDate?.toIso8601String(),
//         "purchaseDate": purchaseDate?.toIso8601String(),
//         "note": note,
//         "isPaid": isPaid,
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//       };
// }
//
// class ProductItem {
//   String? product;
//   String? quantity;
//   String? price;
//   String? id;
//
//   ProductItem({
//     this.product,
//     this.quantity,
//     this.price,
//     this.id,
//   });
//
//   factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
//         product: json["product"],
//         quantity: json["quantity"],
//         price: json["price"],
//         id: json["_id"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "product": product,
//         "quantity": quantity,
//         "price": price,
//         "_id": id,
//       };
// }
//
// class EnumValues<T> {
//   Map<String, T> map;
//   late Map<T, String> reverseMap;
//
//   EnumValues(this.map);
//
//   Map<T, String> get reverse {
//     reverseMap = map.map((k, v) => MapEntry(v, k));
//     return reverseMap;
//   }
// }

/// == == == NEW MODEL
library;

// To parse this JSON data, do
//
//     final supplierModel = supplierModelFromJson(jsonString);

import 'dart:convert';
import 'all_business_info_response_model.dart';

SupplierModel supplierModelFromJson(String str) =>
    SupplierModel.fromJson(json.decode(str));

String supplierModelToJson(SupplierModel data) => json.encode(data.toJson());

class SupplierModel {
  bool? status;
  String? message;
  Data? data;

  SupplierModel({
    this.status,
    this.message,
    this.data,
  });

  factory SupplierModel.fromJson(Map<String, dynamic> json) => SupplierModel(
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
  List<SupplierData>? suppliers;
  int? total;
  int? totalclear;
  int? totalUnclear;
  int? totalPurchases;

  Data({
    this.suppliers,
    this.total,
    this.totalclear,
    this.totalUnclear,
    this.totalPurchases,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        suppliers: json['suppliers'] == null
            ? []
            : List<SupplierData>.from(
                json['suppliers']!.map((x) => SupplierData.fromJson(x))),
        total: json['total'],
        totalclear: json['totalclear'],
        totalUnclear: json['totalUnclear'],
        totalPurchases: json['totalPurchases'],
      );

  Map<String, dynamic> toJson() => {
        'suppliers': suppliers == null
            ? []
            : List<dynamic>.from(suppliers!.map((x) => x.toJson())),
        'total': total,
        'totalclear': totalclear,
        'totalUnclear': totalUnclear,
        'totalPurchases': totalPurchases,
      };
}

class SupplierData {
  String? gstNumber;
  String? id;
  SupplierAddress? address;
  BusinessInfo? business;
  String? name;
  String? email;
  String? mobileNumber;
  DateTime? createdAt;
  DateTime? updatedAt;
  num? totalAmount;
  num? clear;
  num? unclear;
  List<Purchase>? purchases;
  String? countryCode;

  SupplierData({
    this.gstNumber,
    this.id,
    this.address,
    this.business,
    this.name,
    this.email,
    this.mobileNumber,
    this.createdAt,
    this.updatedAt,
    this.totalAmount,
    this.clear,
    this.unclear,
    this.purchases,
    this.countryCode,
  });

  factory SupplierData.fromJson(Map<String, dynamic> json) => SupplierData(
        gstNumber: json['gstNumber'],
        id: json['_id'],
        address: json['address'] == null
            ? null
            : SupplierAddress.fromJson(json['address']),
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
        totalAmount: json['totalAmount'],
        clear: json['clearAmount'],
        unclear: json['unclearAmount'],
        countryCode: json['countryCode'],
        purchases: json['purchases'] == null
            ? []
            : List<Purchase>.from(
                json['purchases']!.map((x) => Purchase.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'gstNumber': gstNumber,
        '_id': id,
        'address': address?.toJson(),
        'business': business?.toJson(),
        'name': name,
        'email': email,
        'mobileNumber': mobileNumber,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'totalAmount': totalAmount,
        'clearAmount': clear,
        'unclearAmount': unclear,
        'countryCode': countryCode,
        'purchases': purchases == null
            ? []
            : List<dynamic>.from(purchases!.map((x) => x.toJson())),
      };
}

class SupplierAddress {
  String? street;
  String? city;
  String? state;
  String? zipCode;
  String? country;
  Geo? geo;

  SupplierAddress({
    this.street,
    this.city,
    this.state,
    this.zipCode,
    this.country,
    this.geo,
  });

  factory SupplierAddress.fromJson(Map<String, dynamic> json) =>
      SupplierAddress(
        street: json['street'],
        city: json['city'],
        state: json['state'],
        zipCode: json['zip-code'],
        country: json['country'],
        geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
      );

  Map<String, dynamic> toJson() => {
        'street': street,
        'city': city,
        'state': state,
        'zip-code': zipCode,
        'country': country,
        'geo': geo?.toJson(),
      };
}

class Purchase {
  String? id;
  String? business;
  String? purchaseName;
  String? supplier;
  List<ProductItemSupplier>? productItems;
  String? productSubTotal;
  num? subtotal;
  num? total;
  DateTime? dueDate;
  DateTime? purchaseDate;
  String? note;
  bool? isPaid;
  String? status;
  String? templateUrl;
  DateTime? createdAt;
  DateTime? updatedAt;

  Purchase({
    this.id,
    this.business,
    this.purchaseName,
    this.supplier,
    this.productItems,
    this.productSubTotal,
    this.subtotal,
    this.total,
    this.dueDate,
    this.purchaseDate,
    this.note,
    this.isPaid,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.templateUrl,
  });

  factory Purchase.fromJson(Map<String, dynamic> json) => Purchase(
        id: json['_id'],
        business: json['business'],
        purchaseName: json['purchaseName'],
        supplier: json['supplier'],
        productItems: json['productItems'] == null
            ? []
            : List<ProductItemSupplier>.from(
                json['productItems']!.map((x) => ProductItemSupplier.fromJson(x))),
        productSubTotal: json['productSubTotal'],
        subtotal: json['subtotal'],
        total: json['total'],
        dueDate:
            json['dueDate'] == null ? null : DateTime.parse(json['dueDate']),
        purchaseDate: json['purchaseDate'] == null
            ? null
            : DateTime.parse(json['purchaseDate']),
        note: json['note'],
        isPaid: json['isPaid'],
        status: json['status'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        templateUrl: json['templateUrl'],
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'business': business,
        'purchaseName': purchaseName,
        'supplier': supplier,
        'productItems': productItems == null
            ? []
            : List<dynamic>.from(productItems!.map((x) => x.toJson())),
        'productSubTotal': productSubTotal,
        'subtotal': subtotal,
        'total': total,
        'dueDate': dueDate?.toIso8601String(),
        'purchaseDate': purchaseDate?.toIso8601String(),
        'note': note,
        'isPaid': isPaid,
        'status': status,
        'createdAt': createdAt?.toIso8601String(),
        'templateUrl': templateUrl,
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class ProductItemSupplier {
  String? product;
  String? quantity;
  String? price;
  String? id;

  ProductItemSupplier({
    this.product,
    this.quantity,
    this.price,
    this.id,
  });

  factory ProductItemSupplier.fromJson(Map<String, dynamic> json) => ProductItemSupplier(
        product: json['product'],
        quantity: json['quantity'],
        price: json['price'],
        id: json['_id'],
      );

  Map<String, dynamic> toJson() => {
        'product': product,
        'quantity': quantity,
        'price': price,
        '_id': id,
      };
}
