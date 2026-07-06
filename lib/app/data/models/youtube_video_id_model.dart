// To parse this JSON data, do
//
//     final youTubeVideoIdModel = youTubeVideoIdModelFromJson(jsonString);

import 'dart:convert';

YouTubeVideoIdModel youTubeVideoIdModelFromJson(String str) =>
    YouTubeVideoIdModel.fromJson(json.decode(str));

String youTubeVideoIdModelToJson(YouTubeVideoIdModel data) =>
    json.encode(data.toJson());

class YouTubeVideoIdModel {
  String? createNewInvoice; //How to create a new invoice ?
  String? createNewProduct; //How to create a new product ?
  String? createNewCollection; //How to create collection?
  String? createNewDeliveryNote; // How to create a Delivery Note ?
  String? createNewEstimate; // How to create a new estimate ?
  String? createNewPosBill; // How to create a POS bills?
  String? createNewPurchaseReturn; // How to create purchase return ?
  String? createNewPurchaseOrder; // How to create a Purchase Order ?
  String? createNewService; // How to create a new service ?

  YouTubeVideoIdModel({
    this.createNewInvoice = 'WOd_afWE3aA',
    this.createNewProduct = 'b2I2NxiiMDM',
    this.createNewCollection = 'vh-n1uCvbAQ',
    this.createNewDeliveryNote = 'rBm51E0gZXY',
    this.createNewEstimate = 'HUYlCjkavdA',
    this.createNewPosBill = 'nRya8MQu53g',
    this.createNewPurchaseReturn = 'htOiSG8kVsg',
    this.createNewPurchaseOrder = 'DqDyjYz2rgQ',
    this.createNewService = '7XgfypMkG6E',
  });

  factory YouTubeVideoIdModel.fromJson(Map<String, dynamic> json) =>
      YouTubeVideoIdModel(
        createNewInvoice: json['create_new_invoice'],
        createNewProduct: json['create_new_product'],
        createNewCollection: json['create_new_collection'],
        createNewDeliveryNote: json['create_new_delivery_note'],
        createNewEstimate: json['create_new_estimate'],
        createNewPosBill: json['create_new_pos_bill'],
        createNewPurchaseReturn: json['create_new_purchase_return'],
        createNewPurchaseOrder: json['create_new_purchase_order'],
        createNewService: json['create_new_service'],
      );

  Map<String, dynamic> toJson() => {
        'create_new_invoice': createNewInvoice,
        'create_new_product': createNewProduct,
        'create_new_collection': createNewCollection,
        'create_new_delivery_note': createNewDeliveryNote,
        'create_new_estimate': createNewEstimate,
        'create_new_pos_bill': createNewPosBill,
        'create_new_purchase_return': createNewPurchaseReturn,
        'create_new_purchase_order': createNewPurchaseOrder,
        'create_new_service': createNewService,
      };
}
