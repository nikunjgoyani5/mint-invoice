// To parse this JSON data, do
//
//     final allBusinessInfoResponseDto = allBusinessInfoResponseDtoFromJson(jsonString);

import 'dart:convert';

AllBusinessInfoResponseDto allBusinessInfoResponseDtoFromJson(String str) =>
    AllBusinessInfoResponseDto.fromJson(json.decode(str));

String allBusinessInfoResponseDtoToJson(AllBusinessInfoResponseDto data) =>
    json.encode(data.toJson());

class AllBusinessInfoResponseDto {
  bool? status;
  String? message;
  List<BusinessInfo>? data;

  AllBusinessInfoResponseDto({
    this.status,
    this.message,
    this.data,
  });

  factory AllBusinessInfoResponseDto.fromJson(Map<String, dynamic> json) =>
      AllBusinessInfoResponseDto(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<BusinessInfo>.from(
                json['data']!.map((x) => BusinessInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class BusinessInfo {
  String? numberOfEmployee;
  AnnualRevenue? annualRevenue;
  Address? address;
  var faxNumber;
  var cellNumber;
  bool? applyTax;
  String? id;
  String? template;
  String? user;
  String? gstinNumber;
  String? tinNumber;
  String? fssaiNumber;
  String? name;
  String? email;
  String? website;
  int? mobileNumber;
  String? industryType;
  String? logo;
  String? businessID;
  String? taxID;
  String? countryCode;
  List<String>? productGroups;
  List<String>? serviceGroups;
  DateTime? createdAt;
  DateTime? updatedAt;

  BusinessInfo({
    this.numberOfEmployee,
    this.annualRevenue,
    this.address,
    this.faxNumber,
    this.cellNumber,
    this.applyTax,
    this.id,
    this.template,
    this.user,
    this.gstinNumber,
    this.tinNumber,
    this.fssaiNumber,
    this.name,
    this.email,
    this.website,
    this.mobileNumber,
    this.industryType,
    this.logo,
    this.businessID,
    this.countryCode = 'IN',
    this.taxID,
    this.productGroups,
    this.serviceGroups,
    this.createdAt,
    this.updatedAt,
  });

  factory BusinessInfo.fromJson(Map<String, dynamic> json) => BusinessInfo(
        numberOfEmployee: json['numberOfEmployee'],
        annualRevenue: json['annualRevenue'] == null
            ? null
            : AnnualRevenue.fromJson(json['annualRevenue']),
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        faxNumber: json['faxNumber'],
        cellNumber: json['cellNumber'],
        applyTax: json['apply_tax'],
        id: json['_id'],
        template: json['template'],
        user: json['user'],
        countryCode: json['countryCode'],
        gstinNumber: json['gstinNumber'],
        tinNumber: json['tinNumber'],
        fssaiNumber: json['fssaiNumber'],
        name: json['name'],
        email: json['email'],
        website: json['website'],
        mobileNumber: json['mobileNumber'],
        industryType: json['industryType'],
        logo: json['logo'],
        businessID: json['business_id'],
        taxID: json['tax_id'],
        productGroups: json['productGroups'] == null
            ? []
            : List<String>.from(json['productGroups']!.map((x) => x)),
        serviceGroups: json['serviceGroups'] == null
            ? []
            : List<String>.from(json['serviceGroups']!.map((x) => x)),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        'numberOfEmployee': numberOfEmployee,
        'annualRevenue': annualRevenue?.toJson(),
        'address': address?.toJson(),
        'faxNumber': faxNumber,
        'countryCode': countryCode,
        'cellNumber': cellNumber,
        'apply_tax': applyTax,
        '_id': id,
        'template': template,
        'user': user,
        'gstinNumber': gstinNumber,
        'tinNumber': tinNumber,
        'fssaiNumber': fssaiNumber,
        'name': name,
        'email': email,
        'website': website,
        'mobileNumber': mobileNumber,
        'industryType': industryType,
        'logo': logo,
        'business_id': businessID,
        'tax_id': taxID,
        'productGroups': productGroups == null
            ? []
            : List<dynamic>.from(productGroups!.map((x) => x)),
        'serviceGroups': serviceGroups == null
            ? []
            : List<dynamic>.from(serviceGroups!.map((x) => x)),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

class Address {
  Geo? geo;
  String? street;
  String? city;
  String? postalCode;
  String? state;
  String? country;

  Address({
    this.geo,
    this.street,
    this.city,
    this.postalCode,
    this.state,
    this.country,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
        street: json['street'],
        city: json['city'],
        postalCode: json['postalCode'],
        // zipCode: json['zip-code'],
        state: json['state'],
        country: json['country'],
      );

  /// NEEL

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {};
    if (geo != null) map['geo'] = geo?.toJson();
    if (street != null) map['street'] = street;
    if (city != null) map['city'] = city;
    if (postalCode != null) map['postalCode'] = postalCode;
    if (state != null) map['state'] = state;
    if (country != null) map['country'] = country;
    return map;
  }

  /// ORIGINAL
  // Map<String, dynamic> toJson() => {
  //       'geo': geo?.toJson(),
  //       'street': street,
  //       'city': city,
  //       'postalCode': postalCode,
  //       'state': state,
  //       'country': country,
  //     };
}

class Geo {
  String? lat;
  String? long;

  Geo({
    this.lat,
    this.long,
  });

  factory Geo.fromJson(Map<String, dynamic> json) => Geo(
        lat: json['lat'],
        long: json['long'],
      );

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'long': long,
      };
}

class AnnualRevenue {
  Currencys? currency;
  String? rangeLabel;
  int? minValue;
  int? maxValue;

  AnnualRevenue({
    this.currency,
    this.rangeLabel,
    this.minValue,
    this.maxValue,
  });

  factory AnnualRevenue.fromJson(Map<String, dynamic> json) => AnnualRevenue(
        currency: json['currency'] == null
            ? null
            : Currencys.fromJson(json['currency']),
        rangeLabel: json['rangeLabel'],
        minValue: json['minValue'],
        maxValue: json['maxValue'],
      );

  Map<String, dynamic> toJson() => {
        'currency': currency?.toJson(),
        'rangeLabel': rangeLabel,
        'minValue': minValue,
        'maxValue': maxValue,
      };
}

class Currencys {
  String? code;
  String? symbol;

  Currencys({
    this.code,
    this.symbol,
  });

  factory Currencys.fromJson(Map<String, dynamic> json) => Currencys(
        code: json['code'],
        symbol: json['symbol'],
      );

  Map<String, dynamic> toJson() => {
        'code': code,
        'symbol': symbol,
      };
}
