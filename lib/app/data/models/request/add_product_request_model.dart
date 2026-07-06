import '../all_product_reaponse.dart';

class AddProductRequestModel {
  final String? business;
  final String? productGroup;
  final String? sku;
  final String? hsnOrSacNumber;
  final String? title;
  final String? description;
  final String? companyName;
  final int? priceWithTax;
  final int? priceWithoutTax;
  final int? purchasePriceWithTax;
  final int? purchasePriceWithoutTax;
  final List<ProductTax>? taxes;
  final Discount? discount;
  final int? quantity;
  final List<Attribute>? attributes;

  AddProductRequestModel({
    this.business,
    this.productGroup,
    this.sku,
    this.hsnOrSacNumber,
    this.title,
    this.description,
    this.companyName,
    this.priceWithTax,
    this.priceWithoutTax,
    this.purchasePriceWithTax,
    this.purchasePriceWithoutTax,
    this.taxes,
    this.discount,
    this.quantity,
    this.attributes,
  });

  factory AddProductRequestModel.fromJson(Map<String, dynamic> json) =>
      AddProductRequestModel(
        business: json['business'],
        productGroup: json['productGroup'],
        sku: json['sku'],
        hsnOrSacNumber: json['hsnOrSacNumber'],
        title: json['title'],
        description: json['description'],
        companyName: json['companyName'],
        priceWithTax: json['priceWithTax'],
        priceWithoutTax: json['priceWithoutTax'],
        purchasePriceWithTax: json['purchasePriceWithTax'],
        purchasePriceWithoutTax: json['purchasePriceWithoutTax'],
        taxes: json['taxes'] == null
            ? []
            : List<ProductTax>.from(
                json['taxes']!.map((x) => ProductTax.fromJson(x))),
        discount: json['discount'] == null
            ? null
            : Discount.fromJson(json['discount']),
        quantity: json['quantity'],
        attributes: json['attributes'] == null
            ? []
            : List<Attribute>.from(
                json['attributes']!.map((x) => Attribute.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'business': business,
        'productGroup': productGroup,
        'sku': sku,
        'hsnOrSacNumber': hsnOrSacNumber,
        'title': title,
        'description': description,
        'companyName': companyName,
        'priceWithTax': priceWithTax,
        'priceWithoutTax': priceWithoutTax,
        'purchasePriceWithTax': purchasePriceWithTax,
        'purchasePriceWithoutTax': purchasePriceWithoutTax,
        'taxes': taxes == null
            ? []
            : List<dynamic>.from(taxes!.map((x) => x.toJson())),
        'discount': discount?.toJson(),
        'quantity': quantity,
        'attributes': attributes == null
            ? []
            : List<dynamic>.from(attributes!.map((x) => x.toJson())),
      };
}
