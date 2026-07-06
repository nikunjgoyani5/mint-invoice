class AddInvoiceProduct {
  String? product;
  String? quantity;
  String? price;
  String? basePrice;
  String? priceWithDiscount;


  AddInvoiceProduct({
    this.product,
    this.quantity,
    this.priceWithDiscount,
    this.price,
    this.basePrice,
  });

  factory AddInvoiceProduct.fromJson(Map<String, dynamic> json) =>
      AddInvoiceProduct(
        product: json['product'],
        quantity: json['quantity'],
        price: json['price'],
        basePrice: json['basePrice'],
        priceWithDiscount: json['priceWithDiscount'],
      );

  Map<String, dynamic> toJson() => {
    'product': product,
    'quantity': quantity,
    'price': price,
    'basePrice': basePrice,
    'priceWithDiscount': priceWithDiscount,
  };
}

class AddInvoiceService {
  String? quantity;
  String? price;
  String? priceWithDiscount;
  String? service;

  AddInvoiceService({
    this.quantity,
    this.price,
    this.priceWithDiscount,
    this.service,
  });

  factory AddInvoiceService.fromJson(Map<String, dynamic> json) =>
      AddInvoiceService(
        quantity: json['quantity'],
        price: json['price'],
        priceWithDiscount: json['priceWithDiscount'],
        service: json['service'],
      );

  Map<String, dynamic> toJson() => {
    'quantity': quantity,
    'price': price,
    'priceWithDiscount': priceWithDiscount,
    'service': service,
  };
}

class ReceivedPayment {
  num? amount;
  String? paymentMethod;
  DateTime? date;
  String? transactionId;
  String? additionalNote;

  ReceivedPayment({
    this.amount,
    this.paymentMethod,
    this.date,
    this.transactionId,
    this.additionalNote,
  });

  factory ReceivedPayment.fromJson(Map<String, dynamic> json) =>
      ReceivedPayment(
        amount: json['amount'],
        paymentMethod: json['paymentMethod'],
        date: json['date'] == null ? null : DateTime.parse(json['date']),
        transactionId: json['transactionId'],
        additionalNote: json['additionalNote'],
      );

  Map<String, dynamic> toJson() => {
    'amount': amount,
    'paymentMethod': paymentMethod,
    'date': date?.toIso8601String(),
    'transactionId': transactionId,
    'additionalNote': additionalNote,
  };
}

class AddInvoicePaymentDetail {
  String? type;
  List<BankTransfers>? bankTransfer;
  List<Paypals>? paypal;
  List<Cheques>? cheque;
  List<OtherModes>? otherMode;

  AddInvoicePaymentDetail({
    this.type,
    this.bankTransfer,
    this.paypal,
    this.cheque,
    this.otherMode,
  });

  factory AddInvoicePaymentDetail.fromJson(Map<String, dynamic> json) =>
      AddInvoicePaymentDetail(
        type: json['type'],
        bankTransfer: json['bankTransfer'] == null
            ? []
            : List<BankTransfers>.from(
            json['bankTransfer']!.map((x) => BankTransfers.fromJson(x))),
        paypal: json['paypal'] == null
            ? []
            : List<Paypals>.from(
            json['paypal']!.map((x) => Paypals.fromJson(x))),
        cheque: json['cheque'] == null
            ? []
            : List<Cheques>.from(
            json['cheque']!.map((x) => Cheques.fromJson(x))),
        otherMode: json['otherMode'] == null
            ? []
            : List<OtherModes>.from(
            json['otherMode']!.map((x) => OtherModes.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    'type': type,
    'bankTransfer': bankTransfer == null
        ? []
        : List<dynamic>.from(bankTransfer!.map((x) => x.toJson())),
    'paypal': paypal == null
        ? []
        : List<dynamic>.from(paypal!.map((x) => x.toJson())),
    'cheque': cheque == null
        ? []
        : List<dynamic>.from(cheque!.map((x) => x.toJson())),
    'otherMode': otherMode == null
        ? []
        : List<dynamic>.from(otherMode!.map((x) => x.toJson())),
  };
}

class BankTransfers {
  String? bankName;
  String? branchName;
  String? accountNumber;
  String? ifscCode;
  String? accountHolderName;

  BankTransfers({
    this.bankName,
    this.branchName,
    this.accountNumber,
    this.ifscCode,
    this.accountHolderName,
  });

  factory BankTransfers.fromJson(Map<String, dynamic> json) => BankTransfers(
    bankName: json['bankName'],
    branchName: json['branchName'],
    accountNumber: json['accountNumber'],
    ifscCode: json['IFSCCode'],
    accountHolderName: json['accountHolderName'],
  );

  Map<String, dynamic> toJson() => {
    'bankName': bankName,
    'branchName': branchName,
    'accountNumber': accountNumber,
    'IFSCCode': ifscCode,
    'accountHolderName': accountHolderName,
  };
}

class Cheques {
  String? checkNumber;
  String? accountHolderName;
  String? accountNumber;

  Cheques({
    this.checkNumber,
    this.accountHolderName,
    this.accountNumber,
  });

  factory Cheques.fromJson(Map<String, dynamic> json) => Cheques(
    checkNumber: json['checkNumber'],
    accountHolderName: json['accountHolderName'],
    accountNumber: json['accountNumber'],
  );

  Map<String, dynamic> toJson() => {
    'checkNumber': checkNumber,
    'accountHolderName': accountHolderName,
    'accountNumber': accountNumber,
  };
}

class OtherModes {
  String? modeName;
  String? modeAddress;

  OtherModes({
    this.modeName,
    this.modeAddress,
  });

  factory OtherModes.fromJson(Map<String, dynamic> json) => OtherModes(
    modeName: json['modeName'],
    modeAddress: json['modeAddress'],
  );

  Map<String, dynamic> toJson() => {
    'modeName': modeName,
    'modeAddress': modeAddress,
  };
}

class Paypals {
  String? accountHolderName;
  String? id;

  Paypals({
    this.accountHolderName,
    this.id,
  });

  factory Paypals.fromJson(Map<String, dynamic> json) => Paypals(
    accountHolderName: json['accountHolderName'],
    id: json['id'],
  );

  Map<String, dynamic> toJson() => {
    'accountHolderName': accountHolderName,
    'id': id,
  };
}
