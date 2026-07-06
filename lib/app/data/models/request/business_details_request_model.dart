import '../../../../exports.dart';

class BusinessDetailsRequestModel {
  String? name;
  String? mobileNumber;
  String? industryType;
  String? template;
  AnnualRevenues? numberOfEmployee;
  AnnualRevenues? annualRevenue;
  Address? address;
  String? file;

  BusinessDetailsRequestModel({
    this.name,
    this.mobileNumber,
    this.industryType,
    this.template,
    this.numberOfEmployee,
    this.annualRevenue,
    this.address,
    this.file,
  });

  factory BusinessDetailsRequestModel.fromJson(Map<String, dynamic> json) =>
      BusinessDetailsRequestModel(
        name: json['name'],
        mobileNumber: json['mobileNumber'],
        industryType: json['industryType'],
        template: json['template'],
        numberOfEmployee: json['numberOfEmployee'] == null
            ? null
            : AnnualRevenues.fromJson(json['numberOfEmployee']),
        annualRevenue: json['annualRevenue'] == null
            ? null
            : AnnualRevenues.fromJson(json['annualRevenue']),
        address:
            json['address'] == null ? null : Address.fromJson(json['address']),
        file: json['file'],
      );

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (name != null) data['name'] = name;
    if (mobileNumber != null) data['mobileNumber'] = mobileNumber;
    if (industryType != null) data['industryType'] = industryType;
    if (template != null) data['template'] = template;
    if (numberOfEmployee != null) {
      data['numberOfEmployee'] = numberOfEmployee?.toJson();
    }
    if (annualRevenue != null) data['annualRevenue'] = annualRevenue?.toJson();
    if (address != null) data['address'] = address?.toJson();
    if (file != null) data['file'] = MultipartFile.fromFile(file!);
    return data;
  }
}

class AnnualRevenues {
  InvoiceCurrency? currency;
  String? rangeLabel;
  int? minValue;
  int? maxValue;

  AnnualRevenues({
    this.currency,
    this.rangeLabel,
    this.minValue,
    this.maxValue,
  });

  factory AnnualRevenues.fromJson(Map<String, dynamic> json) => AnnualRevenues(
        currency: json['currency'] == null
            ? null
            : InvoiceCurrency.fromJson(json['currency']),
        rangeLabel: json['rangeLabel'],
        minValue: json['minValue'],
        maxValue: json['maxValue'],
      );

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (currency != null) {
      data['currency'] = currency?.toJson();
    }
    if (rangeLabel != null) data['rangeLabel'] = rangeLabel;
    if (minValue != null) data['minValue'] = minValue;
    if (maxValue != null) data['maxValue'] = maxValue;
    return data;
  }
}

class InvoiceCurrency {
  String? code;
  String? symbol;

  InvoiceCurrency({
    this.code,
    this.symbol,
  });

  factory InvoiceCurrency.fromJson(Map<String, dynamic> json) =>
      InvoiceCurrency(
        code: json['code'],
        symbol: json['symbol'],
      );

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (code != null) data['code'] = code;
    if (symbol != null) data['symbol'] = symbol;
    return data;
  }
}
