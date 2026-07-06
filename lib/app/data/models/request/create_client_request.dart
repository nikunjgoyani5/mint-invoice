import '../../../../exports.dart';

class ClientRequestModel {
  int? id;
  String? business;
  String? name;
  String? email;
  String? mobileNumber;
  String? gstNumber;
  String? countryCode;
  String? phoneCode;
  ClienttAddress? address;
  bool? isSelected;

  ClientRequestModel({
    this.business,
    this.id,
    this.name,
    this.email,
    this.mobileNumber,
    this.gstNumber,
    this.countryCode,
    this.phoneCode,
    this.address,
    this.isSelected,
  });

  factory ClientRequestModel.fromJson(Map<String, dynamic> json) =>
      ClientRequestModel(
        business: json['business'],
        name: json['name'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
        gstNumber: json['gstNumber'],
        countryCode: json['countryCode'],
        phoneCode: json['phoneCode'],
        address: json['address'] == null
            ? null
            : ClienttAddress.fromJson(json['address']),
      );

  /// NEEL * SET FOR IF ANY VALUE WILL BE NULL THEN NOT CONSIDER PART OF MAP
  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {};
    if (business != null) map['business'] = business;
    if (name != null) map['name'] = name;
    if (email != null) map['email'] = email;
    if (mobileNumber != null) map['mobileNumber'] = mobileNumber;
    if (gstNumber != null) map['gstNumber'] = gstNumber;
    if (countryCode != null) map['countryCode'] = countryCode;
    if (phoneCode != null) map['phoneCode'] = phoneCode;
    if (address != null) map['address'] = address?.toJson();
    return map;
  }
}

class ClienttAddress {
  Geo? geo;
  String? street;
  String? city;
  String? postalCode;
  String? state;
  String? country;

  ClienttAddress({
    this.geo,
    this.street,
    this.city,
    this.postalCode,
    this.state,
    this.country,
  });

  factory ClienttAddress.fromJson(Map<String, dynamic> json) => ClienttAddress(
        geo: json['geo'] == null ? null : Geo.fromJson(json['geo']),
        street: json['street'],
        city: json['city'],
        postalCode: json['postalCode'],
        state: json['state'],
        country: json['country'],
      );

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
}
