// To parse this JSON data, do
//
//     final dashboardModel = dashboardModelFromJson(jsonString);

import 'dart:convert';

DashboardModel dashboardModelFromJson(String str) =>
    DashboardModel.fromJson(json.decode(str));

String dashboardModelToJson(DashboardModel data) => json.encode(data.toJson());

class DashboardModel {
  bool? status;
  String? message;
  Data? data;

  DashboardModel({
    this.status,
    this.message,
    this.data,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) => DashboardModel(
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
  List<EData>? invoiceData;
  List<EGraphDatum>? invoiceGraphData;
  List<EData>? estimateData;
  List<EGraphDatum>? estimateGraphData;
  List<EData>? deliveryNotesData;
  List<EsDatum>? expencesData;
  List<EData>? purchasesData;
  int? totalInvoices;
  int? totalEstimates;
  int? totalDeliveryNotes;
  int? totalExpences;
  int? totalPurchases;
  Amounts? amounts;
  InvoiceCalendarData? invoiceCalendarData;

  Data({
    this.invoiceData,
    this.invoiceGraphData,
    this.estimateData,
    this.estimateGraphData,
    this.deliveryNotesData,
    this.expencesData,
    this.purchasesData,
    this.totalInvoices,
    this.totalEstimates,
    this.totalDeliveryNotes,
    this.totalExpences,
    this.totalPurchases,
    this.amounts,
    this.invoiceCalendarData,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        invoiceData: json['invoiceData'] == null
            ? []
            : List<EData>.from(
                json['invoiceData']!.map((x) => EData.fromJson(x))),
        invoiceGraphData: json['invoiceGraphData'] == null
            ? []
            : List<EGraphDatum>.from(
                json['invoiceGraphData']!.map((x) => EGraphDatum.fromJson(x))),
        estimateData: json['estimateData'] == null
            ? []
            : List<EData>.from(
                json['estimateData']!.map((x) => EData.fromJson(x))),
        estimateGraphData: json['estimateGraphData'] == null
            ? []
            : List<EGraphDatum>.from(
                json['estimateGraphData']!.map((x) => EGraphDatum.fromJson(x))),
        deliveryNotesData: json['deliveryNotesData'] == null
            ? []
            : List<EData>.from(
                json['deliveryNotesData']!.map((x) => EData.fromJson(x))),
        expencesData: json['expencesData'] == null
            ? []
            : List<EsDatum>.from(
                json['expencesData']!.map((x) => EsDatum.fromJson(x))),
        purchasesData: json['purchasesData'] == null
            ? []
            : List<EData>.from(
                json['purchasesData']!.map((x) => EData.fromJson(x))),
        totalInvoices: json['totalInvoices'],
        totalEstimates: json['totalEstimates'],
        totalDeliveryNotes: json['totalDeliveryNotes'],
        totalExpences: json['totalExpences'],
        totalPurchases: json['totalPurchases'],
        amounts:
            json['amounts'] == null ? null : Amounts.fromJson(json['amounts']),
        invoiceCalendarData: json['invoiceCalendarData'] == null
            ? null
            : InvoiceCalendarData.fromJson(json['invoiceCalendarData']),
      );

  Map<String, dynamic> toJson() => {
        'invoiceData': invoiceData == null
            ? []
            : List<dynamic>.from(invoiceData!.map((x) => x.toJson())),
        'invoiceGraphData': invoiceGraphData == null
            ? []
            : List<dynamic>.from(invoiceGraphData!.map((x) => x.toJson())),
        'estimateData': estimateData == null
            ? []
            : List<dynamic>.from(estimateData!.map((x) => x.toJson())),
        'estimateGraphData': estimateGraphData == null
            ? []
            : List<dynamic>.from(estimateGraphData!.map((x) => x.toJson())),
        'deliveryNotesData': deliveryNotesData == null
            ? []
            : List<dynamic>.from(deliveryNotesData!.map((x) => x.toJson())),
        'expencesData': expencesData == null
            ? []
            : List<dynamic>.from(expencesData!.map((x) => x.toJson())),
        'purchasesData': purchasesData == null
            ? []
            : List<dynamic>.from(purchasesData!.map((x) => x.toJson())),
        'totalInvoices': totalInvoices,
        'totalEstimates': totalEstimates,
        'totalDeliveryNotes': totalDeliveryNotes,
        'totalExpences': totalExpences,
        'totalPurchases': totalPurchases,
        'amounts': amounts?.toJson(),
        'invoiceCalendarData': invoiceCalendarData?.toJson(),
      };
}

class Amounts {
  num? collected;
  num? spend;
  num? total;

  Amounts({
    this.collected,
    this.spend,
    this.total,
  });

  factory Amounts.fromJson(Map<String, dynamic> json) => Amounts(
        collected: json['collected'],
        spend: json['spend'],
        total: json['total'],
      );

  Map<String, dynamic> toJson() => {
        'collected': collected,
        'spend': spend,
        'total': total,
      };
}

class EsDatum {
  String? itemId;
  String? itemName;
  String? client;
  String? orderNumber;
  int? unpaidAmount;
  String? total;
  String? issueDate;
  String? dueDate;
  bool? status;

  EsDatum({
    this.itemId,
    this.itemName,
    this.client,
    this.orderNumber,
    this.unpaidAmount,
    this.total,
    this.issueDate,
    this.dueDate,
    this.status,
  });

  factory EsDatum.fromJson(Map<String, dynamic> json) => EsDatum(
        itemId: json['itemId'],
        itemName: json['itemName'],
        client: json['client'],
        orderNumber: json['order_number'],
        unpaidAmount: json['unpaidAmount'],
        total: json['total'],
        issueDate: json['issueDate'],
        dueDate: json['dueDate'],
        status: json['status'],
      );

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'itemName': itemName,
        'client': client,
        'order_number': orderNumber,
        'unpaidAmount': unpaidAmount,
        'total': total,
        'issueDate': issueDate,
        'dueDate': dueDate,
        'status': status,
      };
}

class EData {
  String? itemId;
  String? itemName;
  String? client;
  var total;
  String? issueDate;
  int? unpaidAmount;
  String? dueDate;
  String? status;
  String? templateUrl;

  EData({
    this.itemId,
    this.itemName,
    this.client,
    this.total,
    this.issueDate,
    this.unpaidAmount,
    this.dueDate,
    this.status,
    this.templateUrl,
  });

  factory EData.fromJson(Map<String, dynamic> json) => EData(
        itemId: json['itemId'],
        itemName: json['itemName'],
        client: json['client'],
        total: json['total'],
        issueDate: json['issueDate'],
        unpaidAmount: json['unpaidAmount'],
        dueDate: json['dueDate'],
        status: json['status'],
        templateUrl: json['templateUrl'],
      );

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'itemName': itemName,
        'client': client,
        'total': total,
        'issueDate': issueDate,
        'unpaidAmount': unpaidAmount,
        'dueDate': dueDate,
        'status': status,
        'templateUrl': templateUrl,
      };
}

class EGraphDatum {
  String? label;
  int? value;

  EGraphDatum({
    this.label,
    this.value,
  });

  factory EGraphDatum.fromJson(Map<String, dynamic> json) => EGraphDatum(
        label: json['label'],
        value: json['value'],
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
      };
}

class InvoiceCalendarData {
  int? paidInvoice;
  int? unPaidInvoice;
  int? overdueInvoice;
  List<CalendarDatum>? calendarData;

  InvoiceCalendarData({
    this.paidInvoice,
    this.unPaidInvoice,
    this.overdueInvoice,
    this.calendarData,
  });

  factory InvoiceCalendarData.fromJson(Map<String, dynamic> json) =>
      InvoiceCalendarData(
        paidInvoice: json['paidInvoice'],
        unPaidInvoice: json['unPaidInvoice'],
        overdueInvoice: json['overdueInvoice'],
        calendarData: json['calendarData'] == null
            ? []
            : List<CalendarDatum>.from(
                json['calendarData']!.map((x) => CalendarDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'paidInvoice': paidInvoice,
        'unPaidInvoice': unPaidInvoice,
        'overdueInvoice': overdueInvoice,
        'calendarData': calendarData == null
            ? []
            : List<dynamic>.from(calendarData!.map((x) => x.toJson())),
      };
}

class CalendarDatum {
  DateTime? date;
  int? paid;
  int? unpaid;
  int? overdue;

  CalendarDatum({
    this.date,
    this.paid,
    this.unpaid,
    this.overdue,
  });

  factory CalendarDatum.fromJson(Map<String, dynamic> json) => CalendarDatum(
        date: json['date'] == null ? null : DateTime.parse(json['date']),
        paid: json['paid'],
        unpaid: json['unpaid'],
        overdue: json['overdue'],
      );

  Map<String, dynamic> toJson() => {
        'date':
            "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        'paid': paid,
        'unpaid': unpaid,
        'overdue': overdue,
      };
}
