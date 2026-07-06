import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/widgets.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../exports.dart';
import '../../data/models/all_product_reaponse.dart';
import '../../data/models/all_service_response_model.dart';
import '../../data/models/pdf_model.dart';
import '../../utils/formater.dart';

class PdfService {
  static String? currency;
  static Font? currencyFont;
  static num subTotal = 0.0;

  static Future<bool> requestPermission(
      {required Permission permission}) async {
    final reslut = permission.request();

    if (await reslut.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    } else if (await reslut.isGranted) {
      return true;
    } else {
      return false;
    }
  }

  static Future<Permission> storePermission() async {
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        return Permission.photos;
      } else {
        return Permission.storage;
      }
    } else {
      return Permission.photos;
    }
  }

  static Future<File?> savePdf2({
    required bool isPreview,
    required Document pdf,
    required String pdfName,
  }) async {
    final bytes = await pdf.save();
    Directory? dir;

    if (isPreview) {
      dir = await getApplicationCacheDirectory();
    } else {
      if (GetPlatform.isAndroid) {
        Directory? tempDir = await getApplicationCacheDirectory();
        // String basePath = tempDir.path.split('/Android').first;
        dir = tempDir;
      } else {
        Directory storagePath = await getApplicationCacheDirectory();
        dir = Directory('${storagePath.path}/Invoice Maker');
      }
    }

    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }

    final filePath = '${dir.path}/$pdfName';
    File file = File(filePath);

    await file.writeAsBytes(bytes);

    final fileExists = await file.exists();
    if (!fileExists) {
      return null;
    }

    log('File saved at: $filePath');
    return file;
  }

/*
  static Future<File> savePdf({
    required bool isPreview,
    required Document pdf,
    required String pdfName,
  }) async {
    final bytes = await pdf.save();
    Directory? dir;

    if (isPreview) {
      dir = await getApplicationCacheDirectory(); // For preview, use cache
    } else {
      dir =
          await getApplicationDocumentsDirectory(); // Use documents directory for permanent storage
    }

    // Ensure directory exists
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }

    final filePath = '${dir.path}/$pdfName';
    File file = File(filePath);

    // Write bytes to the file
    await file.writeAsBytes(bytes);

    // Log file details for debugging
    final fileExists = await file.exists();
    if (!fileExists) {
      throw Exception('File path not found after saving: $filePath');
    }

    log('File saved at: $filePath');
    return file;
  }
*/

  static Future<pw.Font> getFont() async {
    return pw.Font.ttf(
      await rootBundle.load('fonts/roboto/Roboto-Regular.ttf'),
    );
  }

  static pw.Widget commonText(
      {required String title,
      double? fontSize,
      pw.FontWeight? fontWeight,
      pw.EdgeInsets? padding,
      PdfColor? color}) {
    return pw.Padding(
        padding: padding ??
            const pw.EdgeInsets.symmetric(vertical: .3 * PdfPageFormat.mm),
        child: pw.Text(title,
            style: pw.TextStyle(
                color: color ?? PdfColors.black,
                fontSize: fontSize,
                font: currencyFont,
                fontWeight: fontWeight)));
  }

  static pw.Widget buildInvoiceTable(
      {required PdfModel pdfModel, required bool isInvoice}) {
    final headers = getHeader(pdfModel);

    final data = getDataList(pdfModel);
    return (pdfModel.billType == 'Delivery Note' && pdfModel.hideItem == true)
        ? pw.SizedBox.shrink()
        : pw.Table.fromTextArray(
            headers: headers,
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            data: data,
            headerHeight: 40,
            headerDecoration: const pw.BoxDecoration(
                border: pw.Border(
                    bottom: pw.BorderSide(width: 1, color: PdfColors.black))),
            border: const pw.TableBorder(
              horizontalInside: pw.BorderSide.none,
            ),
            cellStyle: pw.TextStyle(font: currencyFont),
            cellHeight: 30,
            columnWidths: tableRowWidths(pdfModel),
            cellAlignments: tableAlignment(pdfModel));
  }

  static List getHeader(PdfModel pdfModel) {
    return (pdfModel.items.isNotEmpty)
        ? [
            'Item',
            'Description',
            'Quantity',
            'Price',
            'Discount',
            'Tax',
            'Amount'
          ]
        : [];
  }

  static Map<int, pw.Alignment> tableAlignment(PdfModel pdfModel) {
    return {
      0: pw.Alignment.centerLeft,
      1: pw.Alignment.centerLeft,
      2: pw.Alignment.center,
      3: pw.Alignment.center,
      4: pw.Alignment.center,
      5: pw.Alignment.center,
      6: pw.Alignment.center,
    };
  }

  static Map<int, pw.TableColumnWidth> tableRowWidths(PdfModel pdfModel) {
    if (pdfModel.discountType == 'Per Item' && pdfModel.taxType == 'Per Item') {
      return {
        0: const pw.FlexColumnWidth(1),
        1: const pw.FlexColumnWidth(2),
        2: const pw.FlexColumnWidth(1),
        3: const pw.FlexColumnWidth(1),
        4: const pw.FlexColumnWidth(1),
        5: const pw.FlexColumnWidth(1),
        6: const pw.FlexColumnWidth(1),
      };
    } else if (pdfModel.discountType == 'Per Item' &&
        pdfModel.taxType != 'Per Item') {
      return {
        0: const pw.FlexColumnWidth(1),
        1: const pw.FlexColumnWidth(2),
        2: const pw.FlexColumnWidth(1),
        3: const pw.FlexColumnWidth(1),
        4: const pw.FlexColumnWidth(1),
        5: const pw.FlexColumnWidth(1),
      };
    } else if (pdfModel.discountType != 'Per Item' &&
        pdfModel.taxType == 'Per Item') {
      return {
        0: const pw.FlexColumnWidth(1),
        1: const pw.FlexColumnWidth(2),
        2: const pw.FlexColumnWidth(1),
        3: const pw.FlexColumnWidth(1),
        4: const pw.FlexColumnWidth(1),
        5: const pw.FlexColumnWidth(1),
      };
    } else {
      return {
        0: const pw.FlexColumnWidth(1),
        1: const pw.FlexColumnWidth(2),
        2: const pw.FlexColumnWidth(1),
        3: const pw.FlexColumnWidth(1),
        4: const pw.FlexColumnWidth(1),
      };
    }
  }

  static pw.Widget buildTotalBox(
      {required PdfModel pdfModel, required bool isInvoice}) {
    num totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                getDiscount(pdfModel: pdfModel)) +
            getTax(pdfModel: pdfModel)) +
        pdfModel.totalChargeAmount;

    double dueAmount = totalAmount - pdfModel.paidAmount;

    return (pdfModel.billType == 'Delivery Note' &&
            pdfModel.hideItemPrice == true)
        ? pw.SizedBox.shrink()
        : pw.Container(
            alignment: pw.Alignment.centerRight,
            child: pw.Row(children: [
              pw.Spacer(flex: 1),
              pw.Expanded(
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                    commonRowText(
                        title: 'Subtotal',
                        value: '$currency ${subTotal.toStringAsFixed(2)}'),
                    commonRowText(
                        title: getDiscountHeader(pdfModel: pdfModel),
                        value:
                            '$currency ${getDiscount(pdfModel: pdfModel).toStringAsFixed(2)}'),
                    commonRowText(
                        title: 'Tax',
                        value:
                            '$currency ${getTax(pdfModel: pdfModel).toStringAsFixed(2)}'),
                    commonRowText(
                        title: 'Charges',
                        value:
                            '$currency ${pdfModel.totalChargeAmount.toStringAsFixed(2)}'),
                    if (pdfModel.shippingAmount != null)
                      commonRowText(
                          title: 'Shipping',
                          value:
                              '$currency ${pdfModel.shippingAmount!.toStringAsFixed(2)}'),
                    commonRowText(
                        title: 'Total',
                        value: '$currency ${totalAmount.toStringAsFixed(2)}'),
                    // '$currency ${pdfModel.totalAmount.toStringAsFixed(2)}'),
                    if (isInvoice)
                      commonRowText(
                          title: 'Received Payments',
                          value:
                              '$currency ${pdfModel.paidAmount.toStringAsFixed(2)}'),
                    pw.Divider(),
                    commonRowText(
                        title: 'Amount due',
                        value: '$currency ${dueAmount.toStringAsFixed(2)}'),
                    // '$currency ${pdfModel.amountDue.toStringAsFixed(2)}'),
                    if (pdfModel.amountDue == 0.00)
                      commonText(title: 'Paid', color: PdfColors.green)
                  ]))
            ]));
  }

  static pw.Widget commonRowText(
      {required String title, required String value}) {
    return pw.Container(
        width: double.infinity,
        child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(child: commonText(title: title)),
              commonText(title: value),
            ]));
  }

  static String getDiscountHeader({required PdfModel pdfModel}) {
    if (pdfModel.discountType == 'On Total') {
      if (pdfModel.discountSubType == 'percentage') {
        return 'Discount (${pdfModel.discountAmount.toStringAsFixed(2)}%)';
      } else {
        return 'Discount';
      }
    } else {
      return 'Discount';
    }
  }

  static double getDiscount({required PdfModel pdfModel}) {
    double discount = 0.00;
    if (pdfModel.discountType == 'No Discount') {
      discount = 0.00;
    } else if (pdfModel.discountType == 'On Total') {
      if (pdfModel.discountSubType == 'percentage') {
        discount = pdfModel.subTotalAmount * pdfModel.discountAmount / 100;
      } else {
        discount = pdfModel.discountAmount;
      }
    } else {
      for (var item in pdfModel.items) {
        discount = discount + item.discount!.discountAmount!;
      }
    }
    return discount;
  }

  static double getTax({required PdfModel pdfModel}) {
    // double tax = 0.00;
    // if (pdfModel.taxType == 'No Tax') {
    //   tax = 0.00;
    // } else if (pdfModel.taxType == 'On Total') {
    //   double totalTax = 0.0;
    //   totalTax = pdfModel.totalTax;
    //   tax = totalTax;
    // } else {
    //   tax = tax + pdfModel.totalTax;
    // }
    // return tax;

    double tax = 0.00;
    double finalDiscount = 0.00;

    if (pdfModel.fromLiveSetting == true) {
      finalDiscount = pdfModel.discountAmount;
    } else {
      finalDiscount = getDiscount(pdfModel: pdfModel);
    }

    if (pdfModel.taxType == 'No Tax') {
      tax = 0.00;
    } else if (pdfModel.taxType == 'On Total') {
      if (pdfModel.alloverTaxList != null) {
        for (int i = 0; i < pdfModel.alloverTaxList!.length; i++) {
          if (pdfModel.alloverTaxList![i].taxDeduction == 0) {
            tax = tax +
                (pdfModel.subTotalAmount - finalDiscount) *
                    (pdfModel.alloverTaxList?[i].value ?? 0.0) /
                    100;
          } else {
            tax = tax -
                (pdfModel.subTotalAmount - finalDiscount) *
                    (pdfModel.alloverTaxList?[i].value ?? 0.0) /
                    100;
          }
        }
      }
    } else {
      tax = tax + pdfModel.totalTax;
    }
    return tax;
  }

  static generatePdfWithNetworkImage(String url) async {
    final pdf = pw.Document();
    String imageUrl = url;

    final response = await http.get(Uri.parse(imageUrl));
    if (response.statusCode == 200) {
      // Decode the image using the image package
      final image = img.decodeImage(response.bodyBytes);
      if (image != null) {
        return image;
      } else {
        debugPrint('Failed to decode the image.');
        return null;
      }
    } else {
      debugPrint(
          'Failed to fetch the image. Status code: ${response.statusCode}');
      return null;
    }
  }

  static Future generateOldTemplate({
    required bool isPreview,
    required PdfModel pdfModel,
    required Uint8List background,
    required bool isInvoice,
  }) async {
    subTotal = 0;
    List<Uint8List?> paymentsOptionButton = [];

    currency = '₹';

    currencyFont = await getFont();
    final pdf = pw.Document();
    final imgLogo = await rootBundle.load(Platform.isAndroid
        ? Assets.images.mintLogoPng.path
        : Assets.images.mintLogoIos.path);
    final imageBytes = imgLogo.buffer.asUint8List();

    dynamic signature;
    dynamic logo;
    dynamic attachment;
    if (pdfModel.signatureImage != null) {
      if (pdfModel.signatureImage!.startsWith('https') ||
          pdfModel.signatureImage!.startsWith('http')) {
        signature = await generatePdfWithNetworkImage(pdfModel.signatureImage!);
      } else {
        final file = File(pdfModel.signatureImage!);
        if (await file.exists()) {
          final Uint8List fileBytes = await file.readAsBytes();
          signature = fileBytes;
        } else {
          signature = null;
        }
      }
    }

    if (pdfModel.billfrom.logo != null) {
      logo = await generatePdfWithNetworkImage(pdfModel.billfrom.logo!);
    }

    pdf.addPage(
      pw.MultiPage(
        maxPages: 1000,
        margin: const pw.EdgeInsets.all(25),
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return [
            pw.Column(
              children: [
                pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.SizedBox(
                        height: 100,
                        width: 100,
                        child: pdfModel.billfrom.logo != null
                            ? pw.Image(
                                pw.MemoryImage(
                                  Uint8List.fromList(img.encodeJpg(logo)),
                                ),
                                fit: pw.BoxFit.fill,
                              )
                            : pw.Image(
                                pw.MemoryImage(
                                  imageBytes,
                                ),
                                fit: pw.BoxFit.fill,
                              ),
                      ),
                      pw.SizedBox(width: 6),
                      pw.Expanded(
                        child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              if (pdfModel.billfrom.name?.isNotEmpty ?? false)
                                pw.Text(
                                  pdfModel.billfrom.name?.toUpperCase() ?? '',
                                  style: pw.TextStyle(
                                      fontSize: 13,
                                      color: PdfColors.black,
                                      fontWeight: pw.FontWeight.bold),
                                ),
                              if (pdfModel
                                      .billfrom.address?.street?.isNotEmpty ??
                                  false)
                                pw.Text(
                                  pdfModel.billfrom.address?.street ?? '',
                                  overflow: pw.TextOverflow.span,
                                  style: pw.TextStyle(
                                      fontSize: 10,
                                      fontWeight: pw.FontWeight.normal),
                                ),
                              if ((pdfModel
                                          .billfrom.address?.city?.isNotEmpty ??
                                      false) ||
                                  (pdfModel.billfrom.address?.state
                                          ?.isNotEmpty ??
                                      false))
                                pw.Text(
                                  '${pdfModel.billfrom.address?.city ?? ''}, ${pdfModel.billfrom.address?.state ?? ''}',
                                  style: const pw.TextStyle(fontSize: 10),
                                ),
                              if (pdfModel.billfrom.address?.postalCode
                                      ?.isNotEmpty ??
                                  false)
                                pw.Text(
                                  pdfModel.billfrom.address?.postalCode ?? '',
                                  style: const pw.TextStyle(fontSize: 10),
                                ),
                              if (pdfModel.billfrom.email?.isNotEmpty ?? false)
                                pw.Text(
                                  pdfModel.billfrom.email ?? '',
                                  style: const pw.TextStyle(fontSize: 10),
                                ),
                              if (pdfModel.billfrom.mobileNumber
                                  .toString()
                                  .isNotEmpty)
                                pw.Text(
                                  pdfModel.billfrom.mobileNumber?.toString() ??
                                      '',
                                  style: const pw.TextStyle(fontSize: 10),
                                ),
                            ]),
                      ),
                      pw.SizedBox(width: 10),
                      pdfModel.billType == 'Invoice'
                          ? pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                  pw.Row(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.end,
                                      children: [
                                        pw.Text(
                                          'INVOICE',
                                          style: pw.TextStyle(
                                              fontSize: 13,
                                              color: PdfColors.black,
                                              letterSpacing: 1.2,
                                              fontWeight: pw.FontWeight.bold),
                                        ),
                                      ]),
                                  pw.Row(children: [
                                    pw.Text(
                                      'Invoice: ',
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.black,
                                          fontWeight: pw.FontWeight.bold),
                                    ),
                                    pw.SizedBox(
                                      width: 200,
                                      child: pw.Text(
                                        truncateText(pdfModel.number),
                                        // pdfModel.number,
                                        // maxLines: 2,
                                        // overflow: pw.TextOverflow.clip,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.grey,
                                            fontWeight: pw.FontWeight.normal),
                                      ),
                                    ),
                                  ]),
                                  pw.Row(children: [
                                    pw.Text(
                                      'Invoice date: ',
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.black,
                                          fontWeight: pw.FontWeight.bold),
                                    ),
                                    pw.Text(
                                      Formater.formatDateToString(
                                          pdfModel.date),
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.normal),
                                    ),
                                  ]),
                                ])
                          : pdfModel.billType == 'Estimate'
                              ? pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                      pw.Text(
                                        'ESTIMATE',
                                        style: pw.TextStyle(
                                            fontSize: 13,
                                            color: PdfColors.black,
                                            letterSpacing: 1,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                      pw.Row(children: [
                                        pw.Text(
                                          'Estimate: ',
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.bold),
                                        ),
                                        pw.SizedBox(
                                          width: 200,
                                          child: pw.Text(
                                            truncateText(pdfModel.number),
                                            style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.grey,
                                                fontWeight:
                                                    pw.FontWeight.normal),
                                          ),
                                        ),
                                      ]),
                                      pw.Row(children: [
                                        pw.Text(
                                          'Estimate date: ',
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.bold),
                                        ),
                                        pw.Text(
                                          Formater.formatDateToString(
                                              pdfModel.date),
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.grey,
                                              fontWeight: pw.FontWeight.normal),
                                        ),
                                      ]),
                                    ])
                              : pdfModel.billType == 'Delivery Note'
                                  ? pw.Column(
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.end,
                                      children: [
                                          pw.Text(
                                            'DELIVERY NOTE',
                                            style: pw.TextStyle(
                                                fontSize: 13,
                                                color: PdfColors.black,
                                                letterSpacing: 1.2,
                                                fontWeight: pw.FontWeight.bold),
                                          ),
                                          pw.Row(children: [
                                            pw.Text(
                                              'Delivery note: ',
                                              style: pw.TextStyle(
                                                  fontSize: 10,
                                                  color: PdfColors.black,
                                                  fontWeight:
                                                      pw.FontWeight.bold),
                                            ),
                                            pw.SizedBox(
                                              width: 200,
                                              child: pw.Text(
                                                truncateText(pdfModel.number),
                                                // pdfModel.number,

                                                style: pw.TextStyle(
                                                    fontSize: 10,
                                                    color: PdfColors.grey,
                                                    fontWeight:
                                                        pw.FontWeight.normal),
                                              ),
                                            ),
                                          ]),
                                          pw.Row(children: [
                                            pw.Text(
                                              'Delivery note date: ',
                                              style: pw.TextStyle(
                                                  fontSize: 10,
                                                  color: PdfColors.black,
                                                  fontWeight:
                                                      pw.FontWeight.bold),
                                            ),
                                            pw.Text(
                                              Formater.formatDateToString(
                                                  pdfModel.date),
                                              style: pw.TextStyle(
                                                  fontSize: 10,
                                                  color: PdfColors.grey,
                                                  fontWeight:
                                                      pw.FontWeight.normal),
                                            ),
                                          ]),
                                        ])
                                  : pdfModel.billType == 'Purchase Order'
                                      ? pw.Column(
                                          crossAxisAlignment:
                                              pw.CrossAxisAlignment.end,
                                          children: [
                                              pw.Text(
                                                'PURCHASE ORDER',
                                                style: pw.TextStyle(
                                                    fontSize: 13,
                                                    color: PdfColors.black,
                                                    letterSpacing: 1.2,
                                                    fontWeight:
                                                        pw.FontWeight.bold),
                                              ),
                                              pw.Row(children: [
                                                pw.Text(
                                                  'Order number: ',
                                                  style: pw.TextStyle(
                                                      fontSize: 10,
                                                      color: PdfColors.black,
                                                      fontWeight:
                                                          pw.FontWeight.bold),
                                                ),
                                                pw.SizedBox(
                                                  width: 200,
                                                  child: pw.Text(
                                                    truncateText(
                                                        pdfModel.number),
                                                    // pdfModel.number,

                                                    style: pw.TextStyle(
                                                        fontSize: 10,
                                                        color: PdfColors.grey,
                                                        fontWeight: pw
                                                            .FontWeight.normal),
                                                  ),
                                                ),
                                              ]),
                                              pw.Row(children: [
                                                pw.Text(
                                                  'Purchase order date: ',
                                                  style: pw.TextStyle(
                                                      fontSize: 10,
                                                      color: PdfColors.black,
                                                      fontWeight:
                                                          pw.FontWeight.bold),
                                                ),
                                                pw.Text(
                                                  Formater.formatDateToString(
                                                      pdfModel.date),
                                                  style: pw.TextStyle(
                                                      fontSize: 10,
                                                      color: PdfColors.grey,
                                                      fontWeight:
                                                          pw.FontWeight.normal),
                                                ),
                                              ]),
                                            ])
                                      : pw.Column(
                                          crossAxisAlignment:
                                              pw.CrossAxisAlignment.end,
                                          children: [
                                              pw.Text(
                                                'PURCHASE RETURN',
                                                style: pw.TextStyle(
                                                    fontSize: 13,
                                                    color: PdfColors.black,
                                                    letterSpacing: 1.2,
                                                    fontWeight:
                                                        pw.FontWeight.bold),
                                              ),
                                              pw.Row(children: [
                                                pw.Text(
                                                  'Purchase return: ',
                                                  style: pw.TextStyle(
                                                      fontSize: 10,
                                                      color: PdfColors.black,
                                                      fontWeight:
                                                          pw.FontWeight.bold),
                                                ),
                                                pw.SizedBox(
                                                  width: 200,
                                                  child: pw.Text(
                                                    truncateText(
                                                        pdfModel.number),
                                                    style: pw.TextStyle(
                                                        fontSize: 10,
                                                        color: PdfColors.grey,
                                                        fontWeight: pw
                                                            .FontWeight.normal),
                                                  ),
                                                ),
                                              ]),
                                              pw.Row(children: [
                                                pw.Text(
                                                  'Purchase return date: ',
                                                  style: pw.TextStyle(
                                                      fontSize: 10,
                                                      color: PdfColors.black,
                                                      fontWeight:
                                                          pw.FontWeight.bold),
                                                ),
                                                pw.Text(
                                                  Formater.formatDateToString(
                                                      pdfModel.date),
                                                  style: pw.TextStyle(
                                                      fontSize: 10,
                                                      color: PdfColors.grey,
                                                      fontWeight:
                                                          pw.FontWeight.normal),
                                                ),
                                              ]),
                                            ]),
                      pw.SizedBox(width: 20),
                    ]),

                pw.SizedBox(height: 10),
                pw.Container(
                    color: PdfColors.green, height: 2, width: double.infinity),
                pw.SizedBox(height: 18),
                pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.SizedBox(width: 14),
                      pdfModel.billType == 'Purchase Order' ||
                              pdfModel.billType == 'Purchase Return'
                          ? pw.Expanded(
                              child: pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                    pw.Text(
                                      'Bill to:',
                                      style: pw.TextStyle(
                                          fontSize: 15,
                                          color: PdfColors.black,
                                          fontWeight: pw.FontWeight.normal),
                                    ),
                                    pw.SizedBox(height: 5),
                                    if (pdfModel.supplier?.name?.isNotEmpty ??
                                        false)
                                      pw.Text(
                                        truncateText(
                                            pdfModel.supplier?.name ?? ''),
                                        textAlign: pw.TextAlign.left,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                    if (pdfModel.supplier?.address != null &&
                                        pdfModel.supplier?.address?.street !=
                                            null)
                                      pw.Text(
                                        truncateText(
                                          pdfModel.supplier?.address?.street ??
                                              '',
                                        ),
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.normal),
                                      ),
                                    if (pdfModel.supplier?.address != null &&
                                            pdfModel.supplier?.address?.city !=
                                                null ||
                                        pdfModel.supplier?.address?.state !=
                                            null)
                                      pw.Text(
                                        '${pdfModel.supplier?.address?.city ?? ''}, ${pdfModel.supplier?.address?.state ?? ''}',
                                        textAlign: pw.TextAlign.right,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                    if (pdfModel.supplier?.address != null &&
                                        pdfModel.supplier?.address?.country !=
                                            null)
                                      pw.Text(
                                        pdfModel.supplier?.address?.country ??
                                            '',
                                        textAlign: pw.TextAlign.right,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                    if (pdfModel.supplier?.email != null &&
                                        (pdfModel.supplier?.email?.isNotEmpty ??
                                            false))
                                      pw.Text(
                                        truncateText(
                                          pdfModel.supplier?.email ?? '',
                                        ),
                                        textAlign: pw.TextAlign.start,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                    if (pdfModel.supplier?.mobileNumber !=
                                            null &&
                                        (pdfModel.supplier?.mobileNumber
                                                ?.isNotEmpty ??
                                            false))
                                      pw.Text(
                                        pdfModel.supplier?.mobileNumber ?? '',
                                        textAlign: pw.TextAlign.start,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                  ]),
                            )
                          : pw.Expanded(
                              child: pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                    pw.Text(
                                      'Bill to:',
                                      style: pw.TextStyle(
                                          fontSize: 15,
                                          color: PdfColors.black,
                                          fontWeight: pw.FontWeight.normal),
                                    ),
                                    pw.SizedBox(height: 5),
                                    if (pdfModel.billTo?.name?.isNotEmpty ??
                                        false)
                                      pw.Text(
                                        truncateText(
                                          pdfModel.billTo?.name ?? '',
                                        ),
                                        textAlign: pw.TextAlign.right,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                    if (pdfModel.billTo?.address != null &&
                                        pdfModel.billTo?.address?.street !=
                                            null)
                                      pw.Text(
                                        truncateText(
                                          pdfModel.billTo?.address?.street ??
                                              '',
                                        ),
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.normal),
                                      ),
                                    if (pdfModel.billTo?.address != null &&
                                            pdfModel.billTo?.address?.city !=
                                                null ||
                                        pdfModel.billTo?.address?.state != null)
                                      pw.Text(
                                        truncateText(
                                          '${pdfModel.billTo?.address?.city ?? ''}, ${pdfModel.billTo?.address?.state ?? ''}',
                                        ),
                                        textAlign: pw.TextAlign.right,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                    if (pdfModel.billTo?.address != null &&
                                        pdfModel.billTo?.address?.postalCode !=
                                            null)
                                      pw.Text(
                                        truncateText(
                                          pdfModel.billTo?.address
                                                  ?.postalCode ??
                                              '',
                                        ),
                                        textAlign: pw.TextAlign.right,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                    if (pdfModel.billTo?.address != null &&
                                        pdfModel.billTo?.address?.country !=
                                            null)
                                      pw.Text(
                                        pdfModel.billTo?.address?.country ?? '',
                                        textAlign: pw.TextAlign.right,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                    if (pdfModel.billTo?.email != null &&
                                        (pdfModel.billTo?.email?.isNotEmpty ??
                                            false))
                                      pw.Text(
                                        truncateText(
                                          pdfModel.billTo?.email ?? '',
                                        ),
                                        textAlign: pw.TextAlign.start,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                    if (pdfModel.billTo?.mobileNumber != null &&
                                        (pdfModel.billTo?.mobileNumber
                                                ?.isNotEmpty ??
                                            false))
                                      pw.Text(
                                        pdfModel.billTo?.mobileNumber ?? '',
                                        textAlign: pw.TextAlign.start,
                                        style: const pw.TextStyle(fontSize: 10),
                                      ),
                                  ]),
                            ),
                      pw.SizedBox(width: 20),
                      pw.Expanded(
                        child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              if (pdfModel.billTo?.address?.street != null ||
                                  pdfModel.billTo?.address?.city != null ||
                                  pdfModel.billTo?.address?.state != null ||
                                  pdfModel.billTo?.address?.postalCode !=
                                      null ||
                                  pdfModel.billTo?.address?.country != null)
                                pw.Text(
                                  'Ship to',
                                  textAlign: pw.TextAlign.start,
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      fontSize: 15,
                                      color: PdfColors.black),
                                ),
                              if (pdfModel.billTo?.address?.street != null)
                                pw.SizedBox(height: 5),
                              pw.Text(
                                pdfModel.billTo?.address?.street ?? '',
                                textAlign: pw.TextAlign.start,
                                style: pw.TextStyle(
                                  fontSize: 13,
                                  fontWeight: pw.FontWeight.normal,
                                ),
                              ),
                              if (pdfModel.billTo?.address?.city != null ||
                                  pdfModel.billTo?.address?.state != null)
                                pw.SizedBox(height: 5),
                              pw.Text(
                                '${pdfModel.billTo?.address?.city ?? ''}, ${pdfModel.billTo?.address?.state ?? ''}',
                                style: const pw.TextStyle(fontSize: 13),
                                textAlign: pw.TextAlign.start,
                              ),
                              if (pdfModel.billTo?.address?.postalCode != null)
                                pw.SizedBox(height: 5),
                              pw.Text(
                                pdfModel.billTo?.address?.postalCode ?? '',
                                style: const pw.TextStyle(fontSize: 13),
                                textAlign: pw.TextAlign.start,
                              ),
                              if (pdfModel.billTo?.address?.country != null)
                                pw.SizedBox(height: 5),
                              pw.Text(
                                pdfModel.billTo?.address?.country ?? '',
                                style: const pw.TextStyle(fontSize: 13),
                                textAlign: pw.TextAlign.start,
                              ),
                            ]),
                      ),
                      pw.SizedBox(width: 20),
                    ]),
                pw.SizedBox(height: 14),

                buildInvoiceTable(
                  pdfModel: pdfModel,
                  isInvoice: isInvoice,
                ),

                pw.SizedBox(height: 2),

                buildTotalBox(pdfModel: pdfModel, isInvoice: isInvoice),

                pw.SizedBox(height: 10),

                pw.Container(
                    color: PdfColors.green100,
                    height: 2,
                    width: double.infinity),

                pw.SizedBox(height: 14),

                pw.Wrap(
                  spacing: 10, // Space between columns
                  runSpacing: 15, // Space between rows
                  children: List.generate(
                    pdfModel.allPaymentMethods?.length ?? 0,
                    (index) {
                      return pw.SizedBox(
                        width: 170,
                        child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              if (pdfModel.allPaymentMethods?[index].bankName !=
                                  null)
                                pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'Bank: ',
                                        textAlign: pw.TextAlign.start,
                                        style: const pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                          pdfModel.allPaymentMethods?[index]
                                                  .bankName ??
                                              '',
                                          textAlign: pw.TextAlign.start,
                                          overflow: pw.TextOverflow.span,
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.bold),
                                        ),
                                      ),
                                    ]),
                              if (pdfModel.allPaymentMethods?[index]
                                      .accountHolderName !=
                                  null)
                                pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'Holder name: ',
                                        textAlign: pw.TextAlign.start,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                            pdfModel.allPaymentMethods?[index]
                                                    .accountHolderName ??
                                                '',
                                            textAlign: pw.TextAlign.start,
                                            style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight:
                                                    pw.FontWeight.normal),
                                            overflow: pw.TextOverflow.span),
                                      ),
                                    ]),
                              if (pdfModel.allPaymentMethods?[index]
                                      .accountNumber !=
                                  null)
                                pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'Account number: ',
                                        textAlign: pw.TextAlign.start,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.bold,
                                            color: PdfColors.black),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                          pdfModel.allPaymentMethods?[index]
                                                  .accountNumber ??
                                              '',
                                          overflow: pw.TextOverflow.span,
                                          textAlign: pw.TextAlign.start,
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.normal),
                                        ),
                                      ),
                                    ]),
                              if (pdfModel
                                      .allPaymentMethods?[index].branchName !=
                                  null)
                                pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'Branch name: ',
                                        textAlign: pw.TextAlign.start,
                                        style: pw.TextStyle(
                                            fontWeight: pw.FontWeight.bold,
                                            fontSize: 10,
                                            color: PdfColors.black),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                          pdfModel.allPaymentMethods?[index]
                                                  .branchName ??
                                              '',
                                          overflow: pw.TextOverflow.span,
                                          textAlign: pw.TextAlign.start,
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.normal),
                                        ),
                                      ),
                                    ]),
                              if (pdfModel.allPaymentMethods?[index].chequeId !=
                                  null)
                                pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'Check id: ',
                                        textAlign: pw.TextAlign.start,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.bold,
                                            color: PdfColors.black),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                          pdfModel.allPaymentMethods?[index]
                                                  .chequeId ??
                                              '',
                                          overflow: pw.TextOverflow.span,
                                          textAlign: pw.TextAlign.start,
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.normal),
                                        ),
                                      ),
                                    ]),
                              if (pdfModel.allPaymentMethods?[index].paypalId !=
                                  null)
                                pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'Paypal id: ',
                                        textAlign: pw.TextAlign.start,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.bold,
                                            color: PdfColors.black),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                          pdfModel.allPaymentMethods?[index]
                                                  .paypalId ??
                                              '',
                                          textAlign: pw.TextAlign.start,
                                          overflow: pw.TextOverflow.span,
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.normal),
                                        ),
                                      ),
                                    ]),
                              if (pdfModel.allPaymentMethods?[index].ifscCode !=
                                  null)
                                pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'IFSC: ',
                                        textAlign: pw.TextAlign.start,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.bold,
                                            color: PdfColors.black),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                          pdfModel.allPaymentMethods?[index]
                                                  .ifscCode ??
                                              '',
                                          textAlign: pw.TextAlign.start,
                                          overflow: pw.TextOverflow.span,
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.normal),
                                        ),
                                      ),
                                    ]),
                              if (pdfModel.allPaymentMethods?[index].address !=
                                  null)
                                pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'Address:',
                                        textAlign: pw.TextAlign.start,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.bold,
                                            color: PdfColors.black),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                          pdfModel.allPaymentMethods?[index]
                                                  .address ??
                                              '',
                                          textAlign: pw.TextAlign.start,
                                          style: pw.TextStyle(
                                              fontSize: 10,
                                              color: PdfColors.black,
                                              fontWeight: pw.FontWeight.bold),
                                          overflow: pw.TextOverflow.span,
                                        ),
                                      ),
                                    ]),
                            ]),
                      );
                    },
                  ),
                ),

                (pdfModel.allPaymentMethods?.isEmpty ?? true)
                    ? pw.SizedBox(height: 0)
                    : pw.SizedBox(height: 14),

                // buildSignatureBox(pdfModel: pdfModel, isInvoice: isInvoice),
                pw.Row(children: [
                  pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        if (pdfModel.note != null && pdfModel.note!.isNotEmpty)
                          pw.Align(
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              'Notes:',
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(
                                fontSize: 11,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                          ),
                        pw.SizedBox(height: 2),
                        if (pdfModel.note != null && pdfModel.note!.isNotEmpty)
                          pw.Align(
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              pdfModel.note ?? '',
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(
                                fontSize: 10,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ),
                        pw.SizedBox(height: 5),
                        pw.Align(
                          alignment: pw.Alignment.centerLeft,
                          child: pw.Text(
                            'Terms & Condition:',
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(
                              fontSize: 11,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ),
                        pw.SizedBox(height: 2),
                        pw.Align(
                          alignment: pw.Alignment.centerLeft,
                          child: pw.Text(
                            '1. Bills should be pay within 30 days',
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(
                              fontSize: 10,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ),
                        pw.SizedBox(height: 2),
                        pw.Align(
                          alignment: pw.Alignment.centerLeft,
                          child: pw.Text(
                            '2. no exchange policy',
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(
                              fontSize: 10,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ),
                      ]),
                  pw.Spacer(),
                  if (signature != null)
                    pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          (pdfModel.signatureImage!.startsWith('https') ||
                                  pdfModel.signatureImage!.startsWith('http'))
                              ? pw.SizedBox(
                                  height: 70,
                                  width: 100,
                                  child: pw.Image(
                                    pw.MemoryImage(
                                      Uint8List.fromList(
                                          img.encodeJpg(signature)),
                                    ),
                                    fit: pw.BoxFit.contain,
                                  ),
                                )
                              : pw.SizedBox(
                                  height: 70,
                                  width: 100,
                                  child: pw.Image(
                                    pw.MemoryImage(signature),
                                    fit: pw.BoxFit.contain,
                                  ),
                                ),
                          pw.Text(
                            'AUTHORISED SIGNATORY FOR',
                            textAlign: pw.TextAlign.end,
                            style: pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold),
                            overflow: pw.TextOverflow.span,
                          ),
                          pw.Text(
                            pdfModel.billfrom.name ?? '',
                            textAlign: pw.TextAlign.end,
                            style: pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.grey,
                                fontWeight: pw.FontWeight.normal),
                            overflow: pw.TextOverflow.span,
                          ),
                        ])
                ]),
                pw.SizedBox(height: 10),
              ],
            ),
          ];
        },
      ),
    );

    // await Printing.layoutPdf(
    //   onLayout: (PdfPageFormat format) async => pdf.save(),
    // );

    return savePdf2(
        isPreview: isPreview,
        pdfName:
            // "${pdfModel.number.toLowerCase()}_${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
            "${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
        pdf: pdf);
  }

  static Future<pw.Font> getRegularFont() async {
    return pw.Font.ttf(
      await rootBundle.load(
        'fonts/poppins/Poppins-Regular.ttf',
      ),
    );
  }

  static Future<pw.Font> getBoldFont() async {
    return pw.Font.ttf(
      await rootBundle.load(
        'fonts/poppins/Poppins-Bold.ttf',
      ),
    );
  }

  static pw.TextStyle commonTextStyle(
      {double? fontSize,
      pw.FontWeight? fontWeight,
      PdfColor? color,
      pw.Font? font}) {
    return pw.TextStyle(
        color: color ?? PdfColors.black,
        fontSize: fontSize,
        font: font ?? fonts,
        fontWeight: fontWeight);
  }

  static pw.Widget subTotalDataGreen(PdfModel pdfModel, currencySymbol) {
    num productAndServiceTotal = 0.0;
    num productAndServiceDiscountTotal = 0.0;
    num productAndServiceQtyTotal = 0;
    num productAndServiceTaxTotal = 0.0;

    for (int i = 0; i < pdfModel.items.length; i++) {
      productAndServiceTotal += pdfModel.items[i].basePrice ?? 0;
      productAndServiceDiscountTotal +=
          pdfModel.items[i].discount?.discountAmount ?? 0;
      productAndServiceQtyTotal += pdfModel.items[i].selectedQuantity ?? 0;

      if (pdfModel.items[i].taxes != null) {
        for (int j = 0; j < pdfModel.items[i].taxes!.length; j++) {
          productAndServiceTaxTotal += pdfModel.items[i].taxes![j].value ?? 0;
        }
      }
    }

    if (pdfModel.services != null) {
      for (int i = 0; i < pdfModel.services!.length; i++) {
        productAndServiceTotal += pdfModel.services![i].basePrice ?? 0;
        productAndServiceDiscountTotal +=
            pdfModel.services![i].discount?.discountAmount ?? 0;
        productAndServiceQtyTotal +=
            pdfModel.services![i].selectedQuantity ?? 0;
        if (pdfModel.services![i].taxes != null) {
          for (int j = 0; j < pdfModel.services![i].taxes!.length; j++) {
            productAndServiceTaxTotal +=
                pdfModel.services![i].taxes![j].value ?? 0;
          }
        }
      }
    }

    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
      child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            height: Get.height * 0.012 * PdfPageFormat.mm,
            padding: const pw.EdgeInsets.only(left: 15),
            width: 190,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Sub-total Amount',
                  style: commonTextStyle(
                    fontSize: 10,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                )
              ],
            ),
          ),
        ),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${productAndServiceTotal.toStringAsFixed(2)}',
                      15),
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2,
                ),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${productAndServiceDiscountTotal.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pdfModel.isQtyColumn == true
            ? pw.Container(
                height: Get.height * 0.012 * PdfPageFormat.mm,
                width: 50,
                decoration: pw.BoxDecoration(
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                  color: const PdfColor.fromInt(0xffE3EDE8),
                ),
                child: pw.Center(
                  child: pw.Text(
                    '$productAndServiceQtyTotal',
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                  ),
                ))
            : pw.Container(),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '${productAndServiceTaxTotal.toStringAsFixed(2)}%', 15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${pdfModel.subTotalAmount.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
      ]),
    );
  }

  static pw.Widget purchaseSubTotalDataGreen(
      PdfModel pdfModel, currencySymbol) {
    num productTotal = 0.0;
    num productAndServiceDiscountTotal = 0.0;
    num productAndServiceQtyTotal = 0;
    num productAndServiceTaxTotal = 0.0;

    for (int i = 0; i < pdfModel.items.length; i++) {
      num price = 0.0;

      if (pdfModel.items[i].purchaseBasePrice != null) {
        price = pdfModel.items[i].purchaseBasePrice ?? 0;
      } else {
        price = pdfModel.items[i].basePrice ?? 0;
      }

      productTotal += price;

      if (pdfModel.items[i].purchaseBasePrice == pdfModel.items[i].basePrice) {
        if (pdfModel.items[i].discount?.type == 'percentage') {
          productAndServiceDiscountTotal = productAndServiceDiscountTotal +
              (price * (pdfModel.items[i].discount!.value! / 100));
        } else {
          productAndServiceDiscountTotal = productAndServiceDiscountTotal +
              (pdfModel.items[i].discount?.discountAmount ?? 0);
        }
      }

      productAndServiceQtyTotal += pdfModel.items[i].selectedQuantity ?? 0;

      if (pdfModel.items[i].purchaseTax != null &&
          pdfModel.items[i].purchaseTax!.isNotEmpty) {
        for (int k = 0; k < pdfModel.items[i].purchaseTax!.length; k++) {
          productAndServiceTaxTotal = productAndServiceTaxTotal +
              (pdfModel.items[i].purchaseTax![k].value ?? 0.0);
        }
      } else {
        if (pdfModel.items[i].taxes != null) {
          for (int k = 0; k < pdfModel.items[i].taxes!.length; k++) {
            productAndServiceTaxTotal = productAndServiceTaxTotal +
                (pdfModel.items[i].taxes![k].value ?? 0.0);
          }
        }
      }
    }

    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
      child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            height: Get.height * 0.012 * PdfPageFormat.mm,
            padding: const pw.EdgeInsets.only(left: 15),
            width: 190,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Sub-total Amount',
                  style: commonTextStyle(
                    fontSize: 10,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                )
              ],
            ),
          ),
        ),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${productTotal.toStringAsFixed(2)}',
                      15), //janki
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2,
                ),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${productAndServiceDiscountTotal.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pdfModel.isQtyColumn == true
            ? pw.Container(
                height: Get.height * 0.012 * PdfPageFormat.mm,
                width: 50,
                decoration: pw.BoxDecoration(
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                  color: const PdfColor.fromInt(0xffE3EDE8),
                ),
                child: pw.Center(
                  child: pw.Text(
                    '$productAndServiceQtyTotal',
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                  ),
                ))
            : pw.Container(),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '${productAndServiceTaxTotal.toStringAsFixed(2)} %',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              color: const PdfColor.fromInt(0xffE3EDE8),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${pdfModel.subTotalAmount.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
      ]),
    );
  }

  static pw.Widget headerGreen(
      Uint8List byteList, PdfModel pdfModel, businessLogo) {
    return pw.Container(
      width: double.infinity,
      padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
      // width: 700,
      // height: Get.height * 0.145 * PdfPageFormat.mm,
      color: const PdfColor.fromInt(0xff005F33),
      child: pw.Column(children: [
        pw.SizedBox(
          height: Get.height * 0.02,
        ),
        pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
          pdfModel.billType == 'Invoice'
              ? pw.Text(
                  'INVOICE',
                  style: commonTextStyle(
                      color: PdfColors.white,
                      font: boldFont,
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold),
                )
              : pdfModel.billType == 'Estimate'
                  ? pw.Text(
                      'ESTIMATE',
                      style: commonTextStyle(
                          color: PdfColors.white,
                          font: boldFont,
                          fontSize: 22,
                          fontWeight: pw.FontWeight.bold),
                    )
                  : pdfModel.billType == 'Delivery Note'
                      ? pw.Text(
                          'DELIVERY NOTE',
                          style: commonTextStyle(
                              color: PdfColors.white,
                              font: boldFont,
                              fontSize: 22,
                              fontWeight: pw.FontWeight.bold),
                        )
                      : pdfModel.billType == 'Purchase Order'
                          ? pw.Text('PURCHASE ORDER',
                              style: commonTextStyle(
                                  color: PdfColors.white,
                                  font: boldFont,
                                  fontSize: 22,
                                  fontWeight: pw.FontWeight.bold))
                          : pw.Text('PURCHASE RETURN',
                              style: commonTextStyle(
                                  color: PdfColors.white,
                                  font: boldFont,
                                  fontSize: 22,
                                  fontWeight: pw.FontWeight.bold)),
        ]),
        pw.SizedBox(
          height: Get.height * 0.02,
        ),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.start,
          children: [
            pw.Container(
              margin: const pw.EdgeInsets.only(
                left: 20,
                bottom: 15,
                right: 15,
              ),
              height: Get.height * 0.12,
              width: Get.width * 0.25,
              color: PdfColors.white,
              child: pw.Center(
                child: pdfModel.billfrom.logo != null
                    ? pw.Image(
                        pw.MemoryImage(
                          Uint8List.fromList(img.encodeJpg(businessLogo)),
                        ),
                        fit: pw.BoxFit.fill,
                      )
                    : pw.Image(
                        pw.MemoryImage(
                          byteList,
                        ),
                        fit: pw.BoxFit.cover,
                      ),
              ),
            ),
            pw.SizedBox(
              width: 200,
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.start,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  if (pdfModel.billfrom.name?.isNotEmpty ?? false)
                    pw.SizedBox(
                      width: 200,
                      child: pw.Text(
                        truncateTextNew(pdfModel.billfrom.name ?? '', 20),
                        maxLines: 2,
                        style: commonTextStyle(
                          color: PdfColors.white,
                          fontSize: 18,
                          fontWeight: pw.FontWeight.bold,
                          font: boldFont,
                        ),
                      ),
                    ),
                  if (pdfModel.billfrom.address?.street?.isNotEmpty ?? false)
                    pw.Text(
                      pdfModel.billfrom.address?.street ?? '',
                      overflow: pw.TextOverflow.span,
                      style: commonTextStyle(
                        color: PdfColors.white,
                        fontSize: 12,
                      ),
                    ),
                  if ((pdfModel.billfrom.address?.city?.isNotEmpty ?? false) ||
                      (pdfModel.billfrom.address?.state?.isNotEmpty ?? false))
                    pw.Text(
                      '${pdfModel.billfrom.address?.city ?? ''}, ${pdfModel.billfrom.address?.state ?? ''}',
                      style: commonTextStyle(
                        color: PdfColors.white,
                        fontSize: 12,
                      ),
                    ),
                  if (pdfModel.billfrom.mobileNumber != null &&
                      pdfModel.billfrom.mobileNumber != null)
                    pw.Text(
                      pdfModel.billfrom.mobileNumber?.toString() ?? '',
                      style: commonTextStyle(
                        color: PdfColors.white,
                        fontSize: 12,
                      ),
                    ),
                  if (pdfModel.billfrom.email != null &&
                      pdfModel.billfrom.email != null)
                    pw.Text(
                      pdfModel.billfrom.email?.toString() ?? '',
                      style: commonTextStyle(
                        color: PdfColors.white,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
            pw.SizedBox(
              width: Get.width * 0.05,
            ),
            pdfModel.billType == 'Purchase Order' ||
                    pdfModel.billType == 'Purchase Return'
                ? pw.SizedBox(
                    width: 200,
                    child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          if (pdfModel.supplier?.name?.isNotEmpty ?? false)
                            pw.Text(
                              truncateText(pdfModel.supplier?.name ?? ''),
                              textAlign: pw.TextAlign.right,
                              style: commonTextStyle(
                                color: PdfColors.white,
                                fontSize: 18,
                                fontWeight: pw.FontWeight.bold,
                                font: boldFont,
                              ),
                            ),
                          if (pdfModel.supplier?.address != null &&
                              pdfModel.supplier?.address?.street != null)
                            pw.Text(
                              truncateText(
                                pdfModel.supplier?.address?.street ?? '',
                              ),
                              textAlign: TextAlign.right,
                              style: commonTextStyle(
                                color: PdfColors.white,
                                fontSize: 12,
                              ),
                            ),
                          if (pdfModel.supplier?.address != null &&
                                  pdfModel.supplier?.address?.city != null ||
                              pdfModel.supplier?.address?.state != null)
                            pw.Text(
                              '${pdfModel.supplier?.address?.city ?? ''}, ${pdfModel.supplier?.address?.state ?? ''}',
                              textAlign: TextAlign.right,
                              style: commonTextStyle(
                                color: PdfColors.white,
                                fontSize: 12,
                              ),
                            ),
                          if (pdfModel.supplier?.address != null &&
                              pdfModel.supplier?.address?.country != null)
                            pw.Text(
                              pdfModel.supplier?.address?.country ?? '',
                              textAlign: TextAlign.right,
                              style: commonTextStyle(
                                color: PdfColors.white,
                                fontSize: 12,
                              ),
                            ),
                          if (pdfModel.supplier?.mobileNumber != null &&
                              (pdfModel.supplier?.mobileNumber?.isNotEmpty ??
                                  false))
                            pw.Text(
                              pdfModel.supplier?.mobileNumber ?? '',
                              textAlign: TextAlign.right,
                              style: commonTextStyle(
                                color: PdfColors.white,
                                fontSize: 12,
                              ),
                            ),
                          if (pdfModel.supplier?.email != null &&
                              (pdfModel.supplier?.email?.isNotEmpty ?? false))
                            pw.Text(
                              truncateText(
                                pdfModel.supplier?.email ?? '',
                              ),
                              textAlign: TextAlign.right,
                              style: commonTextStyle(
                                color: PdfColors.white,
                                fontSize: 12,
                              ),
                            ),
                        ]),
                  )
                : pw.SizedBox(
                    width: 200,
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        if (pdfModel.billTo?.name?.isNotEmpty ?? false)
                          pw.Text(
                            truncateText(
                              pdfModel.billTo?.name ?? '',
                            ),
                            textAlign: pw.TextAlign.right,
                            style: commonTextStyle(
                              color: PdfColors.white,
                              fontSize: 18,
                              fontWeight: pw.FontWeight.bold,
                              font: boldFont,
                            ),
                          ),
                        if (pdfModel.billTo?.address != null &&
                            pdfModel.billTo?.address?.street != null)
                          pw.Text(
                            truncateText(
                              pdfModel.billTo?.address?.street ?? '',
                            ),
                            textAlign: TextAlign.end,
                            style: commonTextStyle(
                              color: PdfColors.white,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.billTo?.address != null &&
                                pdfModel.billTo?.address?.city != null ||
                            pdfModel.billTo?.address?.state != null)
                          pw.Text(
                            truncateText(
                              '${pdfModel.billTo?.address?.city ?? ''}, ${pdfModel.billTo?.address?.state ?? ''}',
                            ),
                            textAlign: pw.TextAlign.end,
                            style: commonTextStyle(
                              color: PdfColors.white,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.billTo?.address != null &&
                            pdfModel.billTo?.address?.country != null)
                          pw.Text(
                            pdfModel.billTo?.address?.country ?? '',
                            textAlign: pw.TextAlign.right,
                            style: commonTextStyle(
                              color: PdfColors.white,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.billTo?.mobileNumber != null &&
                            (pdfModel.billTo?.mobileNumber?.isNotEmpty ??
                                false))
                          pw.Text(
                            pdfModel.billTo?.mobileNumber ?? '',
                            textAlign: pw.TextAlign.start,
                            style: commonTextStyle(
                              color: PdfColors.white,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.billTo?.email != null &&
                            (pdfModel.billTo?.email?.isNotEmpty ?? false))
                          pw.Text(
                            truncateText(
                              pdfModel.billTo?.email ?? '',
                            ),
                            textAlign: pw.TextAlign.start,
                            style: commonTextStyle(
                              color: PdfColors.white,
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                  ),
          ],
        ),
        pw.SizedBox(
          height: Get.height * 0.01,
        ),
        pw.Container(
          height: Get.height * 0.05,
          width: Get.width * 0.45 * PdfPageFormat.mm,
          decoration: pw.BoxDecoration(
              color: const PdfColor.fromInt(0xff21744D),
              borderRadius: pw.BorderRadius.circular(4)),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.SizedBox(
                width: Get.width * 0.01,
              ),
              pw.Text(
                  'Name : ${(pdfModel.number.length > 20 ? '${pdfModel.number.substring(0, 20)}...' : pdfModel.number)}',
                  style: commonTextStyle(
                    color: PdfColors.white,
                    fontSize: 10,
                  )),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 8),
                child: pw.VerticalDivider(
                  color: const PdfColor.fromInt(0xff90B9A6),
                ),
              ),
              pw.Text(
                ' Date : ${Formater.formatDateToString(pdfModel.date)}',
                style: commonTextStyle(
                  color: PdfColors.white,
                  fontSize: 10,
                ),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 8),
                child: pw.VerticalDivider(
                  color: const PdfColor.fromInt(0xff90B9A6),
                ),
              ),
              pw.Text(
                'Due Date : ${Formater.formatDateToString(pdfModel.dueDate)}',
                style: commonTextStyle(
                  color: PdfColors.white,
                  fontSize: 10,
                ),
              ),
              pw.SizedBox(
                width: Get.width * 0.01,
              ),
            ],
          ),
        ),
        // pw.Spacer(),
        pw.SizedBox(height: 10),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.center,
          children: [
            pw.Container(
              height: Get.height * 0.014 * PdfPageFormat.mm,
              width: 50,
              decoration: pw.BoxDecoration(
                border:
                    pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                borderRadius:
                    const pw.BorderRadius.only(topLeft: pw.Radius.circular(15)),
                color: const PdfColor.fromInt(0xffE3EDE8),
              ),
              child: pw.Center(
                child: pw.Text(
                  'Sr.No',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: const PdfColor.fromInt(0xff005F33),
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              ),
            ),
            pw.Expanded(
              child: pw.Container(
                  height: Get.height * 0.014 * PdfPageFormat.mm,
                  width: 140,
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                    color: const PdfColor.fromInt(0xffE3EDE8),
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      'Product Name',
                      style: commonTextStyle(
                        fontSize: 11,
                        color: const PdfColor.fromInt(0xff005F33),
                        fontWeight: pw.FontWeight.bold,
                        font: boldFont,
                      ),
                    ),
                  )),
            ),
            pw.Container(
                height: Get.height * 0.014 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                  color: const PdfColor.fromInt(0xffE3EDE8),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'Rate/Unit',
                    style: commonTextStyle(
                      fontSize: 11,
                      color: const PdfColor.fromInt(0xff005F33),
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                )),
            pw.Container(
                height: Get.height * 0.014 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                  color: const PdfColor.fromInt(0xffE3EDE8),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'Discount',
                    style: commonTextStyle(
                      fontSize: 11,
                      color: const PdfColor.fromInt(0xff005F33),
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                )),
            pdfModel.isQtyColumn == true
                ? pw.Container(
                    height: Get.height * 0.014 * PdfPageFormat.mm,
                    width: 50,
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(
                          color: const PdfColor.fromInt(0XFFE3EAE7)),
                      color: const PdfColor.fromInt(0xffE3EDE8),
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        'Qty.',
                        style: commonTextStyle(
                          fontSize: 11,
                          color: const PdfColor.fromInt(0xff005F33),
                          fontWeight: pw.FontWeight.bold,
                          font: boldFont,
                        ),
                      ),
                    ))
                : pw.Container(),
            pw.Container(
                height: Get.height * 0.014 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                  color: const PdfColor.fromInt(0xffE3EDE8),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'Tax',
                    style: commonTextStyle(
                      fontSize: 11,
                      color: const PdfColor.fromInt(0xff005F33),
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                )),
            pw.Container(
                height: Get.height * 0.014 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  borderRadius: const pw.BorderRadius.only(
                      topRight: pw.Radius.circular(15)),
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                  color: const PdfColor.fromInt(0xffE3EDE8),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'Amount',
                    style: commonTextStyle(
                      fontSize: 11,
                      color: const PdfColor.fromInt(0xff005F33),
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                )),
          ],
        ),
      ]),
    );
  }

  static pw.Widget productsList() {
    return pw.SizedBox(
        child: pw.ListView.builder(
            itemBuilder: (ctx, i) {
              return pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    pw.Container(
                        height: Get.height * 0.025 * PdfPageFormat.mm,
                        width: 50,
                        decoration: pw.BoxDecoration(
                          color: PdfColors.white,
                          border: pw.Border.all(
                              color: const PdfColor.fromInt(0XFFE3EAE7)),
                        ),
                        child: pw.Center(
                          child: pw.Text(
                            i.toString(),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                          ),
                        )),
                    pw.Container(
                      padding: const pw.EdgeInsets.only(left: 15),
                      height: Get.height * 0.025 * PdfPageFormat.mm,
                      width: 140,
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        border: pw.Border.all(
                            color: const PdfColor.fromInt(0XFFE3EAE7)),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                        children: [
                          pw.SizedBox(
                            width: 100,
                            child: pw.Text(truncateTextNew('khata book', 25),
                                style: commonTextStyle(
                                  fontSize: 10,
                                  color: const PdfColor.fromInt(0xff333333),
                                ),
                                maxLines: 2),
                          ),
                          pw.Text(
                            'lol 2',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff828C96),
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.Container(
                        padding: const pw.EdgeInsets.only(left: 12, right: 12),
                        height: Get.height * 0.025 * PdfPageFormat.mm,
                        width: 75,
                        decoration: pw.BoxDecoration(
                          color: PdfColors.white,
                          border: pw.Border.all(
                              color: const PdfColor.fromInt(0XFFE3EAE7)),
                        ),
                        child: pw.Center(
                          child: pw.SizedBox(
                            width: 65,
                            child: pw.Text(truncateTextNew('tere nal', 15),
                                style: commonTextStyle(
                                  fontSize: 10,
                                  color: const PdfColor.fromInt(0xff333333),
                                ),
                                textAlign: pw.TextAlign.center,
                                maxLines: 2),
                          ),
                        )),
                    pw.Container(
                      padding: const pw.EdgeInsets.only(left: 12, right: 12),
                      height: Get.height * 0.025 * PdfPageFormat.mm,
                      width: 75,
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        border: pw.Border.all(
                            color: const PdfColor.fromInt(0XFFE3EAE7)),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.center,
                        mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                        children: [
                          pw.SizedBox(
                            width: 65,
                            child: pw.Text(truncateTextNew('rusva', 15),
                                style: commonTextStyle(
                                  fontSize: 10,
                                  color: const PdfColor.fromInt(0xff333333),
                                ),
                                textAlign: pw.TextAlign.center,
                                maxLines: 2),
                          ),
                          pw.Text(
                            'saal',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff828C96),
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.Container(
                        height: Get.height * 0.025 * PdfPageFormat.mm,
                        width: 50,
                        decoration: pw.BoxDecoration(
                          color: PdfColors.white,
                          border: pw.Border.all(
                              color: const PdfColor.fromInt(0XFFE3EAE7)),
                        ),
                        child: pw.Center(
                          child: pw.Text(
                            'mahi'.toString(),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                          ),
                        )),
                    pw.Container(
                      padding: const pw.EdgeInsets.only(left: 12, right: 12),
                      height: Get.height * 0.025 * PdfPageFormat.mm,
                      width: 75,
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        border: pw.Border.all(
                            color: const PdfColor.fromInt(0XFFE3EAE7)),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.center,
                        mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                        children: [
                          pw.SizedBox(
                            width: 65,
                            child: pw.Text(truncateTextNew('tax bab', 15),
                                style: commonTextStyle(
                                  fontSize: 10,
                                  color: const PdfColor.fromInt(0xff333333),
                                ),
                                textAlign: pw.TextAlign.center,
                                maxLines: 2),
                          ),
                          pw.Text(
                            'mene',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff828C96),
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.Container(
                        padding: const pw.EdgeInsets.only(left: 12, right: 12),
                        height: Get.height * 0.025 * PdfPageFormat.mm,
                        width: 75,
                        decoration: pw.BoxDecoration(
                          color: PdfColors.white,
                          border: pw.Border.all(
                              color: const PdfColor.fromInt(0XFFE3EAE7)),
                        ),
                        child: pw.Center(
                          child: pw.SizedBox(
                            width: 65,
                            child: pw.Text(truncateTextNew('chal', 15),
                                style: commonTextStyle(
                                  fontSize: 10,
                                  color: const PdfColor.fromInt(0xff333333),
                                ),
                                textAlign: pw.TextAlign.center,
                                maxLines: 2),
                          ),
                        )),
                  ]);
            },
            itemCount: 10));
  }

  static List<List<dynamic>> getDataList(PdfModel pdfModel) {
    num subTotal = 0; // Assuming subTotal is declared somewhere
    return pdfModel.items.asMap().entries.map((entry) {
          int index = entry.key; // Index of the item
          var item = entry.value; // The item itself

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseBasePrice != null) {
              price = item.purchaseBasePrice ?? 0;
            } else {
              price = item.basePrice ?? 0;
            }
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          if (pdfModel.billType != 'Purchase Return' &&
              pdfModel.billType != 'Purchase Order') {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
              totalPrice = totalPrice - discountInAmount;
            } else {
              discountInAmount = item.discount?.discountAmount ?? 0;
              totalPrice = totalPrice - discountInAmount;
            }
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
              ///NEW
              for (int i = 0; i < item.purchaseTax!.length; i++) {
                taxInPercent =
                    taxInPercent + (item.purchaseTax![i].value ?? 0.0);
                taxInAmount = taxInAmount +
                    (totalPrice * (item.purchaseTax![i].value! / 100));
              }

              totalPrice = totalPrice + taxInAmount;
            } else {
              taxInAmount = 0.0;
              totalPrice = totalPrice + taxInAmount;
            }
          } else {
            if (item.taxes != null && item.taxes!.isNotEmpty) {
              ///NEW
              for (int i = 0; i < item.taxes!.length; i++) {
                taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
                taxInAmount =
                    taxInAmount + (totalPrice * (item.taxes![i].value! / 100));
              }

              totalPrice = totalPrice + taxInAmount;
            } else {
              taxInAmount = 0.0;
              totalPrice = totalPrice + taxInAmount;
            }
          }

          subTotal = subTotal + totalPrice;

          return [
            index + 1,
            (pdfModel.billType == 'Delivery Note' && pdfModel.hideItem == true)
                ? ''
                : pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                        pw.Text(item.title ?? '',
                            maxLines: 1, overflow: pw.TextOverflow.span),
                        pw.Text(
                          item.description ?? '',
                          maxLines: 2,
                          overflow: pw.TextOverflow.span,

                          // style: pw.TextStyle(font: emojiFont),
                        ),
                      ]),
            (pdfModel.billType == 'Delivery Note' && pdfModel.hideItem == true)
                ? ''
                : item.selectedQuantity ?? '',
            (pdfModel.billType == 'Delivery Note' &&
                    (pdfModel.hideItemPrice == true ||
                        pdfModel.hideItem == true))
                ? ''
                : (pdfModel.billType == 'Purchase Return' ||
                        pdfModel.billType == 'Purchase Order')
                    ? '$currency ${item.purchaseBasePrice ?? 0}'
                    : '$currency ${item.basePrice ?? 0}',

            (pdfModel.billType == 'Purchase Return' ||
                    pdfModel.billType == 'Purchase Order')
                ? '0.0%'
                : (pdfModel.billType == 'Delivery Note' &&
                        (pdfModel.hideItemPrice == true ||
                            pdfModel.hideItem == true))
                    ? ''
                    : (item.discount?.type == 'percentage')
                        ? '${item.discount!.value!.toStringAsFixed(2)}%'
                        : '$currency ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',

            (pdfModel.billType == 'Delivery Note' &&
                    (pdfModel.hideItemPrice == true ||
                        pdfModel.hideItem == true))
                ? ''
                :

                /*  (item.taxes != null && item.taxes!.isNotEmpty)
                ?*/
                '${taxInPercent.toStringAsFixed(2)}%',
            // : '0.00%',
            (pdfModel.billType == 'Delivery Note' &&
                    (pdfModel.hideItemPrice == true ||
                        pdfModel.hideItem == true))
                ? ''
                : '$currency ${totalPrice.toStringAsFixed(2)}'
          ];
        }).toList() +
        (pdfModel.services ?? []).asMap().entries.map((entry) {
          int index = entry.key + pdfModel.items.length; // Index of the item
          var item = entry.value; // The item itself

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseBasePrice != null) {
              price = item.purchaseBasePrice ?? 0;
            } else {
              price = item.basePrice ?? 0;
            }
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          if (item.discount?.type == 'percentage') {
            discountInAmount = totalPrice * (item.discount!.value! / 100);
            totalPrice = totalPrice - discountInAmount;
          } else {
            discountInAmount = item.discount?.discountAmount ?? 0;
            totalPrice = totalPrice - discountInAmount;
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item.taxes != null && item.taxes!.isNotEmpty) {
            for (int i = 0; i < item.taxes!.length; i++) {
              taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
              taxInAmount =
                  taxInAmount + (totalPrice * (item.taxes![i].value! / 100));
            }
            totalPrice = totalPrice + taxInAmount;

            // taxInAmount = totalPrice * (item.taxes!.last.value! / 100);
            // totalPrice = totalPrice + taxInAmount;
          } else {
            taxInAmount = 0.0;
            totalPrice = totalPrice + taxInAmount;
          }

          subTotal = subTotal + totalPrice;

          return [
            index + 1,
            (pdfModel.billType == 'Delivery Note' && pdfModel.hideItem == true)
                ? ''
                : pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                        pw.Text(item.title ?? '',
                            maxLines: 1, overflow: pw.TextOverflow.span),
                        pw.Text(item.description ?? '',
                            maxLines: 2, overflow: pw.TextOverflow.span),
                      ]),
            (pdfModel.billType == 'Delivery Note' && pdfModel.hideItem == true)
                ? ''
                : item.selectedQuantity ?? '',
            (pdfModel.billType == 'Delivery Note' &&
                    (pdfModel.hideItemPrice == true ||
                        pdfModel.hideItem == true))
                ? ''
                : (pdfModel.billType == 'Purchase Return' ||
                        pdfModel.billType == 'Purchase Order')
                    ? '$currency ${item.purchaseBasePrice ?? 0}'
                    : '$currency ${item.basePrice ?? 0}',
            (pdfModel.billType == 'Delivery Note' &&
                    (pdfModel.hideItemPrice == true ||
                        pdfModel.hideItem == true))
                ? ''
                : (item.discount?.type == 'percentage')
                    ? '${item.discount!.value!.toStringAsFixed(2)}%'
                    : '$currency ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
            (pdfModel.billType == 'Delivery Note' &&
                    (pdfModel.hideItemPrice == true ||
                        pdfModel.hideItem == true))
                ? ''
                : (item.taxes != null && item.taxes!.isNotEmpty)
                    ? '${taxInPercent.toStringAsFixed(2)}%'
                    : '0.00%',
            (pdfModel.billType == 'Delivery Note' &&
                    (pdfModel.hideItemPrice == true ||
                        pdfModel.hideItem == true))
                ? ''
                : '$currency ${totalPrice.toStringAsFixed(2)}'
          ];
        }).toList();
  }

  static pw.Widget myProductList(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          Product item = pdfModel.items[i];

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseBasePrice != null) {
              price = item.purchaseBasePrice ?? 0;
            } else {
              price = item.basePrice ?? 0;
            }
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;
          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

// Apply Tax First
          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
              for (var tax in item.purchaseTax!) {
                taxInPercent += (tax.value ?? 0.0);
                taxInAmount += (totalPrice * (tax.value! / 100));
              }
            }
          } else {
            if (item.taxes != null && item.taxes!.isNotEmpty) {
              for (var tax in item.taxes!) {
                taxInPercent += (tax.value ?? 0.0);
                taxInAmount += (totalPrice * (tax.value! / 100));
              }
            }
          }

// Add tax to totalPrice
          totalPrice += taxInAmount;

// Apply Discount After Tax
          if (pdfModel.billType != 'Purchase Return' &&
              pdfModel.billType != 'Purchase Order') {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
            } else {
              discountInAmount = (item.discount?.discountAmount ?? 0) *
                  (item.selectedQuantity ?? 0);
            }
            totalPrice -= discountInAmount;
          }

          log('Final Selling Price (Including Tax - Discount) :- $totalPrice');

          subTotal = subTotal + totalPrice;
          int dataIndex = i + 1;
          return pw.Padding(
            padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
            child: pw
                .Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
              pw.Container(
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 50,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      dataIndex.toString(),
                      style: commonTextStyle(
                        fontSize: 10,
                        color: const PdfColor.fromInt(0xff333333),
                      ),
                    ),
                  )),
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.only(left: 15),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 140,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.center,
                    children: [
                      pw.Text(truncateTextNew(item.title ?? '', 24),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          maxLines: 1,
                          overflow: pw.TextOverflow.span),
                      item.description != null && item.description != ''
                          ? pw.SizedBox(height: 4)
                          : pw.Container(),
                      item.description != null && item.description != ''
                          ? pw.Text(truncateTextNew(item.description ?? '', 25),
                              style: commonTextStyle(
                                fontSize: 10,
                                color: const PdfColor.fromInt(0xff828C96),
                              ),
                              maxLines: 1,
                              overflow: pw.TextOverflow.span)
                          : pw.SizedBox(),
                    ],
                  ),
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              "$currencySymbol ${item.basePrice?.toString() ?? '0.0'}",
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              (item.discount?.type == 'percentage')
                                  ? '${item.discount!.value!.toStringAsFixed(2)}%'
                                  : '$currencySymbol ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pdfModel.isQtyColumn == true
                  ? pw.Container(
                      height: Get.height * 0.02 * PdfPageFormat.mm,
                      width: 50,
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        border: pw.Border.all(
                            color: const PdfColor.fromInt(0XFFE3EAE7)),
                      ),
                      child: pw.Center(
                        child: pw.Text(
                          item.selectedQuantity?.toString() ?? '0',
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                        ),
                      ))
                  : pw.SizedBox(),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '${taxInPercent.toStringAsFixed(2)}%', 15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
            ]),
          );
        },
        itemCount: pdfModel.items.length);
  }

  static pw.Widget myServiceList(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          ServiceData? item = pdfModel.services?[i]; // The item itself

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item?.purchaseBasePrice != null) {
              price = item?.purchaseBasePrice ?? 0;
            } else {
              price = item?.basePrice ?? 0;
            }
          } else {
            price = item?.basePrice ?? 0;
          }

          num totalPrice = (item?.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          if (item?.discount?.type == 'percentage') {
            discountInAmount =
                totalPrice * ((item?.discount?.value ?? 0) / 100);
            totalPrice = totalPrice - discountInAmount;
          } else {
            discountInAmount = item?.discount?.discountAmount ?? 0;
            totalPrice =
                totalPrice - (discountInAmount * (item?.selectedQuantity ?? 0));
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item?.taxes != null && (item?.taxes?.isNotEmpty ?? false)) {
            for (int i = 0; i < item!.taxes!.length; i++) {
              taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
              taxInAmount =
                  taxInAmount + (totalPrice * (item.taxes![i].value! / 100));
            }
            totalPrice = totalPrice + taxInAmount;

            // taxInAmount = totalPrice * (item.taxes!.last.value! / 100);
            // totalPrice = totalPrice + taxInAmount;
          } else {
            taxInAmount = 0.0;
            totalPrice = totalPrice + taxInAmount;
          }

          subTotal = subTotal + totalPrice;

          return pw.Padding(
            padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
            child: pw
                .Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
              pw.Container(
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 50,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      (pdfModel.items.length + i + 1).toString(),
                      style: commonTextStyle(
                        fontSize: 10,
                        color: const PdfColor.fromInt(0xff333333),
                      ),
                    ),
                  )),
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.only(left: 15),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 140,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.center,
                    children: [
                      pw.Text(truncateTextNew(item?.title ?? '', 25),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          maxLines: 1,
                          overflow: pw.TextOverflow.span),
                      item?.description != null && item?.description != ''
                          ? pw.SizedBox(height: 4)
                          : pw.Container(),
                      item?.description != null && item?.description != ''
                          ? pw.Text(item?.description ?? '',
                              style: commonTextStyle(
                                fontSize: 10,
                                color: const PdfColor.fromInt(0xff828C96),
                              ),
                              maxLines: 1,
                              overflow: pw.TextOverflow.span)
                          : pw.Container(),
                    ],
                  ),
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              "$currencySymbol ${item?.basePrice?.toString() ?? '0.0'}",
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              (item?.discount?.type == 'percentage')
                                  ? '${item?.discount!.value!.toStringAsFixed(2)}%'
                                  : '$currencySymbol ${item?.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pdfModel.isQtyColumn == true
                  ? pw.Container(
                      height: Get.height * 0.02 * PdfPageFormat.mm,
                      width: 50,
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        border: pw.Border.all(
                            color: const PdfColor.fromInt(0XFFE3EAE7)),
                      ),
                      child: pw.Center(
                        child: pw.Text(
                          item?.selectedQuantity?.toString() ?? '0',
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                        ),
                      ))
                  : pw.Container(),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '${taxInPercent.toStringAsFixed(2)}%', 15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
            ]),
          );
        },
        itemCount: pdfModel.services?.length ?? 0);
  }

  static pw.Widget myPurchaseProductList(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          Product item = pdfModel.items[i];

          num price = 0.0;

          if (item.purchaseBasePrice != null) {
            price = item.purchaseBasePrice ?? 0;
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          // if (item.purchaseBasePrice  == item.basePrice && (item.purchaseTax == item.taxes)) {
          if (item.sellingPrice == item.purchasePrice) {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
              totalPrice = totalPrice - discountInAmount;
            } else {
              discountInAmount = item.discount?.discountAmount ?? 0;
              totalPrice = totalPrice - discountInAmount;
            }
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
            for (int i = 0; i < item.purchaseTax!.length; i++) {
              taxInPercent = taxInPercent + (item.purchaseTax![i].value ?? 0.0);
              taxInAmount = taxInAmount +
                  (totalPrice * (item.purchaseTax![i].value! / 100));
            }

            totalPrice = totalPrice + taxInAmount;
          } else {
            if (item.sellingPrice == item.purchasePrice) {
              if (item.taxes != null) {
                for (int i = 0; i < item.taxes!.length; i++) {
                  taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
                  taxInAmount = taxInAmount +
                      (totalPrice * (item.taxes![i].value! / 100));
                }
                totalPrice = totalPrice + taxInAmount;
              }
            }
          }

          subTotal = subTotal + totalPrice;
          int dataIndex = i + 1;
          return pw.Padding(
            padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
            child: pw
                .Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
              pw.Container(
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 50,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      dataIndex.toString(),
                      style: commonTextStyle(
                        fontSize: 10,
                        color: const PdfColor.fromInt(0xff333333),
                      ),
                    ),
                  )),
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.only(left: 15),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 140,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.Text(truncateTextNew(item.title ?? '', 24),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          maxLines: 1,
                          overflow: pw.TextOverflow.span),
                      pw.Text(truncateTextNew(item.description ?? '', 25),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff828C96),
                          ),
                          maxLines: 1,
                          overflow: pw.TextOverflow.span),
                    ],
                  ),
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child:
                          pw.Text(truncateTextNew('$currencySymbol $price', 15),
                              style: commonTextStyle(
                                fontSize: 10,
                                color: const PdfColor.fromInt(0xff333333),
                              ),
                              textAlign: pw.TextAlign.center,
                              maxLines: 2),
                    ),
                  )),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          (item.sellingPrice == item.purchasePrice
                              // (item.purchaseBasePrice == item.basePrice )

                              /*&& (item.purchaseTax == null || item.purchaseTax!.isEmpty)*/)
                              ? truncateTextNew(
                                  (item.discount?.type == 'percentage')
                                      ? '${item.discount!.value!.toStringAsFixed(2)}%'
                                      : '$currencySymbol ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                                  15)
                              : '-',
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pdfModel.isQtyColumn == true
                  ? pw.Container(
                      height: Get.height * 0.02 * PdfPageFormat.mm,
                      width: 50,
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        border: pw.Border.all(
                            color: const PdfColor.fromInt(0XFFE3EAE7)),
                      ),
                      child: pw.Center(
                        child: pw.Text(
                          item.selectedQuantity?.toString() ?? '0',
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                        ),
                      ))
                  : pw.Container(),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  border:
                      pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '${taxInPercent.toStringAsFixed(2)}%', 15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    border: pw.Border.all(
                        color: const PdfColor.fromInt(0XFFE3EAE7)),
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
            ]),
          );
        },
        itemCount: pdfModel.items.length);
  }

  static pw.Widget totalAmount(
      Uint8List byteList, PdfModel pdfModel, currencySymbol) {
    num finalDiscount = 0.0;
    num totalAmount = 0.0;
    if (pdfModel.fromLiveSetting == true) {
      finalDiscount = pdfModel.discountAmount;
      totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                  pdfModel.discountAmount) +
              getTax(pdfModel: pdfModel)) +
          pdfModel.totalChargeAmount;
    } else {
      finalDiscount = getDiscount(pdfModel: pdfModel);
      totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                  getDiscount(pdfModel: pdfModel)) +
              getTax(pdfModel: pdfModel)) +
          pdfModel.totalChargeAmount;
    }

    double dueAmount = totalAmount - pdfModel.paidAmount;
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
      child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            width: 540,
            decoration: const pw.BoxDecoration(
                color: PdfColors.white,
                border: pw.Border(
                    left: pw.BorderSide(color: PdfColor.fromInt(0XFFE3EAE7)),
                    right: pw.BorderSide(color: PdfColor.fromInt(0XFFE3EAE7)))),
            child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(left: 15, top: 15),
                    child: pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pdfModel.note != null && pdfModel.note != ''
                              ? pw.Text(
                                  'Note:',
                                  style: commonTextStyle(
                                    fontSize: 10,
                                    color: const PdfColor.fromInt(0xff005F33),
                                    fontWeight: pw.FontWeight.bold,
                                    font: boldFont,
                                  ),
                                )
                              : pw.SizedBox(),
                          pw.SizedBox(
                            width: 150,
                            child: pw.Text(
                                truncateTextNew(pdfModel.note ?? '', 150),
                                style: commonTextStyle(
                                  fontSize: 8,
                                  color: const PdfColor.fromInt(0xff828C96),
                                ),
                                textAlign: pw.TextAlign.start,
                                maxLines: 5),
                          ),
                        ]),
                  ),
                  pw.Stack(children: [
                    // pw.Container(
                    //     width: 180,
                    //     height: 130,
                    //     padding: const pw.EdgeInsets.only(top: 35),
                    //     child: pw.Center(
                    //       child: pw.Image(
                    //         pw.MemoryImage(byteList),
                    //       ),
                    //     )),
                    pw.Container(
                        padding: const pw.EdgeInsets.only(right: 15, top: 15),
                        width: 300,
                        child: pw.Column(children: [
                          pw.Row(children: [
                            pw.Text('Estimated Discount',
                                style: commonTextStyle(
                                  fontSize: 12,
                                )),
                            // pdfModel.discountSubType == 'percentage'
                            //     ? pw.Text(
                            //         '(${pdfModel.discountAmount.toString()}%)',
                            //         style: commonTextStyle(
                            //           fontSize: 12,
                            //         ))
                            //     : pw.SizedBox(),
                            pw.Spacer(),
                            pw.SizedBox(
                              width: 150,
                              child: pw.Text(
                                  truncateTextNew(
                                      '- $currencySymbol ${finalDiscount.toStringAsFixed(2)}',
                                      15),
                                  style: commonTextStyle(
                                    fontSize: 12,
                                  ),
                                  textAlign: pw.TextAlign.end,
                                  maxLines: 2),
                            ),
                          ]),

                          pw.ListView.builder(
                              itemBuilder: (context, index) {
                                num perticularTax = 0;

                                perticularTax = (pdfModel.subTotalAmount -
                                        finalDiscount) *
                                    (pdfModel.alloverTaxList?[index].value ??
                                        0.0) /
                                    100;

                                return pw.Row(children: [
                                  pw.Text(
                                      '${pdfModel.alloverTaxList?[index].label ?? ''} (${pdfModel.alloverTaxList?[index].value ?? '0'}%)',
                                      style: commonTextStyle(
                                        fontSize: 12,
                                      )),
                                  pw.Spacer(),
                                  pw.SizedBox(
                                    width: 150,
                                    child: pw.Text(
                                        pdfModel.alloverTaxList?[index]
                                                    .taxDeduction ==
                                                0
                                            ? truncateTextNew(
                                                '+ $currencySymbol ${perticularTax.toStringAsFixed(2)}',
                                                15)
                                            : truncateTextNew(
                                                '- $currencySymbol ${perticularTax.toStringAsFixed(2)}',
                                                15),
                                        style: commonTextStyle(
                                          fontSize: 12,
                                        ),
                                        textAlign: pw.TextAlign.end,
                                        maxLines: 2),
                                  ),
                                ]);
                              },
                              itemCount: pdfModel.alloverTaxList?.length ?? 0),

                          // pw.Row(children: [
                          //   pw.Text('Tax',
                          //       style: commonTextStyle(
                          //         fontSize: 12,
                          //       )),
                          //   pw.Spacer(),
                          //   pw.SizedBox(
                          //     width: 75,
                          //     child: pw.Text(
                          //         truncateTextNew(
                          //             '$currencySymbol ${getTax(
                          //                 pdfModel: pdfModel)
                          //                 .toStringAsFixed(2)}',
                          //             15),
                          //         style: commonTextStyle(
                          //           fontSize: 12,
                          //         ),
                          //         textAlign: pw.TextAlign.end,
                          //         maxLines: 2),
                          //   ),
                          // ]),
                          pw.Row(children: [
                            pw.Text('Shipping Charge',
                                style: commonTextStyle(
                                  fontSize: 12,
                                )),
                            pw.Spacer(),
                            pw.SizedBox(
                              width: 150,
                              child: pw.Text(
                                  truncateTextNew(
                                      '+ $currencySymbol ${pdfModel.totalChargeAmount.toStringAsFixed(2)}',
                                      15),
                                  style: commonTextStyle(
                                    fontSize: 12,
                                  ),
                                  textAlign: pw.TextAlign.end,
                                  maxLines: 2),
                            ),
                          ]),
                          pdfModel.billType == 'Invoice'
                              ? pw.Row(children: [
                                  pw.Text('Received Amount',
                                      style: commonTextStyle(
                                        fontSize: 12,
                                      )),
                                  pw.Spacer(),
                                  pw.SizedBox(
                                    width: 150,
                                    child: pw.Text(
                                        truncateTextNew(
                                            '- $currencySymbol ${pdfModel.paidAmount.toStringAsFixed(2)}',
                                            15),
                                        style: commonTextStyle(
                                          fontSize: 12,
                                        ),
                                        textAlign: pw.TextAlign.end,
                                        maxLines: 2),
                                  ),
                                ])
                              : pw.SizedBox(),
                          pw.Row(children: [
                            pw.Text('Due Amount',
                                style: commonTextStyle(
                                  fontSize: 12,
                                )),
                            pw.Spacer(),
                            pw.SizedBox(
                              width: 150,
                              child: pdfModel.billType == 'Invoice'
                                  ? pw.Text(
                                      truncateTextNew(
                                          '$currencySymbol ${dueAmount.toStringAsFixed(2)}',
                                          15),
                                      style: commonTextStyle(
                                        fontSize: 12,
                                      ),
                                      textAlign: pw.TextAlign.end,
                                      maxLines: 2)
                                  : pw.Text(
                                      truncateTextNew(
                                          '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                          15),
                                      style: commonTextStyle(
                                        fontSize: 12,
                                      ),
                                      textAlign: pw.TextAlign.end,
                                      maxLines: 2),
                            ),
                          ]),
                          pw.Divider(
                            color: const PdfColor.fromInt(0xffBED7CB),
                          ),
                          pw.Row(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text('Total',
                                      style: commonTextStyle(
                                        fontSize: 16,
                                        color: const PdfColor.fromInt(
                                          0xff005F33,
                                        ),
                                        fontWeight: pw.FontWeight.bold,
                                        font: boldFont,
                                      )),
                                ],
                              ),
                              pw.Spacer(),
                              pw.SizedBox(
                                width: 150,
                                child: pw.Text(
                                    truncateTextNew(
                                        '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                        15),
                                    style: commonTextStyle(
                                      fontSize: 16,
                                      color: const PdfColor.fromInt(
                                        0xff005F33,
                                      ),
                                      fontWeight: pw.FontWeight.bold,
                                      font: boldFont,
                                    ),
                                    textAlign: pw.TextAlign.end,
                                    maxLines: 2),
                              ),
                            ],
                          ),
                          pw.SizedBox(
                            height: 15,
                          ),
                        ]))
                  ]),
                ]),
          ),
        ),
      ]),
    );
  }

  static pw.Widget totalForDeliveryNoteAndPurchase(
      PdfModel pdfModel, currencySymbol) {
    num totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                getDiscount(pdfModel: pdfModel)) +
            getTax(pdfModel: pdfModel)) +
        pdfModel.totalChargeAmount;

    double dueAmount = totalAmount - pdfModel.paidAmount;
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
      child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            width: 540,
            decoration: pw.BoxDecoration(
              borderRadius: const pw.BorderRadius.only(
                bottomRight: pw.Radius.circular(
                  20,
                ),
                bottomLeft: pw.Radius.circular(
                  20,
                ),
              ),
              color: PdfColors.white,
              border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
              // border: pw.Border(
              //   bottom: pw.BorderSide(color: PdfColor.fromInt(0XFFE3EAE7)),
              //     left: pw.BorderSide(color: PdfColor.fromInt(0XFFE3EAE7)),
              //     right: pw.BorderSide(color: PdfColor.fromInt(0XFFE3EAE7))),
            ),
            child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(left: 15, top: 15),
                    child: pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pdfModel.note != null && pdfModel.note != ''
                              ? pw.Text(
                                  'Note:',
                                  style: commonTextStyle(
                                    fontSize: 10,
                                    color: const PdfColor.fromInt(0xff005F33),
                                    fontWeight: pw.FontWeight.bold,
                                    font: boldFont,
                                  ),
                                )
                              : pw.SizedBox(),
                          pw.SizedBox(
                            width: 150,
                            child: pw.Text(
                                truncateTextNew(pdfModel.note ?? '', 150),
                                style: commonTextStyle(
                                  fontSize: 8,
                                  color: const PdfColor.fromInt(0xff828C96),
                                ),
                                textAlign: pw.TextAlign.start,
                                maxLines: 5),
                          ),
                        ]),
                  ),
                  pw.Container(
                      padding: const pw.EdgeInsets.only(right: 15, top: 15),
                      width: 200,
                      child: pw.Column(children: [
                        pw.Divider(
                          color: const PdfColor.fromInt(0xffBED7CB),
                        ),
                        pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text('Total',
                                    style: commonTextStyle(
                                      fontSize: 16,
                                      color: const PdfColor.fromInt(
                                        0xff005F33,
                                      ),
                                      fontWeight: pw.FontWeight.bold,
                                      font: boldFont,
                                    )),
                              ],
                            ),
                            pw.Spacer(),
                            pw.SizedBox(
                              width: 95,
                              child: pw.Text(
                                  truncateTextNew(
                                      '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                      15),
                                  style: commonTextStyle(
                                    fontSize: 16,
                                    color: const PdfColor.fromInt(
                                      0xff005F33,
                                    ),
                                    fontWeight: pw.FontWeight.bold,
                                    font: boldFont,
                                  ),
                                  textAlign: pw.TextAlign.end,
                                  maxLines: 2),
                            ),
                          ],
                        ),
                        pw.SizedBox(
                          height: 15,
                        ),
                      ])),
                ]),
          ),
        ),
      ]),
    );
  }

  static pw.Widget paymentInfo(PdfModel pdfModel) {
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
      child: pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 9),
        width: double.infinity,
        decoration: pw.BoxDecoration(
          color: PdfColors.white,
          borderRadius: const pw.BorderRadius.only(
            bottomLeft: pw.Radius.circular(15),
            bottomRight: pw.Radius.circular(15),
          ),
          border: pw.Border.all(color: const PdfColor.fromInt(0XFFE3EAE7)),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
                ? pw.Text(
                    'Payment Info',
                    style: commonTextStyle(
                        color: const PdfColor.fromInt(
                          0xff005F33,
                        ),
                        fontSize: 12),
                  )
                : pw.SizedBox(),
            pw.SizedBox(
              height: 15,
            ),
            pw.Wrap(
              spacing: 10, // Space between columns
              runSpacing: 15, // Space between rows
              children: List.generate(
                pdfModel.allPaymentMethods?.length ?? 0,
                (index) {
                  return pw.SizedBox(
                    width: 170,
                    child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          if (pdfModel.allPaymentMethods?[index].bankName !=
                              null)
                            pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                mainAxisAlignment: pw.MainAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    'Bank: ',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(
                                        fontWeight: pw.FontWeight.normal,
                                        font: fonts,
                                        color: PdfColors.black,
                                        fontSize: 10),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .bankName ??
                                          '',
                                      textAlign: pw.TextAlign.start,
                                      overflow: pw.TextOverflow.span,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.bold),
                                    ),
                                  ),
                                ]),
                          if (pdfModel.allPaymentMethods?[index]
                                  .accountHolderName !=
                              null)
                            pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                mainAxisAlignment: pw.MainAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    'Holder name: ',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(
                                        fontWeight: pw.FontWeight.normal,
                                        font: fonts,
                                        color: PdfColors.black,
                                        fontSize: 10),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                        pdfModel.allPaymentMethods?[index]
                                                .accountHolderName ??
                                            '',
                                        textAlign: pw.TextAlign.start,
                                        style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.grey,
                                            fontWeight: pw.FontWeight.normal),
                                        overflow: pw.TextOverflow.span),
                                  ),
                                ]),
                          if (pdfModel
                                  .allPaymentMethods?[index].accountNumber !=
                              null)
                            pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                mainAxisAlignment: pw.MainAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    'Account number: ',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(
                                        fontWeight: pw.FontWeight.normal,
                                        font: fonts,
                                        color: PdfColors.black,
                                        fontSize: 10),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .accountNumber ??
                                          '',
                                      overflow: pw.TextOverflow.span,
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.normal),
                                    ),
                                  ),
                                ]),
                          if (pdfModel.allPaymentMethods?[index].branchName !=
                              null)
                            pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                mainAxisAlignment: pw.MainAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    'Branch name: ',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(
                                        fontWeight: pw.FontWeight.normal,
                                        font: fonts,
                                        color: PdfColors.black,
                                        fontSize: 10),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .branchName ??
                                          '',
                                      overflow: pw.TextOverflow.span,
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.normal),
                                    ),
                                  ),
                                ]),
                          if (pdfModel.allPaymentMethods?[index].chequeId !=
                              null)
                            pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                mainAxisAlignment: pw.MainAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    'Check id: ',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(
                                        fontWeight: pw.FontWeight.normal,
                                        font: fonts,
                                        color: PdfColors.black,
                                        fontSize: 10),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .chequeId ??
                                          '',
                                      overflow: pw.TextOverflow.span,
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.normal),
                                    ),
                                  ),
                                ]),
                          if (pdfModel.allPaymentMethods?[index].paypalId !=
                              null)
                            pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                mainAxisAlignment: pw.MainAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    'Paypal id: ',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(
                                        fontWeight: pw.FontWeight.normal,
                                        font: fonts,
                                        color: PdfColors.black,
                                        fontSize: 10),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .paypalId ??
                                          '',
                                      textAlign: pw.TextAlign.start,
                                      overflow: pw.TextOverflow.span,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.normal),
                                    ),
                                  ),
                                ]),
                          if (pdfModel.allPaymentMethods?[index].ifscCode !=
                              null)
                            pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                mainAxisAlignment: pw.MainAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    'IFSC: ',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(
                                        fontWeight: pw.FontWeight.normal,
                                        font: fonts,
                                        color: PdfColors.black,
                                        fontSize: 10),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .ifscCode ??
                                          '',
                                      textAlign: pw.TextAlign.start,
                                      overflow: pw.TextOverflow.span,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.normal),
                                    ),
                                  ),
                                ]),
                          if (pdfModel.allPaymentMethods?[index].address !=
                              null)
                            pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                mainAxisAlignment: pw.MainAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    'Address:',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(
                                        fontWeight: pw.FontWeight.normal,
                                        font: fonts,
                                        color: PdfColors.black,
                                        fontSize: 10),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .address ??
                                          '',
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.bold),
                                      overflow: pw.TextOverflow.span,
                                    ),
                                  ),
                                ]),
                        ]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  static pw.Font? fonts;
  static pw.Font? boldFont;

  static pw.Widget termCondition(PdfModel pdfModel, signature) {
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(horizontal: 25.w),
      child: pw.Container(
        width: double.infinity,
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              child: pw.Padding(
                padding: const pw.EdgeInsets.only(top: 8),
                child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Terms & Conditions',
                        style: commonTextStyle(
                          fontSize: 10,
                          // color: const PdfColor.fromInt(0xff005F33),
                          fontWeight: pw.FontWeight.bold,
                          font: boldFont,
                        ),
                      ),
                      pw.SizedBox(
                        width: 180,
                        child: pw.Text(
                            truncateTextNew(
                                'Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.Please pay within 15 days of receiving this invoice.',
                                200),
                            style: commonTextStyle(
                              fontSize: 8,
                              color: const PdfColor.fromInt(0xff828C96),
                            ),
                            textAlign: pw.TextAlign.start,
                            maxLines: 5),
                      ),
                    ]),
              ),
            ),
            pw.Expanded(
                child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    children: [
                  pdfModel.signatureImage != null
                      ? (pdfModel.signatureImage!.startsWith('https') ||
                              pdfModel.signatureImage!.startsWith('http'))
                          ? pw.SizedBox(
                              height: 70,
                              width: 100,
                              child: pw.Image(
                                pw.MemoryImage(
                                  Uint8List.fromList(img.encodeJpg(signature)),
                                ),
                                fit: pw.BoxFit.contain,
                              ),
                            )
                          : pw.SizedBox(
                              height: 70,
                              width: 100,
                              child: pw.Image(
                                pw.MemoryImage(signature),
                                fit: pw.BoxFit.contain,
                              ),
                            )
                      : pw.SizedBox(),
                  pw.SizedBox(height: Get.height * 0.02),
                  pw.Text(
                    'AUTHORISED SIGNATORY FOR',
                    style: commonTextStyle(
                      fontSize: 10,
                      // color: const PdfColor.fromInt(0xff005F33),
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                  pw.Text(
                    pdfModel.billfrom.name ?? '',
                    style: commonTextStyle(
                      fontSize: 10,
                      color: const PdfColor.fromInt(0xff575757),
                      fontWeight: pw.FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ]))
          ],
        ),
      ),
    );
  }

  static Future generateGreenDesignTemplate({
    required bool isPreview,
    required PdfModel pdfModel,
    required Uint8List background,
    required bool isInvoice,
  }) async {
    String currencySymbol = appController.currencySymbolOnly;
    final pdf = pw.Document();
    fonts = await getRegularFont();
    boldFont = await getBoldFont();
    final ByteData overdue = await rootBundle.load(Assets.images.overdue.path);
    final Uint8List overdueByteList = overdue.buffer.asUint8List();

    final ByteData logo = await rootBundle.load(Assets.images.logo2Png.path);
    final Uint8List logoByteList = logo.buffer.asUint8List();

    final ByteData bgImage =
        await rootBundle.load(Assets.images.background.path);
    final Uint8List bgByteList = bgImage.buffer.asUint8List();
    int? currentPage;

    dynamic signature;
    dynamic businessLogo;
    dynamic attachment;
    if (pdfModel.signatureImage != null) {
      if (pdfModel.signatureImage!.startsWith('https') ||
          pdfModel.signatureImage!.startsWith('http')) {
        signature = await generatePdfWithNetworkImage(pdfModel.signatureImage!);
      } else {
        final file = File(pdfModel.signatureImage!);
        if (await file.exists()) {
          final Uint8List fileBytes = await file.readAsBytes();
          signature = fileBytes;
        } else {
          signature = null;
        }
      }
    }

    if (pdfModel.billfrom.logo != null) {
      businessLogo = await generatePdfWithNetworkImage(pdfModel.billfrom.logo!);
    }

    pdf.addPage(
      pw.MultiPage(
        // pageFormat: PdfPageFormat.a4,
        maxPages: 1000,
        pageTheme: pw.PageTheme(
            margin: const pw.EdgeInsets.all(0),
            pageFormat: PdfPageFormat.a4,
            buildBackground: (context) {
              currentPage = context.pageNumber;
              return pw.Container(
                // color: const PdfColor.fromInt(0xffF3F3F3),
                color: const PdfColor.fromInt(0xffFFFFFF),
              );
            }),
        build: (ctx) => [
          pw.Padding(
            padding: const pw.EdgeInsets.all(0),
            child: headerGreen(logoByteList, pdfModel, businessLogo),
          ),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? myPurchaseProductList(pdfModel, currencySymbol)
              : myProductList(pdfModel, currencySymbol),
          myServiceList(pdfModel, currencySymbol),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? purchaseSubTotalDataGreen(pdfModel, currencySymbol)
              : subTotalDataGreen(pdfModel, currencySymbol),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? totalForDeliveryNoteAndPurchase(pdfModel, currencySymbol)
              : totalAmount(overdueByteList, pdfModel, currencySymbol),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox()
              : paymentInfo(pdfModel),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox()
              : termCondition(pdfModel, signature),
          (StorageService.getSubStatus() == true)
              ? pw.SizedBox.shrink()
              : pw.Spacer(),
          (StorageService.getSubStatus() == true)
              ? pw.SizedBox.shrink()
              : pw.UrlLink(
                  destination: Platform.isAndroid
                      ? 'https://play.google.com/store/apps/details?id=com.invoice.maker'
                      : 'https://apps.apple.com/in/app/mint-invoices-easy-invoice/id6670258701',
                  child: pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.SizedBox(
                          height: 28,
                          width: 28,
                          child: pw.Image(
                            pw.MemoryImage(
                              logoByteList,
                            ),
                            fit: pw.BoxFit.fill,
                          ),
                        ),
                        pw.SizedBox(width: 10),
                        pw.Text(
                          'Powered by Mint Invoice',
                          style: const pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 16,
                          ),
                        ),
                      ]))
        ],
      ),
    );
    return savePdf2(
        isPreview: isPreview,
        pdfName:
            // "${pdfModel.number.toLowerCase()}_${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
            "${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
        pdf: pdf);
    // await Printing.layoutPdf(
    //   onLayout: (PdfPageFormat format) async => pdf.save(),
    // );
  }

  static String truncateText(String text) {
    if (text.length <= 50) return text;
    return '${text.substring(0, 50 - 3)}...';
  }

  static String truncateTextNew(String text, int maxLength) {
    if (text.length > maxLength) {
      return '${text.substring(0, maxLength)}...';
    }
    return text;
  }

  /// grey template design

  static Future generateGreyDesignTemplate({
    required bool isPreview,
    required PdfModel pdfModel,
    required Uint8List background,
    required bool isInvoice,
  }) async {
    String currencySymbol = appController.currencySymbolOnly;
    final pdf = pw.Document();
    fonts = await getRegularFont();
    boldFont = await getBoldFont();
    final ByteData overdue = await rootBundle.load(Assets.images.overdue.path);
    final Uint8List overdueByteList = overdue.buffer.asUint8List();

    final ByteData logo = await rootBundle.load(Assets.images.logo2Png.path);
    final Uint8List logoByteList = logo.buffer.asUint8List();

    final ByteData bgImage =
        await rootBundle.load(Assets.images.background.path);
    final Uint8List bgByteList = bgImage.buffer.asUint8List();
    int? currentPage;

    dynamic signature;
    dynamic businessLogo;
    dynamic attachment;
    if (pdfModel.signatureImage != null) {
      if (pdfModel.signatureImage!.startsWith('https') ||
          pdfModel.signatureImage!.startsWith('http')) {
        signature = await generatePdfWithNetworkImage(pdfModel.signatureImage!);
      } else {
        final file = File(pdfModel.signatureImage!);
        if (await file.exists()) {
          final Uint8List fileBytes = await file.readAsBytes();
          signature = fileBytes;
        } else {
          signature = null;
        }
      }
    }

    if (pdfModel.billfrom.logo != null) {
      businessLogo = await generatePdfWithNetworkImage(pdfModel.billfrom.logo!);
    }

    pdf.addPage(
      pw.MultiPage(
        // pageFormat: PdfPageFormat.a4,
        maxPages: 1000,
        pageTheme: pw.PageTheme(
            margin: const pw.EdgeInsets.all(9),
            pageFormat: PdfPageFormat.a4,
            buildBackground: (context) {
              currentPage = context.pageNumber;
              return pw.Container(
                // color: const PdfColor.fromInt(0xffF3F3F3),
                color: const PdfColor.fromInt(0xffFFFFFF),
              );
            }),
        build: (ctx) => [
          pw.Padding(
            padding: const pw.EdgeInsets.all(0),
            child: headerGrey(logoByteList, pdfModel, businessLogo),
          ),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? purchaseProductListGrey(pdfModel, currencySymbol)
              : productListGrey(pdfModel, currencySymbol),
          serviceListGrey(pdfModel, currencySymbol),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? purchaseSubTotalDataGrey(pdfModel, currencySymbol)
              : subTotalDataGrey(pdfModel, currencySymbol),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? totalForDeliveryNoteAndPurchaseGrey(pdfModel, currencySymbol)
              : totalAmountGrey(overdueByteList, pdfModel, currencySymbol),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox()
              : paymentInfoGrey(pdfModel),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox()
              : termCondition(pdfModel, signature),
          (StorageService.getSubStatus() == true)
              ? pw.SizedBox.shrink()
              : pw.Spacer(),
          (StorageService.getSubStatus() == true)
              ? pw.SizedBox.shrink()
              : pw.UrlLink(
                  destination: Platform.isAndroid
                      ? 'https://play.google.com/store/apps/details?id=com.invoice.maker'
                      : 'https://apps.apple.com/in/app/mint-invoices-easy-invoice/id6670258701',
                  child: pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.SizedBox(
                          height: 28,
                          width: 28,
                          child: pw.Image(
                            pw.MemoryImage(
                              logoByteList,
                            ),
                            fit: pw.BoxFit.fill,
                          ),
                        ),
                        pw.SizedBox(width: 10),
                        pw.Text(
                          'Powered by Mint Invoice',
                          style: const pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 16,
                          ),
                        ),
                      ]))
        ],
      ),
    );
    return savePdf2(
        isPreview: isPreview,
        pdfName:
            // "${pdfModel.number.toLowerCase()}_${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
            "${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
        pdf: pdf);
    // await Printing.layoutPdf(
    //   onLayout: (PdfPageFormat format) async => pdf.save(),
    // );
  }

  static pw.Widget headerGrey(
      Uint8List byteList, PdfModel pdfModel, businessLogo) {
    return pw.Column(children: [
      pw.Container(
        width: double.infinity,
        padding: const pw.EdgeInsets.symmetric(vertical: 4),
        color: const PdfColor.fromInt(0xffEAEAEA),
        child:
            pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
          pdfModel.billType == 'Invoice'
              ? pw.Text(
                  'INVOICE',
                  style: commonTextStyle(
                      color: PdfColors.black,
                      font: boldFont,
                      fontSize: 16,
                      fontWeight: pw.FontWeight.bold),
                )
              : pdfModel.billType == 'Estimate'
                  ? pw.Text(
                      'ESTIMATE',
                      style: commonTextStyle(
                          color: PdfColors.black,
                          font: boldFont,
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold),
                    )
                  : pdfModel.billType == 'Delivery Note'
                      ? pw.Text(
                          'DELIVERY NOTE',
                          style: commonTextStyle(
                              color: PdfColors.black,
                              font: boldFont,
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold),
                        )
                      : pdfModel.billType == 'Purchase Order'
                          ? pw.Text('PURCHASE ORDER',
                              style: commonTextStyle(
                                  color: PdfColors.black,
                                  font: boldFont,
                                  fontSize: 16,
                                  fontWeight: pw.FontWeight.bold))
                          : pw.Text('PURCHASE RETURN',
                              style: commonTextStyle(
                                  color: PdfColors.black,
                                  font: boldFont,
                                  fontSize: 16,
                                  fontWeight: pw.FontWeight.bold)),
        ]),
      ),
      pw.SizedBox(
        height: Get.height * 0.02,
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        mainAxisAlignment: pw.MainAxisAlignment.start,
        children: [
          pw.ClipOval(
            child: pdfModel.billfrom.logo != null
                ? pw.Image(
                    pw.MemoryImage(
                      Uint8List.fromList(img.encodeJpg(businessLogo)),
                    ),
                    fit: pw.BoxFit.cover,
                    height: Get.width * 0.15,
                    width: Get.width * 0.15,
                  )
                : pw.Image(
                    pw.MemoryImage(
                      byteList,
                    ),
                    fit: pw.BoxFit.cover,
                    height: Get.width * 0.15,
                    width: Get.width * 0.15,
                  ),
          ),
          pw.SizedBox(width: 14),
          pw.SizedBox(
            width: 200,
            child: pw.Column(
              mainAxisAlignment: pw.MainAxisAlignment.start,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'From: ',
                  style: commonTextStyle(
                    color: PdfColors.black,
                    fontSize: 12,
                  ),
                ),
                if (pdfModel.billfrom.name?.isNotEmpty ?? false)
                  pw.SizedBox(
                    width: 200,
                    child: pw.Text(
                      truncateTextNew(pdfModel.billfrom.name ?? '', 20),
                      maxLines: 2,
                      style: commonTextStyle(
                        color: PdfColors.black,
                        fontSize: 12,
                      ),
                    ),
                  ),
                if (pdfModel.billfrom.address?.street?.isNotEmpty ?? false)
                  pw.Text(
                    pdfModel.billfrom.address?.street ?? '',
                    overflow: pw.TextOverflow.span,
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 12,
                    ),
                  ),
                if ((pdfModel.billfrom.address?.city?.isNotEmpty ?? false) ||
                    (pdfModel.billfrom.address?.state?.isNotEmpty ?? false))
                  pw.Text(
                    '${pdfModel.billfrom.address?.city ?? ''}, ${pdfModel.billfrom.address?.state ?? ''}',
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 12,
                    ),
                  ),
                if (pdfModel.billfrom.mobileNumber != null &&
                    pdfModel.billfrom.mobileNumber != null)
                  pw.Text(
                    pdfModel.billfrom.mobileNumber?.toString() ?? '',
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 12,
                    ),
                  ),
                if (pdfModel.billfrom.email != null &&
                    pdfModel.billfrom.email != null)
                  pw.Text(
                    pdfModel.billfrom.email?.toString() ?? '',
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          pw.Spacer(),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox(
                  width: 200,
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          'To: ',
                          style: commonTextStyle(
                            color: PdfColors.black,
                            fontSize: 12,
                          ),
                        ),
                        if (pdfModel.supplier?.name?.isNotEmpty ?? false)
                          pw.Text(
                            truncateText(pdfModel.supplier?.name ?? ''),
                            textAlign: pw.TextAlign.right,
                            style: commonTextStyle(
                              color: PdfColors.black,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.supplier?.address != null &&
                            pdfModel.supplier?.address?.street != null)
                          pw.Text(
                            truncateText(
                              pdfModel.supplier?.address?.street ?? '',
                            ),
                            textAlign: TextAlign.right,
                            style: commonTextStyle(
                              color: PdfColors.black,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.supplier?.address != null &&
                                pdfModel.supplier?.address?.city != null ||
                            pdfModel.supplier?.address?.state != null)
                          pw.Text(
                            '${pdfModel.supplier?.address?.city ?? ''}, ${pdfModel.supplier?.address?.state ?? ''}',
                            textAlign: TextAlign.right,
                            style: commonTextStyle(
                              color: PdfColors.black,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.supplier?.address != null &&
                            pdfModel.supplier?.address?.country != null)
                          pw.Text(
                            pdfModel.supplier?.address?.country ?? '',
                            textAlign: TextAlign.right,
                            style: commonTextStyle(
                              color: PdfColors.black,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.supplier?.mobileNumber != null &&
                            (pdfModel.supplier?.mobileNumber?.isNotEmpty ??
                                false))
                          pw.Text(
                            pdfModel.supplier?.mobileNumber ?? '',
                            textAlign: TextAlign.right,
                            style: commonTextStyle(
                              color: PdfColors.black,
                              fontSize: 12,
                            ),
                          ),
                        if (pdfModel.supplier?.email != null &&
                            (pdfModel.supplier?.email?.isNotEmpty ?? false))
                          pw.Text(
                            truncateText(
                              pdfModel.supplier?.email ?? '',
                            ),
                            textAlign: TextAlign.right,
                            style: commonTextStyle(
                              color: PdfColors.black,
                              fontSize: 12,
                            ),
                          ),
                      ]),
                )
              : pw.SizedBox(
                  width: 200,
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'To: ',
                        style: commonTextStyle(
                          color: PdfColors.black,
                          fontSize: 12,
                        ),
                      ),
                      if (pdfModel.billTo?.name?.isNotEmpty ?? false)
                        pw.Text(
                          truncateText(
                            pdfModel.billTo?.name ?? '',
                          ),
                          textAlign: pw.TextAlign.right,
                          style: commonTextStyle(
                            color: PdfColors.black,
                            fontSize: 12,
                          ),
                        ),
                      if (pdfModel.billTo?.address != null &&
                          pdfModel.billTo?.address?.street != null)
                        pw.Text(
                          truncateText(
                            pdfModel.billTo?.address?.street ?? '',
                          ),
                          textAlign: TextAlign.end,
                          style: commonTextStyle(
                            color: PdfColors.black,
                            fontSize: 12,
                          ),
                        ),
                      if (pdfModel.billTo?.address != null &&
                              pdfModel.billTo?.address?.city != null ||
                          pdfModel.billTo?.address?.state != null)
                        pw.Text(
                          truncateText(
                            '${pdfModel.billTo?.address?.city ?? ''}, ${pdfModel.billTo?.address?.state ?? ''}',
                          ),
                          textAlign: pw.TextAlign.end,
                          style: commonTextStyle(
                            color: PdfColors.black,
                            fontSize: 12,
                          ),
                        ),
                      if (pdfModel.billTo?.address != null &&
                          pdfModel.billTo?.address?.country != null)
                        pw.Text(
                          pdfModel.billTo?.address?.country ?? '',
                          textAlign: pw.TextAlign.right,
                          style: commonTextStyle(
                            color: PdfColors.black,
                            fontSize: 12,
                          ),
                        ),
                      if (pdfModel.billTo?.mobileNumber != null &&
                          (pdfModel.billTo?.mobileNumber?.isNotEmpty ?? false))
                        pw.Text(
                          pdfModel.billTo?.mobileNumber ?? '',
                          textAlign: pw.TextAlign.start,
                          style: commonTextStyle(
                            color: PdfColors.black,
                            fontSize: 12,
                          ),
                        ),
                      if (pdfModel.billTo?.email != null &&
                          (pdfModel.billTo?.email?.isNotEmpty ?? false))
                        pw.Text(
                          truncateText(
                            pdfModel.billTo?.email ?? '',
                          ),
                          textAlign: pw.TextAlign.start,
                          style: commonTextStyle(
                            color: PdfColors.black,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
        ],
      ),
      pw.SizedBox(
        height: Get.height * 0.01,
      ),
      pw.Container(
        width: double.infinity,
        height: 2,
        color: const PdfColor.fromInt(0xffEAEAEA),
      ),
      pw.SizedBox(
        height: Get.height * 0.01,
      ),
      pw.Row(mainAxisAlignment: pw.MainAxisAlignment.start, children: [
        pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text(
              'Name : ${(pdfModel.number.length > 40 ? '${pdfModel.number.substring(0, 40)}...' : pdfModel.number)}',
              style: commonTextStyle(
                color: PdfColors.black,
                fontSize: 10,
              )),
          pw.Text(
            'Date of Invoice : ${Formater.formatDateToString(pdfModel.date)}',
            style: commonTextStyle(
              color: PdfColors.black,
              fontSize: 10,
            ),
          ),
          pw.Text(
            'Due Date : ${Formater.formatDateToString(pdfModel.dueDate)}',
            style: commonTextStyle(
              color: PdfColors.black,
              fontSize: 10,
            ),
          ),
        ]),
      ]),
      pw.SizedBox(
        height: Get.height * 0.02,
      ),
      pw.Row(
        children: [
          pw.Container(
            height: Get.height * 0.009 * PdfPageFormat.mm,
            width: 50,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffF5F5F5),
            ),
            child: pw.Center(
              child: pw.Text(
                'Sr.No',
                style: commonTextStyle(
                  fontSize: 11,
                  color: PdfColors.black,
                  fontWeight: pw.FontWeight.bold,
                  font: boldFont,
                ),
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Container(
                height: Get.height * 0.009 * PdfPageFormat.mm,
                width: 140,
                decoration: const pw.BoxDecoration(
                  color: PdfColor.fromInt(0xffF5F5F5),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'Product Name',
                    style: commonTextStyle(
                      fontSize: 11,
                      color: PdfColors.black,
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                )),
          ),
          pw.Container(
              height: Get.height * 0.01 * PdfPageFormat.mm,
              width: 75,
              color: const PdfColor.fromInt(0xffF5F5F5),
              child: pw.Center(
                child: pw.Text(
                  'Rate/Unit',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.black,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pw.Container(
              height: Get.height * 0.01 * PdfPageFormat.mm,
              width: 75,
              color: const PdfColor.fromInt(0xffF5F5F5),
              child: pw.Center(
                child: pw.Text(
                  'Discount',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.black,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pdfModel.isQtyColumn == true
              ? pw.Container(
                  height: Get.height * 0.01 * PdfPageFormat.mm,
                  width: 50,
                  color: const PdfColor.fromInt(0xffF5F5F5),
                  child: pw.Center(
                    child: pw.Text(
                      'Qty.',
                      style: commonTextStyle(
                        fontSize: 11,
                        color: PdfColors.black,
                        fontWeight: pw.FontWeight.bold,
                        font: boldFont,
                      ),
                    ),
                  ))
              : pw.Container(),
          pw.Container(
              height: Get.height * 0.01 * PdfPageFormat.mm,
              width: 75,
              color: const PdfColor.fromInt(0xffF5F5F5),
              child: pw.Center(
                child: pw.Text(
                  'Tax',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.black,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pw.Container(
              height: Get.height * 0.01 * PdfPageFormat.mm,
              width: 75,
              color: const PdfColor.fromInt(0xffF5F5F5),
              child: pw.Center(
                child: pw.Text(
                  'Amount',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.black,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
        ],
      ),
    ]);
  }

  static pw.Widget productListGrey(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          Product item = pdfModel.items[i];

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseBasePrice != null) {
              price = item.purchaseBasePrice ?? 0;
            } else {
              price = item.basePrice ?? 0;
            }
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;
          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

// Apply Tax First
          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
              for (var tax in item.purchaseTax!) {
                taxInPercent += (tax.value ?? 0.0);
                taxInAmount += (totalPrice * (tax.value! / 100));
              }
            }
          } else {
            if (item.taxes != null && item.taxes!.isNotEmpty) {
              for (var tax in item.taxes!) {
                taxInPercent += (tax.value ?? 0.0);
                taxInAmount += (totalPrice * (tax.value! / 100));
              }
            }
          }

// Add tax to totalPrice
          totalPrice += taxInAmount;

// Apply Discount After Tax
          if (pdfModel.billType != 'Purchase Return' &&
              pdfModel.billType != 'Purchase Order') {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
            } else {
              discountInAmount = (item.discount?.discountAmount ?? 0) *
                  (item.selectedQuantity ?? 0);
            }
            totalPrice -= discountInAmount;
          }

          log('Final Selling Price (Including Tax - Discount) :- $totalPrice');

          subTotal = subTotal + totalPrice;
          int dataIndex = i + 1;
          return pw
              .Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
            pw.Container(
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 50,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Center(
                  child: pw.Text(
                    dataIndex.toString(),
                    style: commonTextStyle(
                      fontSize: 10,
                      color: const PdfColor.fromInt(0xff333333),
                    ),
                  ),
                )),
            pw.Expanded(
              child: pw.Container(
                padding: const pw.EdgeInsets.only(left: 15),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 140,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    pw.Text(truncateTextNew(item.title ?? '', 24),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        maxLines: 1,
                        overflow: pw.TextOverflow.span),
                    item.description != null && item.description != ''
                        ? pw.SizedBox(height: 4)
                        : pw.Container(),
                    item.description != null && item.description != ''
                        ? pw.Text(truncateTextNew(item.description ?? '', 25),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff828C96),
                            ),
                            maxLines: 1,
                            overflow: pw.TextOverflow.span)
                        : pw.SizedBox(),
                  ],
                ),
              ),
            ),
            pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Center(
                  child: pw.SizedBox(
                    width: 65,
                    child: pw.Text(
                        truncateTextNew(
                            "$currencySymbol ${item.basePrice?.toString() ?? '0.0'}",
                            15),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        textAlign: pw.TextAlign.center,
                        maxLines: 2),
                  ),
                )),
            pw.Container(
              padding: const pw.EdgeInsets.only(left: 12, right: 12),
              height: Get.height * 0.02 * PdfPageFormat.mm,
              width: 75,
              decoration: const pw.BoxDecoration(
                color: PdfColors.white,
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: [
                  pw.SizedBox(
                    width: 65,
                    child: pw.Text(
                        truncateTextNew(
                            (item.discount?.type == 'percentage')
                                ? '${item.discount!.value!.toStringAsFixed(2)}%'
                                : '$currencySymbol ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                            15),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        textAlign: pw.TextAlign.center,
                        maxLines: 2),
                  ),
                ],
              ),
            ),
            pdfModel.isQtyColumn == true
                ? pw.Container(
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 50,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        item.selectedQuantity?.toString() ?? '0',
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                      ),
                    ))
                : pw.SizedBox(),
            pw.Container(
              padding: const pw.EdgeInsets.only(left: 12, right: 12),
              height: Get.height * 0.02 * PdfPageFormat.mm,
              width: 75,
              decoration: const pw.BoxDecoration(
                color: PdfColors.white,
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: [
                  pw.SizedBox(
                    width: 65,
                    child: pw.Text(
                        truncateTextNew(
                            '${taxInPercent.toStringAsFixed(2)}%', 15),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        textAlign: pw.TextAlign.center,
                        maxLines: 2),
                  ),
                ],
              ),
            ),
            pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Center(
                  child: pw.SizedBox(
                    width: 65,
                    child: pw.Text(
                        truncateTextNew(
                            '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                            15),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        textAlign: pw.TextAlign.center,
                        maxLines: 2),
                  ),
                )),
          ]);
        },
        itemCount: pdfModel.items.length);
  }

  static pw.Widget serviceListGrey(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          ServiceData? item = pdfModel.services?[i]; // The item itself

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item?.purchaseBasePrice != null) {
              price = item?.purchaseBasePrice ?? 0;
            } else {
              price = item?.basePrice ?? 0;
            }
          } else {
            price = item?.basePrice ?? 0;
          }

          num totalPrice = (item?.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          if (item?.discount?.type == 'percentage') {
            discountInAmount =
                totalPrice * ((item?.discount?.value ?? 0) / 100);
            totalPrice = totalPrice - discountInAmount;
          } else {
            discountInAmount = item?.discount?.discountAmount ?? 0;
            totalPrice =
                totalPrice - (discountInAmount * (item?.selectedQuantity ?? 0));
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item?.taxes != null && (item?.taxes?.isNotEmpty ?? false)) {
            for (int i = 0; i < item!.taxes!.length; i++) {
              taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
              taxInAmount =
                  taxInAmount + (totalPrice * (item.taxes![i].value! / 100));
            }
            totalPrice = totalPrice + taxInAmount;

            // taxInAmount = totalPrice * (item.taxes!.last.value! / 100);
            // totalPrice = totalPrice + taxInAmount;
          } else {
            taxInAmount = 0.0;
            totalPrice = totalPrice + taxInAmount;
          }

          subTotal = subTotal + totalPrice;

          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Container(
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 50,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        (pdfModel.items.length + i + 1).toString(),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                      ),
                    )),
                pw.Expanded(
                  child: pw.Container(
                    padding: const pw.EdgeInsets.only(left: 15),
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 140,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.Text(truncateTextNew(item?.title ?? '', 25),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            maxLines: 1,
                            overflow: pw.TextOverflow.span),
                        item?.description != null && item?.description != ''
                            ? pw.SizedBox(height: 4)
                            : pw.Container(),
                        item?.description != null && item?.description != ''
                            ? pw.Text(item?.description ?? '',
                                style: commonTextStyle(
                                  fontSize: 10,
                                  color: const PdfColor.fromInt(0xff828C96),
                                ),
                                maxLines: 1,
                                overflow: pw.TextOverflow.span)
                            : pw.Container(),
                      ],
                    ),
                  ),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(left: 12, right: 12),
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 75,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Center(
                      child: pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                "$currencySymbol ${item?.basePrice?.toStringAsFixed(1) ?? '0.0'}",
                                15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    )),
                pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                (item?.discount?.type == 'percentage')
                                    ? '${item?.discount!.value!.toStringAsFixed(2)}%'
                                    : '$currencySymbol ${item?.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                                15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    ],
                  ),
                ),
                pdfModel.isQtyColumn == true
                    ? pw.Container(
                        height: Get.height * 0.02 * PdfPageFormat.mm,
                        width: 50,
                        decoration: const pw.BoxDecoration(
                          color: PdfColors.white,
                        ),
                        child: pw.Center(
                          child: pw.Text(
                            item?.selectedQuantity?.toString() ?? '0',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                          ),
                        ))
                    : pw.Container(),
                pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                '${taxInPercent.toStringAsFixed(2)}%', 15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    ],
                  ),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(left: 12, right: 12),
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 75,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Center(
                      child: pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                                15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    )),
              ]);
        },
        itemCount: pdfModel.services?.length ?? 0);
  }

  static pw.Widget subTotalDataGrey(PdfModel pdfModel, currencySymbol) {
    num productAndServiceTotal = 0.0;
    num productAndServiceDiscountTotal = 0.0;
    num productAndServiceQtyTotal = 0;
    num productAndServiceTaxTotal = 0.0;

    for (int i = 0; i < pdfModel.items.length; i++) {
      productAndServiceTotal += pdfModel.items[i].basePrice ?? 0;
      productAndServiceDiscountTotal +=
          pdfModel.items[i].discount?.discountAmount ?? 0;
      productAndServiceQtyTotal += pdfModel.items[i].selectedQuantity ?? 0;

      if (pdfModel.items[i].taxes != null) {
        for (int j = 0; j < pdfModel.items[i].taxes!.length; j++) {
          productAndServiceTaxTotal += pdfModel.items[i].taxes![j].value ?? 0;
        }
      }
    }

    if (pdfModel.services != null) {
      for (int i = 0; i < pdfModel.services!.length; i++) {
        productAndServiceTotal += pdfModel.services![i].basePrice ?? 0;
        productAndServiceDiscountTotal +=
            pdfModel.services![i].discount?.discountAmount ?? 0;
        productAndServiceQtyTotal +=
            pdfModel.services![i].selectedQuantity ?? 0;
        if (pdfModel.services![i].taxes != null) {
          for (int j = 0; j < pdfModel.services![i].taxes!.length; j++) {
            productAndServiceTaxTotal +=
                pdfModel.services![i].taxes![j].value ?? 0;
          }
        }
      }
    }

    return pw.Column(children: [
      pw.Container(
        width: double.infinity,
        height: 2,
        color: const PdfColor.fromInt(0xffD8D8D8),
      ),
      pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            height: Get.height * 0.012 * PdfPageFormat.mm,
            padding: const pw.EdgeInsets.only(left: 15),
            width: 190,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Sub-total Amount',
                  style: commonTextStyle(
                    fontSize: 10,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                )
              ],
            ),
          ),
        ),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${productAndServiceTotal.toStringAsFixed(2)}',
                      15),
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2,
                ),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${productAndServiceDiscountTotal.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pdfModel.isQtyColumn == true
            ? pw.Container(
                height: Get.height * 0.012 * PdfPageFormat.mm,
                width: 50,
                decoration: const pw.BoxDecoration(
                  color: PdfColor.fromInt(0xffEAEAEA),
                ),
                child: pw.Center(
                  child: pw.Text(
                    '$productAndServiceQtyTotal',
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                  ),
                ))
            : pw.Container(),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '${productAndServiceTaxTotal.toStringAsFixed(2)}%', 15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${pdfModel.subTotalAmount.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
      ]),
      pw.Container(
        width: double.infinity,
        height: 2,
        color: const PdfColor.fromInt(0xffD8D8D8),
      ),
    ]);
  }

  static pw.Widget totalAmountGrey(
      Uint8List byteList, PdfModel pdfModel, currencySymbol) {
    num finalDiscount = 0.0;
    num totalAmount = 0.0;
    if (pdfModel.fromLiveSetting == true) {
      finalDiscount = pdfModel.discountAmount;
      totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                  pdfModel.discountAmount) +
              getTax(pdfModel: pdfModel)) +
          pdfModel.totalChargeAmount;
    } else {
      finalDiscount = getDiscount(pdfModel: pdfModel);
      totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                  getDiscount(pdfModel: pdfModel)) +
              getTax(pdfModel: pdfModel)) +
          pdfModel.totalChargeAmount;
    }
    double dueAmount = totalAmount - pdfModel.paidAmount;
    return pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
      pw.Expanded(
        child: pw.Container(
          width: 600,
          decoration: const pw.BoxDecoration(
            color: PdfColors.white,
          ),
          child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.only(left: 15, top: 15),
                  child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pdfModel.note != null && pdfModel.note != ''
                            ? pw.Text(
                                'Note:',
                                style: commonTextStyle(
                                  fontSize: 10,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.bold,
                                  font: boldFont,
                                ),
                              )
                            : pw.SizedBox(),
                        pw.SizedBox(
                          width: 150,
                          child:
                              pw.Text(truncateTextNew(pdfModel.note ?? '', 150),
                                  style: commonTextStyle(
                                    fontSize: 8,
                                    color: PdfColors.grey,
                                  ),
                                  textAlign: pw.TextAlign.start,
                                  maxLines: 5),
                        ),
                      ]),
                ),
                pw.Stack(children: [
                  // pw.Container(
                  //     width: 180,
                  //     height: 130,
                  //     padding: const pw.EdgeInsets.only(top: 35),
                  //     child: pw.Center(
                  //       child: pw.Image(
                  //         pw.MemoryImage(byteList),
                  //       ),
                  //     )),
                  pw.Container(
                      padding: const pw.EdgeInsets.only(right: 15, top: 15),
                      width: 300,
                      child: pw.Column(children: [
                        pw.Row(children: [
                          pw.Text('Estimated Discount',
                              style: commonTextStyle(
                                fontSize: 12,
                              )),
                          // pdfModel.discountSubType == 'percentage'
                          //     ? pw.Text(
                          //         '(${pdfModel.discountAmount.toString()}%)',
                          //         style: commonTextStyle(
                          //           fontSize: 12,
                          //         ))
                          //     : pw.SizedBox(),
                          pw.Spacer(),
                          pw.SizedBox(
                            width: 150,
                            child: pw.Text(
                                truncateTextNew(
                                    '- $currencySymbol ${finalDiscount.toStringAsFixed(2)}',
                                    15),
                                style: commonTextStyle(
                                  fontSize: 12,
                                ),
                                textAlign: pw.TextAlign.end,
                                maxLines: 2),
                          ),
                        ]),

                        pw.ListView.builder(
                            itemBuilder: (context, index) {
                              num perticularTax = 0;

                              perticularTax =
                                  (pdfModel.subTotalAmount - finalDiscount) *
                                      (pdfModel.alloverTaxList?[index].value ??
                                          0.0) /
                                      100;

                              return pw.Row(children: [
                                pw.Text(
                                    '${pdfModel.alloverTaxList?[index].label ?? ''} (${pdfModel.alloverTaxList?[index].value ?? '0'}%)',
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    )),
                                pw.Spacer(),
                                pw.SizedBox(
                                  width: 150,
                                  child: pw.Text(
                                      pdfModel.alloverTaxList?[index]
                                                  .taxDeduction ==
                                              0
                                          ? truncateTextNew(
                                              '+ $currencySymbol ${perticularTax.toStringAsFixed(2)}',
                                              15)
                                          : truncateTextNew(
                                              '- $currencySymbol ${perticularTax.toStringAsFixed(2)}',
                                              15),
                                      style: commonTextStyle(
                                        fontSize: 12,
                                      ),
                                      textAlign: pw.TextAlign.end,
                                      maxLines: 2),
                                ),
                              ]);
                            },
                            itemCount: pdfModel.alloverTaxList?.length ?? 0),

                        // pw.Row(children: [
                        //   pw.Text('Tax',
                        //       style: commonTextStyle(
                        //         fontSize: 12,
                        //       )),
                        //   pw.Spacer(),
                        //   pw.SizedBox(
                        //     width: 75,
                        //     child: pw.Text(
                        //         truncateTextNew(
                        //             '$currencySymbol ${getTax(
                        //                 pdfModel: pdfModel)
                        //                 .toStringAsFixed(2)}',
                        //             15),
                        //         style: commonTextStyle(
                        //           fontSize: 12,
                        //         ),
                        //         textAlign: pw.TextAlign.end,
                        //         maxLines: 2),
                        //   ),
                        // ]),
                        pw.Row(children: [
                          pw.Text('Shipping Charge',
                              style: commonTextStyle(
                                fontSize: 12,
                              )),
                          pw.Spacer(),
                          pw.SizedBox(
                            width: 150,
                            child: pw.Text(
                                truncateTextNew(
                                    '+ $currencySymbol ${pdfModel.totalChargeAmount.toStringAsFixed(2)}',
                                    15),
                                style: commonTextStyle(
                                  fontSize: 12,
                                ),
                                textAlign: pw.TextAlign.end,
                                maxLines: 2),
                          ),
                        ]),
                        pdfModel.billType == 'Invoice'
                            ? pw.Row(children: [
                                pw.Text('Received Amount',
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    )),
                                pw.Spacer(),
                                pw.SizedBox(
                                  width: 150,
                                  child: pw.Text(
                                      truncateTextNew(
                                          '- $currencySymbol ${pdfModel.paidAmount.toStringAsFixed(2)}',
                                          15),
                                      style: commonTextStyle(
                                        fontSize: 12,
                                      ),
                                      textAlign: pw.TextAlign.end,
                                      maxLines: 2),
                                ),
                              ])
                            : pw.SizedBox(),
                        pw.Row(children: [
                          pw.Text('Due Amount',
                              style: commonTextStyle(
                                fontSize: 12,
                              )),
                          pw.Spacer(),
                          pw.SizedBox(
                            width: 150,
                            child: pdfModel.billType == 'Invoice'
                                ? pw.Text(
                                    truncateTextNew(
                                        '$currencySymbol ${dueAmount.toStringAsFixed(2)}',
                                        15),
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    ),
                                    textAlign: pw.TextAlign.end,
                                    maxLines: 2)
                                : pw.Text(
                                    truncateTextNew(
                                        '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                        15),
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    ),
                                    textAlign: pw.TextAlign.end,
                                    maxLines: 2),
                          ),
                        ]),
                        pw.Divider(
                          color: PdfColors.grey,
                        ),
                        pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text('Total',
                                    style: commonTextStyle(
                                      fontSize: 16,
                                      color: PdfColors.black,
                                      fontWeight: pw.FontWeight.bold,
                                      font: boldFont,
                                    )),
                              ],
                            ),
                            pw.Spacer(),
                            pw.SizedBox(
                              width: 150,
                              child: pw.Text(
                                  truncateTextNew(
                                      '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                      15),
                                  style: commonTextStyle(
                                    fontSize: 16,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                                    font: boldFont,
                                  ),
                                  textAlign: pw.TextAlign.end,
                                  maxLines: 2),
                            ),
                          ],
                        ),
                        pw.SizedBox(
                          height: 15,
                        ),
                      ]))
                ]),
              ]),
        ),
      ),
    ]);
  }

  static pw.Widget paymentInfoGrey(PdfModel pdfModel) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 9),
      width: double.infinity,
      decoration: const pw.BoxDecoration(
        color: PdfColors.white,
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: double.infinity,
            height: 2,
            color: const PdfColor.fromInt(0xffD8D8D8),
          ),

          (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
              ? pw.SizedBox(
                  height: 10,
                )
              : pw.SizedBox(),
          (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
              ? pw.Text(
                  'Payment Info',
                  style: commonTextStyle(color: PdfColors.black, fontSize: 12),
                )
              : pw.SizedBox(),
          (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
              ? pw.SizedBox(
                  height: 15,
                )
              : pw.SizedBox(),
          pw.Wrap(
            spacing: 10, // Space between columns
            runSpacing: 15, // Space between rows
            children: List.generate(
              pdfModel.allPaymentMethods?.length ?? 0,
              (index) {
                return pw.SizedBox(
                  width: 170,
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        if (pdfModel.allPaymentMethods?[index].bankName != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Bank: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .bankName ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ),
                              ]),
                        if (pdfModel
                                .allPaymentMethods?[index].accountHolderName !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Holder name: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .accountHolderName ??
                                          '',
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.normal),
                                      overflow: pw.TextOverflow.span),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].accountNumber !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Account number: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .accountNumber ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].branchName !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Branch name: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .branchName ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].chequeId != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Check id: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .chequeId ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].paypalId != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Paypal id: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .paypalId ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].ifscCode != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'IFSC: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .ifscCode ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].address != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Address:',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .address ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.bold),
                                    overflow: pw.TextOverflow.span,
                                  ),
                                ),
                              ]),
                      ]),
                );
              },
            ),
          ),
          // (pdfModel.allPaymentMethods?.isNotEmpty ?? false)?    pw.SizedBox(height: 10,) : pw.SizedBox(),
          // (pdfModel.allPaymentMethods?.isNotEmpty ?? false)  ?  pw.Container(
          //   width: double.infinity,
          //   height: 2,
          //   color: const PdfColor.fromInt(0xffD8D8D8),): pw.Container(),
        ],
      ),
    );
  }

  static pw.Widget totalForDeliveryNoteAndPurchaseGrey(
      PdfModel pdfModel, currencySymbol) {
    num totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                getDiscount(pdfModel: pdfModel)) +
            getTax(pdfModel: pdfModel)) +
        pdfModel.totalChargeAmount;

    double dueAmount = totalAmount - pdfModel.paidAmount;
    return pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
      pw.Expanded(
        child: pw.Container(
          width: 540,
          decoration: const pw.BoxDecoration(
            color: PdfColors.white,
          ),
          child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.only(left: 15, top: 5),
                  child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pdfModel.note != null && pdfModel.note != ''
                            ? pw.Text(
                                'Note:',
                                style: commonTextStyle(
                                  fontSize: 10,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.bold,
                                  font: boldFont,
                                ),
                              )
                            : pw.SizedBox(),
                        pw.SizedBox(
                          width: 150,
                          child:
                              pw.Text(truncateTextNew(pdfModel.note ?? '', 150),
                                  style: commonTextStyle(
                                    fontSize: 8,
                                    color: PdfColors.grey,
                                  ),
                                  textAlign: pw.TextAlign.start,
                                  maxLines: 5),
                        ),
                      ]),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(right: 15, top: 5),
                    width: 200,
                    child: pw.Column(children: [
                      pw.Divider(
                        color: PdfColors.grey,
                      ),
                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text('Total',
                                  style: commonTextStyle(
                                    fontSize: 16,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                                    font: boldFont,
                                  )),
                            ],
                          ),
                          pw.Spacer(),
                          pw.SizedBox(
                            width: 95,
                            child: pw.Text(
                                truncateTextNew(
                                    '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                    15),
                                style: commonTextStyle(
                                  fontSize: 16,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.bold,
                                  font: boldFont,
                                ),
                                textAlign: pw.TextAlign.end,
                                maxLines: 2),
                          ),
                        ],
                      ),
                      pw.SizedBox(
                        height: 5,
                      ),
                    ])),
              ]),
        ),
      ),
    ]);
  }

  static pw.Widget purchaseProductListGrey(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          Product item = pdfModel.items[i];

          num price = 0.0;

          if (item.purchaseBasePrice != null) {
            price = item.purchaseBasePrice ?? 0;
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          // if (item.purchaseBasePrice  == item.basePrice && (item.purchaseTax == item.taxes)) {
          if (item.sellingPrice == item.purchasePrice) {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
              totalPrice = totalPrice - discountInAmount;
            } else {
              discountInAmount = item.discount?.discountAmount ?? 0;
              totalPrice = totalPrice - discountInAmount;
            }
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
            for (int i = 0; i < item.purchaseTax!.length; i++) {
              taxInPercent = taxInPercent + (item.purchaseTax![i].value ?? 0.0);
              taxInAmount = taxInAmount +
                  (totalPrice * (item.purchaseTax![i].value! / 100));
            }

            totalPrice = totalPrice + taxInAmount;
          } else {
            if (item.sellingPrice == item.purchasePrice) {
              if (item.taxes != null) {
                for (int i = 0; i < item.taxes!.length; i++) {
                  taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
                  taxInAmount = taxInAmount +
                      (totalPrice * (item.taxes![i].value! / 100));
                }
                totalPrice = totalPrice + taxInAmount;
              }
            }
          }

          subTotal = subTotal + totalPrice;
          int dataIndex = i + 1;
          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Container(
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 50,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        dataIndex.toString(),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                      ),
                    )),
                pw.Expanded(
                  child: pw.Container(
                    padding: const pw.EdgeInsets.only(left: 15),
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 140,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                      children: [
                        pw.Text(truncateTextNew(item.title ?? '', 24),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            maxLines: 1,
                            overflow: pw.TextOverflow.span),
                        pw.Text(truncateTextNew(item.description ?? '', 25),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff828C96),
                            ),
                            maxLines: 1,
                            overflow: pw.TextOverflow.span),
                      ],
                    ),
                  ),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(left: 12, right: 12),
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 75,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Center(
                      child: pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew('$currencySymbol $price', 15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    )),
                pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            (item.sellingPrice == item.purchasePrice
                                // (item.purchaseBasePrice == item.basePrice )

                                /*&& (item.purchaseTax == null || item.purchaseTax!.isEmpty)*/)
                                ? truncateTextNew(
                                    (item.discount?.type == 'percentage')
                                        ? '${item.discount!.value!.toStringAsFixed(2)}%'
                                        : '$currencySymbol ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                                    15)
                                : '-',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    ],
                  ),
                ),
                pdfModel.isQtyColumn == true
                    ? pw.Container(
                        height: Get.height * 0.02 * PdfPageFormat.mm,
                        width: 50,
                        decoration: const pw.BoxDecoration(
                          color: PdfColors.white,
                        ),
                        child: pw.Center(
                          child: pw.Text(
                            item.selectedQuantity?.toString() ?? '0',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                          ),
                        ))
                    : pw.Container(),
                pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                '${taxInPercent.toStringAsFixed(2)}%', 15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    ],
                  ),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(left: 12, right: 12),
                    height: Get.height * 0.02 * PdfPageFormat.mm,
                    width: 75,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                    ),
                    child: pw.Center(
                      child: pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                                15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    )),
              ]);
        },
        itemCount: pdfModel.items.length);
  }

  static pw.Widget purchaseSubTotalDataGrey(PdfModel pdfModel, currencySymbol) {
    num productTotal = 0.0;
    num productAndServiceDiscountTotal = 0.0;
    num productAndServiceQtyTotal = 0;
    num productAndServiceTaxTotal = 0.0;

    for (int i = 0; i < pdfModel.items.length; i++) {
      num price = 0.0;

      if (pdfModel.items[i].purchaseBasePrice != null) {
        price = pdfModel.items[i].purchaseBasePrice ?? 0;
      } else {
        price = pdfModel.items[i].basePrice ?? 0;
      }

      productTotal += price;

      if (pdfModel.items[i].purchaseBasePrice == pdfModel.items[i].basePrice) {
        if (pdfModel.items[i].discount?.type == 'percentage') {
          productAndServiceDiscountTotal = productAndServiceDiscountTotal +
              (price * (pdfModel.items[i].discount!.value! / 100));
        } else {
          productAndServiceDiscountTotal = productAndServiceDiscountTotal +
              (pdfModel.items[i].discount?.discountAmount ?? 0);
        }
      }

      productAndServiceQtyTotal += pdfModel.items[i].selectedQuantity ?? 0;

      if (pdfModel.items[i].purchaseTax != null &&
          pdfModel.items[i].purchaseTax!.isNotEmpty) {
        for (int k = 0; k < pdfModel.items[i].purchaseTax!.length; k++) {
          productAndServiceTaxTotal = productAndServiceTaxTotal +
              (pdfModel.items[i].purchaseTax![k].value ?? 0.0);
        }
      } else {
        if (pdfModel.items[i].taxes != null) {
          for (int k = 0; k < pdfModel.items[i].taxes!.length; k++) {
            productAndServiceTaxTotal = productAndServiceTaxTotal +
                (pdfModel.items[i].taxes![k].value ?? 0.0);
          }
        }
      }
    }

    return pw.Column(children: [
      pw.Container(
        width: double.infinity,
        height: 2,
        color: const PdfColor.fromInt(0xffD8D8D8),
      ),
      pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            height: Get.height * 0.012 * PdfPageFormat.mm,
            padding: const pw.EdgeInsets.only(left: 15),
            width: 190,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Sub-total Amount',
                  style: commonTextStyle(
                    fontSize: 10,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                )
              ],
            ),
          ),
        ),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${productTotal.toStringAsFixed(2)}',
                      15), //janki
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2,
                ),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${productAndServiceDiscountTotal.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pdfModel.isQtyColumn == true
            ? pw.Container(
                height: Get.height * 0.012 * PdfPageFormat.mm,
                width: 50,
                decoration: const pw.BoxDecoration(
                  color: PdfColor.fromInt(0xffEAEAEA),
                ),
                child: pw.Center(
                  child: pw.Text(
                    '$productAndServiceQtyTotal',
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                  ),
                ))
            : pw.Container(),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '${productAndServiceTaxTotal.toStringAsFixed(2)} %',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xffEAEAEA),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${pdfModel.subTotalAmount.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
      ]),
      pw.Container(
        width: double.infinity,
        height: 2,
        color: const PdfColor.fromInt(0xffD8D8D8),
      ),
    ]);
  }

  ///Template 3

  static Future generate3rdDesignTemplate({
    required bool isPreview,
    required PdfModel pdfModel,
    required Uint8List background,
    required bool isInvoice,
  }) async {
    String currencySymbol = appController.currencySymbolOnly;
    final pdf = pw.Document();
    fonts = await getRegularFont();
    boldFont = await getBoldFont();
    final ByteData overdue = await rootBundle.load(Assets.images.overdue.path);
    final Uint8List overdueByteList = overdue.buffer.asUint8List();

    final ByteData logo = await rootBundle.load(Assets.images.logo2Png.path);
    final Uint8List logoByteList = logo.buffer.asUint8List();

    final ByteData qrImage;
    if (Platform.isAndroid) {
      qrImage = await rootBundle.load(Assets.images.mintPlaystoreQr.path);
    } else if (Platform.isIOS) {
      qrImage = await rootBundle.load(Assets.images.mintAppstoreQr.path);
    } else {
      qrImage = await rootBundle.load(Assets.images.qrImage.path);
    }
    final Uint8List qrImageByteList = qrImage.buffer.asUint8List();

    final ByteData bgImage =
        await rootBundle.load(Assets.images.background.path);
    final Uint8List bgByteList = bgImage.buffer.asUint8List();
    int? currentPage;

    dynamic signature;
    dynamic businessLogo;
    dynamic attachment;
    if (pdfModel.signatureImage != null) {
      if (pdfModel.signatureImage!.startsWith('https') ||
          pdfModel.signatureImage!.startsWith('http')) {
        signature = await generatePdfWithNetworkImage(pdfModel.signatureImage!);
      } else {
        final file = File(pdfModel.signatureImage!);
        if (await file.exists()) {
          final Uint8List fileBytes = await file.readAsBytes();
          signature = fileBytes;
        } else {
          signature = null;
        }
      }
    }

    if (pdfModel.billfrom.logo != null) {
      businessLogo = await generatePdfWithNetworkImage(pdfModel.billfrom.logo!);
    }

    pdf.addPage(
      pw.MultiPage(
        // pageFormat: PdfPageFormat.a4,

        maxPages: 1000,
        pageTheme: pw.PageTheme(
            margin: const pw.EdgeInsets.all(18),
            pageFormat: PdfPageFormat.a4,
            buildBackground: (context) {
              currentPage = context.pageNumber;
              return pw.Container(
                // color: const PdfColor.fromInt(0xffF3F3F3),
                color: const PdfColor.fromInt(0xffFFFFFF),
              );
            }),
        build: (ctx) => [
          pw.Padding(
            padding: const pw.EdgeInsets.all(0),
            child: header3rdTemplate(logoByteList, pdfModel, businessLogo),
          ),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? purchaseProductList3rd(pdfModel, currencySymbol)
              : productList3rd(pdfModel, currencySymbol),
          serviceList3rd(pdfModel, currencySymbol),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? purchaseSubTotalData3rd(pdfModel, currencySymbol)
              : subTotalData3rd(pdfModel, currencySymbol),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? totalForDeliveryNoteAndPurchaseGrey(pdfModel, currencySymbol)
              : totalAmount3rd(overdueByteList, pdfModel, currencySymbol),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox()
              : paymentInfo3rd(pdfModel),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox()
              : termCondition3rd(pdfModel, signature, qrImageByteList),
          (StorageService.getSubStatus() == true)
              ? pw.SizedBox.shrink()
              : pw.Spacer(),
          (StorageService.getSubStatus() == true)
              ? pw.SizedBox.shrink()
              : pw.UrlLink(
                  destination: Platform.isAndroid
                      ? 'https://play.google.com/store/apps/details?id=com.invoice.maker'
                      : 'https://apps.apple.com/in/app/mint-invoices-easy-invoice/id6670258701',
                  child: pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.SizedBox(
                          height: 28,
                          width: 28,
                          child: pw.Image(
                            pw.MemoryImage(
                              logoByteList,
                            ),
                            fit: pw.BoxFit.fill,
                          ),
                        ),
                        pw.SizedBox(width: 10),
                        pw.Text(
                          'Powered by Mint Invoice',
                          style: const pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 16,
                          ),
                        ),
                      ]))
        ],
      ),
    );
    return savePdf2(
        isPreview: isPreview,
        pdfName:
            // "${pdfModel.number.toLowerCase()}_${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
            "${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
        pdf: pdf);
    // await Printing.layoutPdf(
    //   onLayout: (PdfPageFormat format) async => pdf.save(),
    // );
  }

  static pw.Widget header3rdTemplate(
      Uint8List byteList, PdfModel pdfModel, businessLogo) {
    return pw.Column(children: [
      pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.SizedBox(
          height: 100,
          width: 100,
          child: pdfModel.billfrom.logo != null
              ? pw.Image(
                  pw.MemoryImage(
                    Uint8List.fromList(
                      img.encodeJpg(
                        businessLogo,
                      ),
                    ),
                  ),
                  fit: pw.BoxFit.fill,
                )
              : pw.Image(
                  pw.MemoryImage(
                    byteList,
                  ),
                  fit: pw.BoxFit.fill,
                ),
        ),
        pw.SizedBox(width: 6),
        pw.Expanded(
          child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                if (pdfModel.billfrom.name?.isNotEmpty ?? false)
                  pw.Text(
                    truncateTextNew(pdfModel.billfrom.name ?? '', 20),
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 13,
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                if (pdfModel.billfrom.address?.street?.isNotEmpty ?? false)
                  pw.Text(
                    pdfModel.billfrom.address?.street ?? '',
                    overflow: pw.TextOverflow.span,
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 10,
                    ),
                  ),
                if ((pdfModel.billfrom.address?.city?.isNotEmpty ?? false) ||
                    (pdfModel.billfrom.address?.state?.isNotEmpty ?? false))
                  pw.Text(
                    '${pdfModel.billfrom.address?.city ?? ''}, ${pdfModel.billfrom.address?.state ?? ''}',
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 10,
                    ),
                  ),
                if (pdfModel.billfrom.address?.postalCode?.isNotEmpty ?? false)
                  pw.Text(
                    pdfModel.billfrom.address?.postalCode ?? '',
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 10,
                    ),
                  ),
                if (pdfModel.billfrom.email?.isNotEmpty ?? false)
                  pw.Text(
                    pdfModel.billfrom.email ?? '',
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 10,
                    ),
                  ),
                if (pdfModel.billfrom.mobileNumber.toString().isNotEmpty)
                  pw.Text(
                    pdfModel.billfrom.mobileNumber?.toString() ?? '',
                    style: commonTextStyle(
                      color: PdfColors.black,
                      fontSize: 10,
                    ),
                  ),
              ]),
        ),
        pw.Spacer(),
        pdfModel.billType == 'Invoice'
            ? pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                    pw.Text(
                      'INVOICE',
                      style: commonTextStyle(
                              color: PdfColors.black,
                              fontSize: 13,
                              font: boldFont,
                              fontWeight: pw.FontWeight.bold)
                          .copyWith(
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.end,
                    ),
                    pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.end,
                        children: [
                          pw.Text(
                            'Invoice: ',
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold),
                          ),
                          pw.Text(
                            truncateText(
                              (pdfModel.number.length > 20
                                  ? '${pdfModel.number.substring(0, 20)}...'
                                  : pdfModel.number),
                            ),
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.grey,
                                fontWeight: pw.FontWeight.normal),
                          ),
                        ]),
                    pw.Row(children: [
                      pw.Text(
                        'Invoice date: ',
                        style: commonTextStyle(
                            fontSize: 10,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.bold),
                      ),
                      pw.Text(
                        Formater.formatDateToString(pdfModel.date),
                        style: commonTextStyle(
                            fontSize: 10,
                            color: PdfColors.grey,
                            fontWeight: pw.FontWeight.normal),
                        textAlign: TextAlign.end,
                      ),
                    ]),
                    pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.end,
                        children: [
                          pw.Text(
                            'Due Date: ',
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold),
                          ),
                          pw.Text(
                            Formater.formatDateToString(pdfModel.dueDate),
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.grey,
                                fontWeight: pw.FontWeight.normal),
                          ),
                        ]),
                  ])
            : pdfModel.billType == 'Estimate'
                ? pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                        pw.Text(
                          'ESTIMATE',
                          style: commonTextStyle(
                                  color: PdfColors.black,
                                  fontSize: 13,
                                  font: boldFont,
                                  fontWeight: pw.FontWeight.bold)
                              .copyWith(
                            letterSpacing: 1.2,
                          ),
                        ),
                        pw.Row(children: [
                          pw.Text(
                            'Estimate: ',
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold),
                          ),
                          pw.Text(
                            truncateText(pdfModel.number),
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.grey,
                                fontWeight: pw.FontWeight.normal),
                          ),
                        ]),
                        pw.Row(children: [
                          pw.Text(
                            'Estimate date: ',
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold),
                          ),
                          pw.Text(
                            Formater.formatDateToString(pdfModel.date),
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.grey,
                                fontWeight: pw.FontWeight.normal),
                          ),
                        ]),
                        pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.end,
                            children: [
                              pw.Text(
                                'Due Date: ',
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold),
                              ),
                              pw.Text(
                                Formater.formatDateToString(pdfModel.dueDate),
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.grey,
                                    fontWeight: pw.FontWeight.normal),
                              ),
                            ]),
                      ])
                : pdfModel.billType == 'Delivery Note'
                    ? pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                            pw.Text(
                              'DELIVERY NOTE',
                              style: commonTextStyle(
                                      color: PdfColors.black,
                                      fontSize: 13,
                                      font: boldFont,
                                      fontWeight: pw.FontWeight.bold)
                                  .copyWith(
                                letterSpacing: 1.2,
                              ),
                            ),
                            pw.Row(children: [
                              pw.Text(
                                'Delivery note: ',
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold),
                              ),
                              pw.Text(
                                truncateText(pdfModel.number),
                                // pdfModel.number,

                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.grey,
                                    fontWeight: pw.FontWeight.normal),
                              ),
                            ]),
                            pw.Row(children: [
                              pw.Text(
                                'Delivery note date: ',
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold),
                              ),
                              pw.Text(
                                Formater.formatDateToString(pdfModel.date),
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.grey,
                                    fontWeight: pw.FontWeight.normal),
                              ),
                            ]),
                            pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.end,
                                children: [
                                  pw.Text(
                                    'Delivery Date: ',
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                  pw.Text(
                                    Formater.formatDateToString(
                                        pdfModel.dueDate),
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ]),
                          ])
                    : pdfModel.billType == 'Purchase Order'
                        ? pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.end,
                            children: [
                                pw.Text(
                                  'PURCHASE ORDER',
                                  style: commonTextStyle(
                                          color: PdfColors.black,
                                          fontSize: 13,
                                          font: boldFont,
                                          fontWeight: pw.FontWeight.bold)
                                      .copyWith(
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                pw.Row(children: [
                                  pw.Text(
                                    'Order number: ',
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                  pw.Text(
                                    truncateText(pdfModel.number),
                                    // pdfModel.number,

                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ]),
                                pw.Row(children: [
                                  pw.Text(
                                    'Purchase order date: ',
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                  pw.Text(
                                    Formater.formatDateToString(pdfModel.date),
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ]),
                              ])
                        : pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.end,
                            children: [
                                pw.Text(
                                  'PURCHASE RETURN',
                                  style: commonTextStyle(
                                          color: PdfColors.black,
                                          fontSize: 13,
                                          font: boldFont,
                                          fontWeight: pw.FontWeight.bold)
                                      .copyWith(
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                pw.Row(children: [
                                  pw.Text(
                                    'Purchase return: ',
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                  pw.Text(
                                    truncateText(pdfModel.number),
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ]),
                                pw.Row(children: [
                                  pw.Text(
                                    'Purchase return date: ',
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                  pw.Text(
                                    Formater.formatDateToString(pdfModel.date),
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ]),
                              ]),
        pw.SizedBox(width: 20),
      ]),
      pw.SizedBox(height: 10),
      pw.Container(color: PdfColors.green, height: 2, width: double.infinity),
      pw.SizedBox(height: 18),
      pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.SizedBox(width: 14),
        pdfModel.billType == 'Purchase Order' ||
                pdfModel.billType == 'Purchase Return'
            ? pw.Expanded(
                child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (pdfModel.supplier?.name?.isNotEmpty ?? false)
                        pw.Text(
                          'Bill to:',
                          style: commonTextStyle(
                              fontSize: 15,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal),
                        ),
                      pw.SizedBox(height: 5),
                      if (pdfModel.supplier?.name?.isNotEmpty ?? false)
                        pw.Text(
                          truncateText(pdfModel.supplier?.name ?? ''),
                          textAlign: pw.TextAlign.left,
                          style: commonTextStyle(
                              fontSize: 10, fontWeight: pw.FontWeight.bold),
                        ),
                      if (pdfModel.supplier?.address != null &&
                          pdfModel.supplier?.address?.street != null)
                        pw.Text(
                          truncateText(
                            pdfModel.supplier?.address?.street ?? '',
                          ),
                          style: commonTextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal),
                        ),
                      if (pdfModel.supplier?.address != null &&
                              pdfModel.supplier?.address?.city != null ||
                          pdfModel.supplier?.address?.state != null)
                        pw.Text(
                          '${pdfModel.supplier?.address?.city ?? ''}, ${pdfModel.supplier?.address?.state ?? ''}',
                          textAlign: pw.TextAlign.right,
                          style: commonTextStyle(fontSize: 10),
                        ),
                      if (pdfModel.supplier?.address != null &&
                          pdfModel.supplier?.address?.country != null)
                        pw.Text(
                          pdfModel.supplier?.address?.country ?? '',
                          textAlign: pw.TextAlign.right,
                          style: commonTextStyle(fontSize: 10),
                        ),
                      if (pdfModel.supplier?.email != null &&
                          (pdfModel.supplier?.email?.isNotEmpty ?? false))
                        pw.Text(
                          truncateText(
                            pdfModel.supplier?.email ?? '',
                          ),
                          textAlign: pw.TextAlign.start,
                          style: commonTextStyle(fontSize: 10),
                        ),
                      if (pdfModel.supplier?.mobileNumber != null &&
                          (pdfModel.supplier?.mobileNumber?.isNotEmpty ??
                              false))
                        pw.Text(
                          pdfModel.supplier?.mobileNumber ?? '',
                          textAlign: pw.TextAlign.start,
                          style: commonTextStyle(fontSize: 10),
                        ),
                    ]),
              )
            : pw.Expanded(
                child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (pdfModel.billTo?.name?.isNotEmpty ?? false)
                        pw.Text(
                          'Bill to:',
                          style: pw.TextStyle(
                              fontSize: 15,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal),
                        ),
                      pw.SizedBox(height: 5),
                      if (pdfModel.billTo?.name?.isNotEmpty ?? false)
                        pw.Text(
                          truncateText(
                            pdfModel.billTo?.name ?? '',
                          ),
                          textAlign: pw.TextAlign.right,
                          style: pw.TextStyle(
                              fontSize: 10, fontWeight: pw.FontWeight.bold),
                        ),
                      if (pdfModel.billTo?.address != null &&
                          pdfModel.billTo?.address?.street != null)
                        pw.Text(
                          truncateText(
                            pdfModel.billTo?.address?.street ?? '',
                          ),
                          style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal),
                        ),
                      if (pdfModel.billTo?.address != null &&
                              pdfModel.billTo?.address?.city != null ||
                          pdfModel.billTo?.address?.state != null)
                        pw.Text(
                          truncateText(
                            '${pdfModel.billTo?.address?.city ?? ''}, ${pdfModel.billTo?.address?.state ?? ''}',
                          ),
                          textAlign: pw.TextAlign.right,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      if (pdfModel.billTo?.address != null &&
                          pdfModel.billTo?.address?.postalCode != null)
                        pw.Text(
                          truncateText(
                            pdfModel.billTo?.address?.postalCode ?? '',
                          ),
                          textAlign: pw.TextAlign.right,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      if (pdfModel.billTo?.address != null &&
                          pdfModel.billTo?.address?.country != null)
                        pw.Text(
                          pdfModel.billTo?.address?.country ?? '',
                          textAlign: pw.TextAlign.right,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      if (pdfModel.billTo?.email != null &&
                          (pdfModel.billTo?.email?.isNotEmpty ?? false))
                        pw.Text(
                          truncateText(
                            pdfModel.billTo?.email ?? '',
                          ),
                          textAlign: pw.TextAlign.start,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      if (pdfModel.billTo?.mobileNumber != null &&
                          (pdfModel.billTo?.mobileNumber?.isNotEmpty ?? false))
                        pw.Text(
                          pdfModel.billTo?.mobileNumber ?? '',
                          textAlign: pw.TextAlign.start,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                    ]),
              ),
        pw.SizedBox(width: 20),
        pw.Expanded(
          child: pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                      if (pdfModel.supplier?.address?.street != null ||
                          pdfModel.supplier?.address?.city != null ||
                          pdfModel.supplier?.address?.state != null ||
                          pdfModel.supplier?.address?.country != null)
                        pw.Text(
                          'Ship to',
                          textAlign: pw.TextAlign.start,
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.normal,
                              fontSize: 15,
                              color: PdfColors.black),
                        ),
                      if (pdfModel.supplier?.address?.street != null)
                        pw.SizedBox(height: 5),
                      pw.Text(
                        pdfModel.supplier?.address?.street ?? '',
                        textAlign: pw.TextAlign.start,
                        style: pw.TextStyle(
                          fontSize: 13,
                          fontWeight: pw.FontWeight.normal,
                        ),
                      ),
                      if (pdfModel.supplier?.address?.city != null ||
                          pdfModel.supplier?.address?.state != null)
                        pw.Text(
                          '${pdfModel.supplier?.address?.city ?? ''}, ${pdfModel.supplier?.address?.state ?? ''}',
                          style: const pw.TextStyle(fontSize: 13),
                          textAlign: pw.TextAlign.start,
                        ),
                      if (pdfModel.supplier?.address?.country != null)
                        pw.SizedBox(height: 5),
                      pw.Text(
                        pdfModel.supplier?.address?.country ?? '',
                        style: const pw.TextStyle(fontSize: 13),
                        textAlign: pw.TextAlign.start,
                      ),
                    ])
              : pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                      if (pdfModel.billTo?.address?.street != null ||
                          pdfModel.billTo?.address?.city != null ||
                          pdfModel.billTo?.address?.state != null ||
                          pdfModel.billTo?.address?.postalCode != null ||
                          pdfModel.billTo?.address?.country != null)
                        pw.Text(
                          'Ship to',
                          textAlign: pw.TextAlign.start,
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.normal,
                              fontSize: 15,
                              color: PdfColors.black),
                        ),
                      if (pdfModel.billTo?.address?.street != null)
                        pw.SizedBox(height: 5),
                      pw.Text(
                        pdfModel.billTo?.address?.street ?? '',
                        textAlign: pw.TextAlign.start,
                        style: pw.TextStyle(
                          fontSize: 13,
                          fontWeight: pw.FontWeight.normal,
                        ),
                      ),
                      if (pdfModel.billTo?.address?.city != null ||
                          pdfModel.billTo?.address?.state != null)
                        pw.Text(
                          '${pdfModel.billTo?.address?.city ?? ''}, ${pdfModel.billTo?.address?.state ?? ''}',
                          style: const pw.TextStyle(fontSize: 13),
                          textAlign: pw.TextAlign.start,
                        ),
                      if (pdfModel.billTo?.address?.country != null)
                        pw.SizedBox(height: 5),
                      pw.Text(
                        pdfModel.billTo?.address?.country ?? '',
                        style: const pw.TextStyle(fontSize: 13),
                        textAlign: pw.TextAlign.start,
                      ),
                    ]),
        ),
        pw.SizedBox(width: 20),
      ]),
      pw.SizedBox(height: 14),
      pw.Row(
        children: [
          pw.Container(
            height: Get.height * 0.009 * PdfPageFormat.mm,
            width: 50,
            decoration: const pw.BoxDecoration(
              color: PdfColors.green,
            ),
            child: pw.Center(
              child: pw.Text(
                'Sr.No',
                style: commonTextStyle(
                  fontSize: 11,
                  color: PdfColors.white,
                  fontWeight: pw.FontWeight.bold,
                  font: boldFont,
                ),
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Container(
                height: Get.height * 0.009 * PdfPageFormat.mm,
                width: 140,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.green,
                ),
                child: pw.Center(
                  child: pw.Text(
                    'Product Name',
                    style: commonTextStyle(
                      fontSize: 11,
                      color: PdfColors.white,
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                )),
          ),
          pw.Container(
              height: Get.height * 0.009 * PdfPageFormat.mm,
              width: 75,
              color: PdfColors.green,
              child: pw.Center(
                child: pw.Text(
                  'Rate/Unit',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.white,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pw.Container(
              height: Get.height * 0.009 * PdfPageFormat.mm,
              width: 75,
              color: PdfColors.green,
              child: pw.Center(
                child: pw.Text(
                  'Discount',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.white,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pdfModel.isQtyColumn == true
              ? pw.Container(
                  height: Get.height * 0.009 * PdfPageFormat.mm,
                  width: 50,
                  color: PdfColors.green,
                  child: pw.Center(
                    child: pw.Text(
                      'Qty.',
                      style: commonTextStyle(
                        fontSize: 11,
                        color: PdfColors.white,
                        fontWeight: pw.FontWeight.bold,
                        font: boldFont,
                      ),
                    ),
                  ))
              : pw.Container(),
          pw.Container(
              height: Get.height * 0.009 * PdfPageFormat.mm,
              width: 75,
              color: PdfColors.green,
              child: pw.Center(
                child: pw.Text(
                  'Tax',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.white,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pw.Container(
              height: Get.height * 0.009 * PdfPageFormat.mm,
              width: 75,
              color: PdfColors.green,
              child: pw.Center(
                child: pw.Text(
                  'Amount',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.white,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
        ],
      ),
    ]);
  }

  static pw.Widget productList3rd(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.separated(
        separatorBuilder: (context, index) => pw.Container(
            height: 1, color: PdfColors.black, width: double.infinity),
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          Product item = pdfModel.items[i];

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseBasePrice != null) {
              price = item.purchaseBasePrice ?? 0;
            } else {
              price = item.basePrice ?? 0;
            }
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;
          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

// Apply Tax First
          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
              for (var tax in item.purchaseTax!) {
                taxInPercent += (tax.value ?? 0.0);
                taxInAmount += (totalPrice * (tax.value! / 100));
              }
            }
          } else {
            if (item.taxes != null && item.taxes!.isNotEmpty) {
              for (var tax in item.taxes!) {
                taxInPercent += (tax.value ?? 0.0);
                taxInAmount += (totalPrice * (tax.value! / 100));
              }
            }
          }

// Add tax to totalPrice
          totalPrice += taxInAmount;

// Apply Discount After Tax
          if (pdfModel.billType != 'Purchase Return' &&
              pdfModel.billType != 'Purchase Order') {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
            } else {
              discountInAmount = (item.discount?.discountAmount ?? 0) *
                  (item.selectedQuantity ?? 0);
            }
            totalPrice -= discountInAmount;
          }

          log('Final Selling Price (Including Tax - Discount) :- $totalPrice');

          subTotal = subTotal + totalPrice;
          int dataIndex = i + 1;
          return pw.Column(children: [
            pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
              pw.Container(
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 50,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      dataIndex.toString(),
                      style: commonTextStyle(
                        fontSize: 10,
                        color: const PdfColor.fromInt(0xff333333),
                      ),
                    ),
                  )),
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.only(left: 15),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 140,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.center,
                    children: [
                      pw.Text(truncateTextNew(item.title ?? '', 24),
                          style: commonTextStyle(
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          maxLines: 1,
                          overflow: pw.TextOverflow.span),
                      item.description != null && item.description != ''
                          ? pw.SizedBox(height: 4)
                          : pw.Container(),
                      item.description != null && item.description != ''
                          ? pw.Text(truncateTextNew(item.description ?? '', 25),
                              style: commonTextStyle(
                                fontSize: 10,
                                color: const PdfColor.fromInt(0xff828C96),
                              ),
                              maxLines: 1,
                              overflow: pw.TextOverflow.span)
                          : pw.SizedBox(),
                    ],
                  ),
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              "$currencySymbol ${item.basePrice?.toString() ?? '0.0'}",
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              (item.discount?.type == 'percentage')
                                  ? '${item.discount!.value!.toStringAsFixed(2)}%'
                                  : '$currencySymbol ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pdfModel.isQtyColumn == true
                  ? pw.Container(
                      height: Get.height * 0.02 * PdfPageFormat.mm,
                      width: 50,
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.white,
                      ),
                      child: pw.Center(
                        child: pw.Text(
                          item.selectedQuantity?.toString() ?? '0',
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                        ),
                      ))
                  : pw.SizedBox(),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '${taxInPercent.toStringAsFixed(2)}%', 15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
            ]),
            i == pdfModel.items.length - 1
                ? pw.Container(
                    color: PdfColors.black, height: 1, width: double.infinity)
                : pw.Container(),
          ]);
        },
        itemCount: pdfModel.items.length);
  }

  static pw.Widget serviceList3rd(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.separated(
        separatorBuilder: (context, index) => pw.Container(
            height: 1, color: PdfColors.black, width: double.infinity),
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          ServiceData? item = pdfModel.services?[i]; // The item itself

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item?.purchaseBasePrice != null) {
              price = item?.purchaseBasePrice ?? 0;
            } else {
              price = item?.basePrice ?? 0;
            }
          } else {
            price = item?.basePrice ?? 0;
          }

          num totalPrice = (item?.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          if (item?.discount?.type == 'percentage') {
            discountInAmount =
                totalPrice * ((item?.discount?.value ?? 0) / 100);
            totalPrice = totalPrice - discountInAmount;
          } else {
            discountInAmount = item?.discount?.discountAmount ?? 0;
            totalPrice =
                totalPrice - (discountInAmount * (item?.selectedQuantity ?? 0));
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item?.taxes != null && (item?.taxes?.isNotEmpty ?? false)) {
            for (int i = 0; i < item!.taxes!.length; i++) {
              taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
              taxInAmount =
                  taxInAmount + (totalPrice * (item.taxes![i].value! / 100));
            }
            totalPrice = totalPrice + taxInAmount;

            // taxInAmount = totalPrice * (item.taxes!.last.value! / 100);
            // totalPrice = totalPrice + taxInAmount;
          } else {
            taxInAmount = 0.0;
            totalPrice = totalPrice + taxInAmount;
          }

          subTotal = subTotal + totalPrice;

          return pw.Column(children: [
            pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
              pw.Container(
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 50,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      (pdfModel.items.length + i + 1).toString(),
                      style: commonTextStyle(
                        fontSize: 10,
                        color: const PdfColor.fromInt(0xff333333),
                      ),
                    ),
                  )),
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.only(left: 15),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 140,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.center,
                    children: [
                      pw.Text(truncateTextNew(item?.title ?? '', 25),
                          style: commonTextStyle(
                            fontSize: 10,
                            font: boldFont,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          maxLines: 1,
                          overflow: pw.TextOverflow.span),
                      item?.description != null && item?.description != ''
                          ? pw.SizedBox(height: 4)
                          : pw.Container(),
                      item?.description != null && item?.description != ''
                          ? pw.Text(item?.description ?? '',
                              style: commonTextStyle(
                                fontSize: 10,
                                color: const PdfColor.fromInt(0xff828C96),
                              ),
                              maxLines: 1,
                              overflow: pw.TextOverflow.span)
                          : pw.Container(),
                    ],
                  ),
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              "$currencySymbol ${item?.basePrice?.toString() ?? '0.0'}",
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              (item?.discount?.type == 'percentage')
                                  ? '${item?.discount!.value!.toStringAsFixed(2)}%'
                                  : '$currencySymbol ${item?.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pdfModel.isQtyColumn == true
                  ? pw.Container(
                      height: Get.height * 0.02 * PdfPageFormat.mm,
                      width: 50,
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.white,
                      ),
                      child: pw.Center(
                        child: pw.Text(
                          item?.selectedQuantity?.toString() ?? '0',
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                        ),
                      ))
                  : pw.Container(),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '${taxInPercent.toStringAsFixed(2)}%', 15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
            ]),
            i == pdfModel.items.length - 1
                ? pw.Container(
                    color: PdfColors.black, height: 1, width: double.infinity)
                : pw.Container(),
          ]);
        },
        itemCount: pdfModel.services?.length ?? 0);
  }

  static pw.Widget subTotalData3rd(PdfModel pdfModel, currencySymbol) {
    num productAndServiceTotal = 0.0;
    num productAndServiceDiscountTotal = 0.0;
    num productAndServiceQtyTotal = 0;
    num productAndServiceTaxTotal = 0.0;

    for (int i = 0; i < pdfModel.items.length; i++) {
      productAndServiceTotal += pdfModel.items[i].basePrice ?? 0;
      productAndServiceDiscountTotal +=
          pdfModel.items[i].discount?.discountAmount ?? 0;
      productAndServiceQtyTotal += pdfModel.items[i].selectedQuantity ?? 0;

      if (pdfModel.items[i].taxes != null) {
        for (int j = 0; j < pdfModel.items[i].taxes!.length; j++) {
          productAndServiceTaxTotal += pdfModel.items[i].taxes![j].value ?? 0;
        }
      }
    }

    if (pdfModel.services != null) {
      for (int i = 0; i < pdfModel.services!.length; i++) {
        productAndServiceTotal += pdfModel.services![i].basePrice ?? 0;
        productAndServiceDiscountTotal +=
            pdfModel.services![i].discount?.discountAmount ?? 0;
        productAndServiceQtyTotal +=
            pdfModel.services![i].selectedQuantity ?? 0;
        if (pdfModel.services![i].taxes != null) {
          for (int j = 0; j < pdfModel.services![i].taxes!.length; j++) {
            productAndServiceTaxTotal +=
                pdfModel.services![i].taxes![j].value ?? 0;
          }
        }
      }
    }

    return pw.Column(children: [
      pw.Container(height: 0.5, color: PdfColors.black, width: double.infinity),
      pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            height: Get.height * 0.012 * PdfPageFormat.mm,
            padding: const pw.EdgeInsets.only(left: 15),
            width: 190,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Sub-total Amount',
                  style: commonTextStyle(
                    fontSize: 10,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                )
              ],
            ),
          ),
        ),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${productAndServiceTotal.toStringAsFixed(2)}',
                      15),
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2,
                ),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${productAndServiceDiscountTotal.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pdfModel.isQtyColumn == true
            ? pw.Container(
                height: Get.height * 0.012 * PdfPageFormat.mm,
                width: 50,
                decoration: const pw.BoxDecoration(),
                child: pw.Center(
                  child: pw.Text(
                    '$productAndServiceQtyTotal',
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                  ),
                ))
            : pw.Container(),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '${productAndServiceTaxTotal.toStringAsFixed(2)}%', 15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: const pw.BoxDecoration(),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${pdfModel.subTotalAmount.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
      ]),
    ]);
  }

  static pw.Widget totalAmount3rd(
      Uint8List byteList, PdfModel pdfModel, currencySymbol) {
    num finalDiscount = 0.0;
    num totalAmount = 0.0;
    if (pdfModel.fromLiveSetting == true) {
      finalDiscount = pdfModel.discountAmount;
      totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                  pdfModel.discountAmount) +
              getTax(pdfModel: pdfModel)) +
          pdfModel.totalChargeAmount;
    } else {
      finalDiscount = getDiscount(pdfModel: pdfModel);
      totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                  getDiscount(pdfModel: pdfModel)) +
              getTax(pdfModel: pdfModel)) +
          pdfModel.totalChargeAmount;
    }

    double dueAmount = totalAmount - pdfModel.paidAmount;
    return pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
      pw.Expanded(
        child: pw.Container(
          width: 540,
          decoration: const pw.BoxDecoration(
            color: PdfColors.white,
          ),
          child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.end,
              children: [
                pw.Stack(children: [
                  // pw.Container(
                  //     width: 180,
                  //     height: 130,
                  //     padding: const pw.EdgeInsets.only(top: 35),
                  //     child: pw.Center(
                  //       child: pw.Image(
                  //         pw.MemoryImage(byteList),
                  //       ),
                  //     )),
                  pw.Container(
                      padding: const pw.EdgeInsets.only(right: 15, top: 15),
                      width: 300,
                      child: pw.Column(children: [
                        pw.Row(children: [
                          pw.Text('Estimated Discount',
                              style: commonTextStyle(
                                fontSize: 12,
                              )),
                          // pdfModel.discountSubType == 'percentage'
                          //     ? pw.Text(
                          //         '(${pdfModel.discountAmount.toString()}%)',
                          //         style: commonTextStyle(
                          //           fontSize: 12,
                          //         ))
                          //     : pw.SizedBox(),
                          pw.Spacer(),
                          pw.SizedBox(
                            width: 100,
                            child: pw.Text(
                                truncateTextNew(
                                    '- $currencySymbol ${finalDiscount.toStringAsFixed(2)}',
                                    15),
                                style: commonTextStyle(
                                  fontSize: 12,
                                ),
                                textAlign: pw.TextAlign.end,
                                maxLines: 2),
                          ),
                        ]),

                        pw.ListView.builder(
                            itemBuilder: (context, index) {
                              num perticularTax = 0;

                              perticularTax =
                                  (pdfModel.subTotalAmount - finalDiscount) *
                                      (pdfModel.alloverTaxList?[index].value ??
                                          0.0) /
                                      100;

                              return pw.Row(children: [
                                pw.Text(
                                    '${pdfModel.alloverTaxList?[index].label ?? ''} (${pdfModel.alloverTaxList?[index].value ?? '0'}%)',
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    )),
                                pw.Spacer(),
                                // pw.SizedBox(
                                //   width: 75,
                                //   child: pw.Text(
                                //       truncateTextNew(
                                //           '+ $currencySymbol ${pdfModel.alloverTaxList?[index].taxAmount?.toStringAsFixed(2)??'0'}',
                                //           15),
                                //       style: commonTextStyle(
                                //         fontSize: 12,
                                //       ),
                                //       textAlign: pw.TextAlign.end,
                                //       maxLines: 2),
                                // ),
                                pw.SizedBox(
                                  width: 150,
                                  child: pw.Text(
                                      pdfModel.alloverTaxList?[index]
                                                  .taxDeduction ==
                                              0
                                          ? truncateTextNew(
                                              '+ $currencySymbol ${perticularTax.toStringAsFixed(2)}',
                                              15)
                                          : truncateTextNew(
                                              '- $currencySymbol ${perticularTax.toStringAsFixed(2)}',
                                              15),
                                      style: commonTextStyle(
                                        fontSize: 12,
                                      ),
                                      textAlign: pw.TextAlign.end,
                                      maxLines: 2),
                                ),
                              ]);
                            },
                            itemCount: pdfModel.alloverTaxList?.length ?? 0),

                        // pw.Row(children: [
                        //   pw.Text('Tax',
                        //       style: commonTextStyle(
                        //         fontSize: 12,
                        //       )),
                        //   pw.Spacer(),
                        //   pw.SizedBox(
                        //     width: 75,
                        //     child: pw.Text(
                        //         truncateTextNew(
                        //             '$currencySymbol ${getTax(
                        //                 pdfModel: pdfModel)
                        //                 .toStringAsFixed(2)}',
                        //             15),
                        //         style: commonTextStyle(
                        //           fontSize: 12,
                        //         ),
                        //         textAlign: pw.TextAlign.end,
                        //         maxLines: 2),
                        //   ),
                        // ]),
                        pw.Row(children: [
                          pw.Text('Shipping Charge',
                              style: commonTextStyle(
                                fontSize: 12,
                              )),
                          pw.Spacer(),
                          pw.SizedBox(
                            width: 150,
                            child: pw.Text(
                                truncateTextNew(
                                    '+ $currencySymbol ${pdfModel.totalChargeAmount.toStringAsFixed(2)}',
                                    15),
                                style: commonTextStyle(
                                  fontSize: 12,
                                ),
                                textAlign: pw.TextAlign.end,
                                maxLines: 2),
                          ),
                        ]),
                        pdfModel.billType == 'Invoice'
                            ? pw.Row(children: [
                                pw.Text('Received Amount',
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    )),
                                pw.Spacer(),
                                pw.SizedBox(
                                  width: 150,
                                  child: pw.Text(
                                      truncateTextNew(
                                          '- $currencySymbol ${pdfModel.paidAmount.toStringAsFixed(2)}',
                                          15),
                                      style: commonTextStyle(
                                        fontSize: 12,
                                      ),
                                      textAlign: pw.TextAlign.end,
                                      maxLines: 2),
                                ),
                              ])
                            : pw.SizedBox(),
                        pw.Row(children: [
                          pw.Text('Due Amount',
                              style: commonTextStyle(
                                fontSize: 12,
                              )),
                          pw.Spacer(),
                          pw.SizedBox(
                            width: 150,
                            child: pdfModel.billType == 'Invoice'
                                ? pw.Text(
                                    truncateTextNew(
                                        '$currencySymbol ${dueAmount.toStringAsFixed(2)}',
                                        15),
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    ),
                                    textAlign: pw.TextAlign.end,
                                    maxLines: 2)
                                : pw.Text(
                                    truncateTextNew(
                                        '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                        15),
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    ),
                                    textAlign: pw.TextAlign.end,
                                    maxLines: 2),
                          ),
                        ]),
                        pw.Divider(
                          color: PdfColors.grey,
                        ),
                        pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text('Total',
                                    style: commonTextStyle(
                                      fontSize: 16,
                                      color: PdfColors.black,
                                      fontWeight: pw.FontWeight.bold,
                                      font: boldFont,
                                    )),
                              ],
                            ),
                            pw.Spacer(),
                            pw.SizedBox(
                              width: 150,
                              child: pw.Text(
                                  truncateTextNew(
                                      '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                      15),
                                  style: commonTextStyle(
                                    fontSize: 16,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                                    font: boldFont,
                                  ),
                                  textAlign: pw.TextAlign.end,
                                  maxLines: 2),
                            ),
                          ],
                        ),
                        pw.SizedBox(
                          height: 15,
                        ),
                      ]))
                ]),
              ]),
        ),
      ),
    ]);
  }

  static pw.Widget paymentInfo3rd(PdfModel pdfModel) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(vertical: 9),
      width: double.infinity,
      decoration: const pw.BoxDecoration(
        color: PdfColors.white,
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: double.infinity,
            height: 2,
            color: const PdfColor.fromInt(0xffC8E6CA),
          ),

          (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
              ? pw.SizedBox(
                  height: 10,
                )
              : pw.SizedBox(),
          (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
              ? pw.Text(
                  'Payment Info',
                  style: commonTextStyle(
                      color: PdfColors.black,
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                      fontSize: 12),
                )
              : pw.SizedBox(),
          (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
              ? pw.SizedBox(
                  height: 15,
                )
              : pw.SizedBox(),
          pw.Wrap(
            spacing: 10, // Space between columns
            runSpacing: 15, // Space between rows
            children: List.generate(
              pdfModel.allPaymentMethods?.length ?? 0,
              (index) {
                return pw.SizedBox(
                  width: 170,
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        if (pdfModel.allPaymentMethods?[index].bankName != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 50,
                                  child: pw.Text(
                                    'Bank: ',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(
                                        fontSize: 10, color: PdfColors.grey),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .bankName ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ),
                              ]),
                        if (pdfModel
                                .allPaymentMethods?[index].accountHolderName !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 50,
                                  child: pw.Text(
                                    'Holder : ',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(
                                        fontSize: 10, color: PdfColors.grey),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .accountHolderName ??
                                          '',
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.black,
                                          fontWeight: pw.FontWeight.bold),
                                      overflow: pw.TextOverflow.span),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].accountNumber !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 50,
                                  child: pw.Text(
                                    'Account: ',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(
                                        fontSize: 10, color: PdfColors.grey),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .accountNumber ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].branchName !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 50,
                                  child: pw.Text(
                                    'Branch : ',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(
                                        fontSize: 10, color: PdfColors.grey),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .branchName ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].chequeId != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 50,
                                  child: pw.Text(
                                    'Check id: ',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(
                                        fontSize: 10, color: PdfColors.grey),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .chequeId ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].paypalId != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 50,
                                  child: pw.Text(
                                    'Paypal id: ',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(
                                        fontSize: 10, color: PdfColors.grey),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .paypalId ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].ifscCode != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 50,
                                  child: pw.Text(
                                    'IFSC: ',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(
                                        fontSize: 10, color: PdfColors.grey),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .ifscCode ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].address != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 50,
                                  child: pw.Text(
                                    'Address:',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(
                                        fontSize: 10, color: PdfColors.grey),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .address ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold),
                                    overflow: pw.TextOverflow.span,
                                  ),
                                ),
                              ]),
                      ]),
                );
              },
            ),
          ),
          // (pdfModel.allPaymentMethods?.isNotEmpty ?? false)?    pw.SizedBox(height: 10,) : pw.SizedBox(),
          // (pdfModel.allPaymentMethods?.isNotEmpty ?? false)  ?  pw.Container(
          //   width: double.infinity,
          //   height: 2,
          //   color: const PdfColor.fromInt(0xffC8E6CA),): pw.Container(),
        ],
      ),
    );
  }

  static pw.Widget termCondition3rd(
      PdfModel pdfModel, signature, Uint8List qrImageByteList) {
    return pw.Container(
      width: double.infinity,
      child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          if (pdfModel.note != null && pdfModel.note!.isNotEmpty)
            pw.Align(
              alignment: pw.Alignment.centerLeft,
              child: pw.Text(
                'Notes:',
                textAlign: pw.TextAlign.right,
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
          pw.SizedBox(height: 2),
          if (pdfModel.note != null && pdfModel.note!.isNotEmpty)
            pw.Align(
              alignment: pw.Alignment.centerLeft,
              child: pw.Text(
                pdfModel.note ?? '',
                textAlign: pw.TextAlign.right,
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.normal,
                ),
              ),
            ),
          pw.SizedBox(height: 5),
          pw.Align(
            alignment: pw.Alignment.centerLeft,
            child: pw.Text(
              'Terms & Condition:',
              textAlign: pw.TextAlign.right,
              style: pw.TextStyle(
                fontSize: 11,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
          pw.SizedBox(height: 2),
          pw.Align(
            alignment: pw.Alignment.centerLeft,
            child: pw.Text(
              '1. Bills should be pay within 30 days',
              textAlign: pw.TextAlign.right,
              style: pw.TextStyle(
                fontSize: 10,
                fontWeight: pw.FontWeight.normal,
              ),
            ),
          ),
          pw.SizedBox(height: 2),
          pw.Align(
            alignment: pw.Alignment.centerLeft,
            child: pw.Text(
              '2. no exchange policy',
              textAlign: pw.TextAlign.right,
              style: pw.TextStyle(
                fontSize: 10,
                fontWeight: pw.FontWeight.normal,
              ),
            ),
          ),
        ]),
        pw.SizedBox(width: 20),
        pw.Column(children: [
          pw.Text(
            'Pay Using UPI:',
            textAlign: pw.TextAlign.right,
            style: pw.TextStyle(
              fontSize: 11,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.Image(
              pw.MemoryImage(
                qrImageByteList,
              ),
              fit: pw.BoxFit.cover,
              height: 100,
              width: 100),
        ]),
        pw.Spacer(),
        if (signature != null)
          pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.center,
              children: [
                (pdfModel.signatureImage!.startsWith('https') ||
                        pdfModel.signatureImage!.startsWith('http'))
                    ? pw.SizedBox(
                        height: 70,
                        width: 100,
                        child: pw.Image(
                          pw.MemoryImage(
                            Uint8List.fromList(img.encodeJpg(signature)),
                          ),
                          fit: pw.BoxFit.contain,
                        ),
                      )
                    : pw.SizedBox(
                        height: 70,
                        width: 100,
                        child: pw.Image(
                          pw.MemoryImage(signature),
                          fit: pw.BoxFit.contain,
                        ),
                      ),
                pw.Text(
                  'AUTHORISED SIGNATORY FOR',
                  textAlign: pw.TextAlign.end,
                  style: pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.black,
                      fontWeight: pw.FontWeight.bold),
                  overflow: pw.TextOverflow.span,
                ),
                pw.Text(
                  pdfModel.billfrom.name ?? '',
                  textAlign: pw.TextAlign.end,
                  style: pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey,
                      fontWeight: pw.FontWeight.normal),
                  overflow: pw.TextOverflow.span,
                ),
              ])
      ]),
    );
  }

  static pw.Widget purchaseProductList3rd(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.separated(
        separatorBuilder: (context, index) => pw.Container(
            height: 1, color: PdfColors.black, width: double.infinity),
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          Product item = pdfModel.items[i];

          num price = 0.0;

          if (item.purchaseBasePrice != null) {
            price = item.purchaseBasePrice ?? 0;
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          // if (item.purchaseBasePrice  == item.basePrice && (item.purchaseTax == item.taxes)) {
          if (item.sellingPrice == item.purchasePrice) {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
              totalPrice = totalPrice - discountInAmount;
            } else {
              discountInAmount = item.discount?.discountAmount ?? 0;
              totalPrice = totalPrice - discountInAmount;
            }
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
            for (int i = 0; i < item.purchaseTax!.length; i++) {
              taxInPercent = taxInPercent + (item.purchaseTax![i].value ?? 0.0);
              taxInAmount = taxInAmount +
                  (totalPrice * (item.purchaseTax![i].value! / 100));
            }

            totalPrice = totalPrice + taxInAmount;
          } else {
            if (item.sellingPrice == item.purchasePrice) {
              if (item.taxes != null) {
                for (int i = 0; i < item.taxes!.length; i++) {
                  taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
                  taxInAmount = taxInAmount +
                      (totalPrice * (item.taxes![i].value! / 100));
                }
                totalPrice = totalPrice + taxInAmount;
              }
            }
          }

          subTotal = subTotal + totalPrice;
          int dataIndex = i + 1;
          return pw.Column(children: [
            pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
              pw.Container(
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 50,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      dataIndex.toString(),
                      style: commonTextStyle(
                        fontSize: 10,
                        color: const PdfColor.fromInt(0xff333333),
                      ),
                    ),
                  )),
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.only(left: 15),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 140,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.Text(truncateTextNew(item.title ?? '', 24),
                          style: commonTextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: FontWeight.bold,
                              font: boldFont),
                          maxLines: 1,
                          overflow: pw.TextOverflow.span),
                      pw.Text(truncateTextNew(item.description ?? '', 25),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff828C96),
                          ),
                          maxLines: 1,
                          overflow: pw.TextOverflow.span),
                    ],
                  ),
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child:
                          pw.Text(truncateTextNew('$currencySymbol $price', 15),
                              style: commonTextStyle(
                                fontSize: 10,
                                color: const PdfColor.fromInt(0xff333333),
                              ),
                              textAlign: pw.TextAlign.center,
                              maxLines: 2),
                    ),
                  )),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          (item.sellingPrice == item.purchasePrice
                              // (item.purchaseBasePrice == item.basePrice )

                              /*&& (item.purchaseTax == null || item.purchaseTax!.isEmpty)*/)
                              ? truncateTextNew(
                                  (item.discount?.type == 'percentage')
                                      ? '${item.discount!.value!.toStringAsFixed(2)}%'
                                      : '$currencySymbol ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                                  15)
                              : '-',
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pdfModel.isQtyColumn == true
                  ? pw.Container(
                      height: Get.height * 0.02 * PdfPageFormat.mm,
                      width: 50,
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.white,
                      ),
                      child: pw.Center(
                        child: pw.Text(
                          item.selectedQuantity?.toString() ?? '0',
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                        ),
                      ))
                  : pw.Container(),
              pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.02 * PdfPageFormat.mm,
                width: 75,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                  children: [
                    pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '${taxInPercent.toStringAsFixed(2)}%', 15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  ],
                ),
              ),
              pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.02 * PdfPageFormat.mm,
                  width: 75,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.SizedBox(
                      width: 65,
                      child: pw.Text(
                          truncateTextNew(
                              '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                              15),
                          style: commonTextStyle(
                            fontSize: 10,
                            color: const PdfColor.fromInt(0xff333333),
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2),
                    ),
                  )),
            ]),
            i == pdfModel.items.length - 1
                ? pw.Container(
                    height: 1, color: PdfColors.black, width: double.infinity)
                : pw.Container(),
          ]);
        },
        itemCount: pdfModel.items.length);
  }

  static pw.Widget purchaseSubTotalData3rd(PdfModel pdfModel, currencySymbol) {
    num productTotal = 0.0;
    num productAndServiceDiscountTotal = 0.0;
    num productAndServiceQtyTotal = 0;
    num productAndServiceTaxTotal = 0.0;

    for (int i = 0; i < pdfModel.items.length; i++) {
      num price = 0.0;

      if (pdfModel.items[i].purchaseBasePrice != null) {
        price = pdfModel.items[i].purchaseBasePrice ?? 0;
      } else {
        price = pdfModel.items[i].basePrice ?? 0;
      }

      productTotal += price;

      if (pdfModel.items[i].purchaseBasePrice == pdfModel.items[i].basePrice) {
        if (pdfModel.items[i].discount?.type == 'percentage') {
          productAndServiceDiscountTotal = productAndServiceDiscountTotal +
              (price * (pdfModel.items[i].discount!.value! / 100));
        } else {
          productAndServiceDiscountTotal = productAndServiceDiscountTotal +
              (pdfModel.items[i].discount?.discountAmount ?? 0);
        }
      }

      productAndServiceQtyTotal += pdfModel.items[i].selectedQuantity ?? 0;

      if (pdfModel.items[i].purchaseTax != null &&
          pdfModel.items[i].purchaseTax!.isNotEmpty) {
        for (int k = 0; k < pdfModel.items[i].purchaseTax!.length; k++) {
          productAndServiceTaxTotal = productAndServiceTaxTotal +
              (pdfModel.items[i].purchaseTax![k].value ?? 0.0);
        }
      } else {
        if (pdfModel.items[i].taxes != null) {
          for (int k = 0; k < pdfModel.items[i].taxes!.length; k++) {
            productAndServiceTaxTotal = productAndServiceTaxTotal +
                (pdfModel.items[i].taxes![k].value ?? 0.0);
          }
        }
      }
    }

    return pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
      pw.Expanded(
        child: pw.Container(
          height: Get.height * 0.012 * PdfPageFormat.mm,
          padding: const pw.EdgeInsets.only(left: 15),
          width: 190,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(
                'Sub-total Amount',
                style: commonTextStyle(
                  fontSize: 10,
                  color: const PdfColor.fromInt(0xff333333),
                  fontWeight: pw.FontWeight.normal,
                  font: boldFont,
                ),
              )
            ],
          ),
        ),
      ),
      pw.Container(
          padding: const pw.EdgeInsets.only(left: 12, right: 12),
          height: Get.height * 0.012 * PdfPageFormat.mm,
          width: 75,
          child: pw.Center(
            child: pw.SizedBox(
              width: 65,
              child: pw.Text(
                truncateTextNew(
                    '$currencySymbol ${productTotal.toStringAsFixed(2)}',
                    15), //janki
                style: commonTextStyle(
                  fontSize: 8,
                  color: const PdfColor.fromInt(0xff333333),
                  fontWeight: pw.FontWeight.normal,
                  font: boldFont,
                ),
                textAlign: pw.TextAlign.center,
                maxLines: 2,
              ),
            ),
          )),
      pw.Container(
          padding: const pw.EdgeInsets.only(left: 12, right: 12),
          height: Get.height * 0.012 * PdfPageFormat.mm,
          width: 75,
          child: pw.Center(
            child: pw.SizedBox(
              width: 65,
              child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${productAndServiceDiscountTotal.toStringAsFixed(2)}',
                      15),
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2),
            ),
          )),
      pdfModel.isQtyColumn == true
          ? pw.Container(
              height: Get.height * 0.012 * PdfPageFormat.mm,
              width: 50,
              child: pw.Center(
                child: pw.Text(
                  '$productAndServiceQtyTotal',
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                ),
              ))
          : pw.Container(),
      pw.Container(
          padding: const pw.EdgeInsets.only(left: 12, right: 12),
          height: Get.height * 0.012 * PdfPageFormat.mm,
          width: 75,
          child: pw.Center(
            child: pw.SizedBox(
              width: 65,
              child: pw.Text(
                  truncateTextNew(
                      '${productAndServiceTaxTotal.toStringAsFixed(2)} %', 15),
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2),
            ),
          )),
      pw.Container(
          padding: const pw.EdgeInsets.only(left: 12, right: 12),
          height: Get.height * 0.012 * PdfPageFormat.mm,
          width: 75,
          child: pw.Center(
            child: pw.SizedBox(
              width: 65,
              child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${pdfModel.subTotalAmount.toStringAsFixed(2)}',
                      15),
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2),
            ),
          )),
    ]);
  }

  /// Template 4

  static Future generate4thDesignTemplate({
    required bool isPreview,
    required PdfModel pdfModel,
    required Uint8List background,
    required bool isInvoice,
  }) async {
    String currencySymbol = appController.currencySymbolOnly;
    final pdf = pw.Document();
    fonts = await getRegularFont();
    boldFont = await getBoldFont();
    final ByteData overdue = await rootBundle.load(Assets.images.overdue.path);
    final Uint8List overdueByteList = overdue.buffer.asUint8List();

    final ByteData logo = await rootBundle.load(Assets.images.logo2Png.path);
    final Uint8List logoByteList = logo.buffer.asUint8List();

    final ByteData qrImage;
    if (Platform.isAndroid) {
      qrImage = await rootBundle.load(Assets.images.mintPlaystoreQr.path);
    } else if (Platform.isIOS) {
      qrImage = await rootBundle.load(Assets.images.mintAppstoreQr.path);
    } else {
      qrImage = await rootBundle.load(Assets.images.qrImage.path);
    }
    final Uint8List qrImageByteList = qrImage.buffer.asUint8List();

    final ByteData bgImage =
        await rootBundle.load(Assets.images.background.path);
    final Uint8List bgByteList = bgImage.buffer.asUint8List();
    int? currentPage;

    dynamic signature;
    dynamic businessLogo;
    dynamic attachment;
    if (pdfModel.signatureImage != null) {
      if (pdfModel.signatureImage!.startsWith('https') ||
          pdfModel.signatureImage!.startsWith('http')) {
        signature = await generatePdfWithNetworkImage(pdfModel.signatureImage!);
      } else {
        final file = File(pdfModel.signatureImage!);
        if (await file.exists()) {
          final Uint8List fileBytes = await file.readAsBytes();
          signature = fileBytes;
        } else {
          signature = null;
        }
      }
    }

    if (pdfModel.billfrom.logo != null) {
      businessLogo = await generatePdfWithNetworkImage(pdfModel.billfrom.logo!);
    }

    pdf.addPage(
      pw.MultiPage(
// pageFormat: PdfPageFormat.a4,

        maxPages: 1000,
        pageTheme: pw.PageTheme(
            margin: const pw.EdgeInsets.all(18),
            pageFormat: PdfPageFormat.a4,
            buildBackground: (context) {
              currentPage = context.pageNumber;
              return pw.Container(
// color: const PdfColor.fromInt(0xffF3F3F3),
                color: const PdfColor.fromInt(0xffFFFFFF),
              );
            }),
        build: (ctx) => [
          pw.Padding(
            padding: const pw.EdgeInsets.all(0),
            child: header4thTemplate(logoByteList, pdfModel, businessLogo),
          ),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? purchaseProductList4th(pdfModel, currencySymbol)
              : productList4th(pdfModel, currencySymbol),
          serviceList4th(pdfModel, currencySymbol),
          pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? purchaseSubTotalData4th(pdfModel, currencySymbol)
              : subTotalData4th(pdfModel, currencySymbol),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? totalForDeliveryNoteAndPurchaseGrey(pdfModel, currencySymbol)
              : totalAmount4th(overdueByteList, pdfModel, currencySymbol),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox()
              : paymentInfo4th(pdfModel),
          pdfModel.billType == 'Delivery Note' ||
                  pdfModel.billType == 'Purchase Order' ||
                  pdfModel.billType == 'Purchase Return'
              ? pw.SizedBox()
              : termCondition4th(pdfModel, signature, qrImageByteList),
          signatureBox4th(pdfModel, signature),
          (StorageService.getSubStatus() == true)
              ? pw.SizedBox.shrink()
              : pw.Spacer(),
          (StorageService.getSubStatus() == true)
              ? pw.SizedBox.shrink()
              : pw.UrlLink(
                  destination: Platform.isAndroid
                      ? 'https://play.google.com/store/apps/details?id=com.invoice.maker'
                      : 'https://apps.apple.com/in/app/mint-invoices-easy-invoice/id6670258701',
                  child: pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.SizedBox(
                          height: 28,
                          width: 28,
                          child: pw.Image(
                            pw.MemoryImage(
                              logoByteList,
                            ),
                            fit: pw.BoxFit.fill,
                          ),
                        ),
                        pw.SizedBox(width: 10),
                        pw.Text(
                          'Powered by Mint Invoice',
                          style: const pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 16,
                          ),
                        ),
                      ]))
        ],
      ),
    );
    return savePdf2(
        isPreview: isPreview,
        pdfName:
            "${DateTime.now().millisecondsSinceEpoch.toString().replaceRange(0, 6, "")}.pdf",
        pdf: pdf);
// await Printing.layoutPdf(
//   onLayout: (PdfPageFormat format) async => pdf.save(),
// );
  }

  static pw.Widget header4thTemplate(
      Uint8List byteList, PdfModel pdfModel, businessLogo) {
    return pw.Column(children: [
      pdfModel.billType == 'Invoice'
          ? pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
              pw.Text(
                'INVOICE',
                style: commonTextStyle(
                        color: PdfColors.black,
                        fontSize: 23,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold)
                    .copyWith(
                  letterSpacing: 1.2,
                ),
                textAlign: TextAlign.end,
              ),
            ])
          : pdfModel.billType == 'Estimate'
              ? pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                      pw.Text(
                        'ESTIMATE',
                        style: commonTextStyle(
                                color: PdfColors.black,
                                fontSize: 23,
                                font: boldFont,
                                fontWeight: pw.FontWeight.bold)
                            .copyWith(
                          letterSpacing: 1.2,
                        ),
                      ),
                    ])
              : pdfModel.billType == 'Delivery Note'
                  ? pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                          pw.Text(
                            'DELIVERY NOTE',
                            style: commonTextStyle(
                                    color: PdfColors.black,
                                    fontSize: 23,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold)
                                .copyWith(
                              letterSpacing: 1.2,
                            ),
                          ),
                        ])
                  : pdfModel.billType == 'Purchase Order'
                      ? pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.center,
                          children: [
                              pw.Text(
                                'PURCHASE ORDER',
                                style: commonTextStyle(
                                        color: PdfColors.black,
                                        fontSize: 23,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold)
                                    .copyWith(
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ])
                      : pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.center,
                          children: [
                              pw.Text(
                                'PURCHASE RETURN',
                                style: commonTextStyle(
                                        color: PdfColors.black,
                                        fontSize: 23,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold)
                                    .copyWith(
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ]),
      pw.SizedBox(height: 20),
      pw.Container(
        decoration: pw.BoxDecoration(
          border: pw.Border.all(
            color: PdfColors.black,
          ),
        ),
        child:
            pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Expanded(
            child: pw.Container(
              decoration: const pw.BoxDecoration(
                border: pw.Border(
                    right: pw.BorderSide(color: PdfColors.black, width: 1)),
              ),
              padding: const pw.EdgeInsets.all(5),
              child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisSize: pw.MainAxisSize.min,
                  children: [
                    pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(
                            height: 70,
                            width: 70,
                            child: pdfModel.billfrom.logo != null
                                ? pw.Image(
                                    pw.MemoryImage(
                                      Uint8List.fromList(
                                        img.encodeJpg(
                                          businessLogo,
                                        ),
                                      ),
                                    ),
                                    fit: pw.BoxFit.fill,
                                  )
                                : pw.Image(
                                    pw.MemoryImage(
                                      byteList,
                                    ),
                                    fit: pw.BoxFit.fill,
                                  ),
                          ),
                          pw.SizedBox(width: 6),
                          pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                if (pdfModel.billfrom.name?.isNotEmpty ?? false)
                                  pw.Text(
                                    truncateTextNew(
                                        pdfModel.billfrom.name ?? '', 20),
                                    style: commonTextStyle(
                                      color: PdfColors.black,
                                      fontSize: 15,
                                      fontWeight: pw.FontWeight.bold,
                                      font: boldFont,
                                    ),
                                  ),
                                if (pdfModel
                                        .billfrom.address?.street?.isNotEmpty ??
                                    false)
                                  pw.SizedBox(
                                    width: 250,
                                    child: pw.Text(
                                      truncateTextNew(
                                          pdfModel.billfrom.address?.street ??
                                              '',
                                          100),
                                      overflow: pw.TextOverflow.clip,
                                      maxLines: 2,
                                      style: commonTextStyle(
                                        color: PdfColors.black,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                if ((pdfModel.billfrom.address?.city
                                            ?.isNotEmpty ??
                                        false) ||
                                    (pdfModel.billfrom.address?.state
                                            ?.isNotEmpty ??
                                        false))
                                  pw.Text(
                                    '${pdfModel.billfrom.address?.city ?? ''}, ${pdfModel.billfrom.address?.state ?? ''}',
                                    style: commonTextStyle(
                                      color: PdfColors.black,
                                      fontSize: 10,
                                    ),
                                  ),
                                if (pdfModel.billfrom.address?.postalCode
                                        ?.isNotEmpty ??
                                    false)
                                  pw.Text(
                                    pdfModel.billfrom.address?.postalCode ?? '',
                                    style: commonTextStyle(
                                      color: PdfColors.black,
                                      fontSize: 10,
                                    ),
                                  ),
                                if (pdfModel.billfrom.email?.isNotEmpty ??
                                    false)
                                  pw.Text(
                                    pdfModel.billfrom.email ?? '',
                                    style: commonTextStyle(
                                      color: PdfColors.black,
                                      fontSize: 10,
                                    ),
                                  ),
                                if (pdfModel.billfrom.mobileNumber
                                    .toString()
                                    .isNotEmpty)
                                  pw.Text(
                                    pdfModel.billfrom.mobileNumber
                                            ?.toString() ??
                                        '',
                                    style: commonTextStyle(
                                      color: PdfColors.black,
                                      fontSize: 10,
                                    ),
                                  ),
                              ]),
                        ]),
                    pw.SizedBox(height: 10),
                    pw.Container(
                        color: PdfColors.black,
                        height: 2,
                        width: double.infinity),
                    pw.SizedBox(height: 10),
                    pdfModel.billType == 'Purchase Order' ||
                            pdfModel.billType == 'Purchase Return'
                        ? pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                                if (pdfModel.supplier?.name?.isNotEmpty ??
                                    false)
                                  pw.Text(
                                    'Bill to:',
                                    style: commonTextStyle(
                                        fontSize: 11,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                pw.SizedBox(height: 5),
                                if (pdfModel.supplier?.name?.isNotEmpty ??
                                    false)
                                  pw.Text(
                                    truncateText(pdfModel.supplier?.name ?? ''),
                                    textAlign: pw.TextAlign.left,
                                    style: commonTextStyle(
                                        fontSize: 13,
                                        fontWeight: pw.FontWeight.bold,
                                        font: boldFont),
                                  ),
                                if (pdfModel.supplier?.address != null &&
                                    pdfModel.supplier?.address?.street != null)
                                  pw.Text(
                                    truncateText(
                                      pdfModel.supplier?.address?.street ?? '',
                                    ),
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                if (pdfModel.supplier?.address != null &&
                                        pdfModel.supplier?.address?.city !=
                                            null ||
                                    pdfModel.supplier?.address?.state != null)
                                  pw.Text(
                                    '${pdfModel.supplier?.address?.city ?? ''}, ${pdfModel.supplier?.address?.state ?? ''}',
                                    textAlign: pw.TextAlign.right,
                                    style: commonTextStyle(fontSize: 10),
                                  ),
                                if (pdfModel.supplier?.address != null &&
                                    pdfModel.supplier?.address?.country != null)
                                  pw.Text(
                                    pdfModel.supplier?.address?.country ?? '',
                                    textAlign: pw.TextAlign.right,
                                    style: commonTextStyle(fontSize: 10),
                                  ),
                                if (pdfModel.supplier?.email != null &&
                                    (pdfModel.supplier?.email?.isNotEmpty ??
                                        false))
                                  pw.Text(
                                    truncateText(
                                      pdfModel.supplier?.email ?? '',
                                    ),
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(fontSize: 10),
                                  ),
                                if (pdfModel.supplier?.mobileNumber != null &&
                                    (pdfModel.supplier?.mobileNumber
                                            ?.isNotEmpty ??
                                        false))
                                  pw.Text(
                                    pdfModel.supplier?.mobileNumber ?? '',
                                    textAlign: pw.TextAlign.start,
                                    style: commonTextStyle(fontSize: 10),
                                  ),
                              ])
                        : pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                                if (pdfModel.billTo?.name?.isNotEmpty ?? false)
                                  pw.Text(
                                    'Bill to:',
                                    style: pw.TextStyle(
                                        fontSize: 11,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                pw.SizedBox(height: 5),
                                if (pdfModel.billTo?.name?.isNotEmpty ?? false)
                                  pw.Text(
                                    truncateText(
                                      pdfModel.billTo?.name ?? '',
                                    ),
                                    textAlign: pw.TextAlign.right,
                                    style: pw.TextStyle(
                                        fontSize: 15,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                if (pdfModel.billTo?.address != null &&
                                    pdfModel.billTo?.address?.street != null)
                                  pw.Text(
                                    truncateText(
                                      pdfModel.billTo?.address?.street ?? '',
                                    ),
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                if (pdfModel.billTo?.address != null &&
                                        pdfModel.billTo?.address?.city !=
                                            null ||
                                    pdfModel.billTo?.address?.state != null)
                                  pw.Text(
                                    truncateText(
                                      '${pdfModel.billTo?.address?.city ?? ''}, ${pdfModel.billTo?.address?.state ?? ''}',
                                    ),
                                    textAlign: pw.TextAlign.right,
                                    style: const pw.TextStyle(fontSize: 10),
                                  ),
                                if (pdfModel.billTo?.address != null &&
                                    pdfModel.billTo?.address?.postalCode !=
                                        null)
                                  pw.Text(
                                    truncateText(
                                      pdfModel.billTo?.address?.postalCode ??
                                          '',
                                    ),
                                    textAlign: pw.TextAlign.right,
                                    style: const pw.TextStyle(fontSize: 10),
                                  ),
                                if (pdfModel.billTo?.address != null &&
                                    pdfModel.billTo?.address?.country != null)
                                  pw.Text(
                                    pdfModel.billTo?.address?.country ?? '',
                                    textAlign: pw.TextAlign.right,
                                    style: const pw.TextStyle(fontSize: 10),
                                  ),
                                if (pdfModel.billTo?.email != null &&
                                    (pdfModel.billTo?.email?.isNotEmpty ??
                                        false))
                                  pw.Text(
                                    truncateText(
                                      pdfModel.billTo?.email ?? '',
                                    ),
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(fontSize: 10),
                                  ),
                                if (pdfModel.billTo?.mobileNumber != null &&
                                    (pdfModel
                                            .billTo?.mobileNumber?.isNotEmpty ??
                                        false))
                                  pw.Text(
                                    pdfModel.billTo?.mobileNumber ?? '',
                                    textAlign: pw.TextAlign.start,
                                    style: const pw.TextStyle(fontSize: 10),
                                  ),
                              ]),
                  ]),
            ),
          ),
          pw.SizedBox(width: 5),
          pw.Column(mainAxisAlignment: pw.MainAxisAlignment.start, children: [
            pw.SizedBox(height: 5),
            pw.Container(
              width: 180.w,
              padding:
                  const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(
                  color: PdfColors.black,
                ),
              ),
              child: pdfModel.billType == 'Invoice'
                  ? pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                          pw.Text(
                            'Invoice: ',
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal),
                          ),
                          pw.Text(
                            truncateText(
                              (pdfModel.number.length > 40
                                  ? '${pdfModel.number.substring(0, 40)}...'
                                  : pdfModel.number),
                            ),
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                font: boldFont,
                                fontWeight: pw.FontWeight.bold),
                          ),
                        ])
                  : pdfModel.billType == 'Estimate'
                      ? pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                              pw.Text(
                                'Estimate: ',
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.normal),
                              ),
                              pw.Text(
                                truncateText(pdfModel.number),
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold),
                              ),
                            ])
                      : pdfModel.billType == 'Delivery Note'
                          ? pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                  pw.Text(
                                    'Delivery note: ',
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                  pw.Text(
                                    truncateText(pdfModel.number),
                                    // pdfModel.number,

                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ])
                          : pdfModel.billType == 'Purchase Order'
                              ? pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                      pw.Text(
                                        'Order number: ',
                                        style: commonTextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.normal),
                                      ),
                                      pw.Text(
                                        truncateText(pdfModel.number),
                                        // pdfModel.number,

                                        style: commonTextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: boldFont,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                    ])
                              : pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                      pw.Text(
                                        'Purchase return: ',
                                        style: commonTextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.normal),
                                      ),
                                      pw.Text(
                                        truncateText(pdfModel.number),
                                        style: commonTextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: boldFont,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                    ]),
            ),
            pw.SizedBox(height: 5),
            pw.Container(
              width: 180.w,
              padding:
                  const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(
                  color: PdfColors.black,
                ),
              ),
              child: pdfModel.billType == 'Invoice'
                  ? pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                          pw.Text(
                            'Invoice date: ',
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal),
                          ),
                          pw.Text(
                            Formater.formatDateToString(pdfModel.date),
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                font: boldFont,
                                fontWeight: pw.FontWeight.bold),
                          ),
                        ])
                  : pdfModel.billType == 'Estimate'
                      ? pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                              pw.Text(
                                'Estimate date: ',
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.normal),
                              ),
                              pw.Text(
                                Formater.formatDateToString(pdfModel.date),
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold),
                              ),
                            ])
                      : pdfModel.billType == 'Delivery Note'
                          ? pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                  pw.Text(
                                    'Delivery note date: ',
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                  pw.Text(
                                    Formater.formatDateToString(pdfModel.date),
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ])
                          : pdfModel.billType == 'Purchase Order'
                              ? pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                      pw.Text(
                                        'Purchase order date: ',
                                        style: commonTextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.normal),
                                      ),
                                      pw.Text(
                                        Formater.formatDateToString(
                                            pdfModel.date),
                                        style: commonTextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: boldFont,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                    ])
                              : pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                      pw.Text(
                                        'Purchase return date: ',
                                        style: commonTextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.normal),
                                      ),
                                      pw.Text(
                                        Formater.formatDateToString(
                                            pdfModel.date),
                                        style: commonTextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: boldFont,
                                            fontWeight: pw.FontWeight.bold),
                                      ),
                                    ]),
            ),
            pw.SizedBox(height: 5),
            pw.Container(
              width: 180.w,
              padding:
                  const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(
                  color: PdfColors.black,
                ),
              ),
              child: pdfModel.billType == 'Invoice'
                  ? pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                          pw.Text(
                            'Due date: ',
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal),
                          ),
                          pw.Text(
                            Formater.formatDateToString(pdfModel.dueDate),
                            style: commonTextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                font: boldFont,
                                fontWeight: pw.FontWeight.bold),
                          ),
                        ])
                  : pdfModel.billType == 'Estimate'
                      ? pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                              pw.Text(
                                'Due date: ',
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.normal),
                              ),
                              pw.Text(
                                Formater.formatDateToString(pdfModel.dueDate),
                                style: commonTextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold),
                              ),
                            ])
                      : pdfModel.billType == 'Delivery Note'
                          ? pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                  pw.Text(
                                    'Delivery date: ',
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                  pw.Text(
                                    Formater.formatDateToString(
                                        pdfModel.dueDate),
                                    style: commonTextStyle(
                                        fontSize: 10,
                                        color: PdfColors.black,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ])
                          : pw.SizedBox.shrink(),
            ),
          ]),
        ]),
      ),
      pw.SizedBox(height: 5),
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.center,
        children: [
          pw.Container(
            width: 50,
            height: Get.height * 0.009 * PdfPageFormat.mm,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: PdfColors.white,
            ),
            child: pw.Center(
              child: pw.Text(
                'Sno',
                style: commonTextStyle(
                  fontSize: 11,
                  color: PdfColors.black,
                  fontWeight: pw.FontWeight.bold,
                  font: boldFont,
                ),
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Container(
                width: 140,
                height: Get.height * 0.009 * PdfPageFormat.mm,
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.black),
                  color: PdfColors.white,
                ),
                child: pw.Center(
                  child: pw.Text(
                    'Product Name',
                    style: commonTextStyle(
                      fontSize: 11,
                      color: PdfColors.black,
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                    ),
                  ),
                )),
          ),
          pw.Container(
              width: 75,
              height: Get.height * 0.009 * PdfPageFormat.mm,
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.black),
                color: PdfColors.white,
              ),
              child: pw.Center(
                child: pw.Text(
                  'Rate/Unit',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.black,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pw.Container(
              width: 75,
              height: Get.height * 0.009 * PdfPageFormat.mm,
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.black),
                color: PdfColors.white,
              ),
              child: pw.Center(
                child: pw.Text(
                  'Discount',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.black,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pdfModel.isQtyColumn == true
              ? pw.Container(
                  width: 50,
                  height: Get.height * 0.009 * PdfPageFormat.mm,
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.black),
                    color: PdfColors.white,
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      'Qty.',
                      style: commonTextStyle(
                        fontSize: 11,
                        color: PdfColors.black,
                        fontWeight: pw.FontWeight.bold,
                        font: boldFont,
                      ),
                    ),
                  ))
              : pw.Container(),
          pw.Container(
              width: 75,
              height: Get.height * 0.009 * PdfPageFormat.mm,
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.black),
                color: PdfColors.white,
              ),
              child: pw.Center(
                child: pw.Text(
                  'Tax',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.black,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
          pw.Container(
              width: 75,
              height: Get.height * 0.009 * PdfPageFormat.mm,
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.black),
                color: PdfColors.white,
              ),
              child: pw.Center(
                child: pw.Text(
                  'Amount',
                  style: commonTextStyle(
                    fontSize: 11,
                    color: PdfColors.black,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                  ),
                ),
              )),
        ],
      ),
    ]);
  }

  static pw.Widget productList4th(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          Product item = pdfModel.items[i];

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseBasePrice != null) {
              price = item.purchaseBasePrice ?? 0;
            } else {
              price = item.basePrice ?? 0;
            }
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;
          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

// Apply Tax First
          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
              for (var tax in item.purchaseTax!) {
                taxInPercent += (tax.value ?? 0.0);
                taxInAmount += (totalPrice * (tax.value! / 100));
              }
            }
          } else {
            if (item.taxes != null && item.taxes!.isNotEmpty) {
              for (var tax in item.taxes!) {
                taxInPercent += (tax.value ?? 0.0);
                taxInAmount += (totalPrice * (tax.value! / 100));
              }
            }
          }

// Add tax to totalPrice
          totalPrice += taxInAmount;

// Apply Discount After Tax
          if (pdfModel.billType != 'Purchase Return' &&
              pdfModel.billType != 'Purchase Order') {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
            } else {
              discountInAmount = (item.discount?.discountAmount ?? 0) *
                  (item.selectedQuantity ?? 0);
            }
            totalPrice -= discountInAmount;
          }

          log('Final Selling Price (Including Tax - Discount) :- $totalPrice');

          subTotal = subTotal + totalPrice;
          int dataIndex = i + 1;
          return pw
              .Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
            pw.Container(
                height: Get.height * 0.015 * PdfPageFormat.mm,
                width: 50,
                decoration: pw.BoxDecoration(
                  color: const PdfColor.fromInt(0xffF0EBEF),
                  border: pw.Border.all(
                    color: PdfColors.black,
                  ),
                ),
                child: pw.Center(
                  child: pw.Text(
                    dataIndex.toString(),
                    style: commonTextStyle(
                      fontSize: 10,
                      color: const PdfColor.fromInt(0xff333333),
                    ),
                  ),
                )),
            pw.Expanded(
              child: pw.Container(
                padding: const pw.EdgeInsets.only(left: 15),
                height: Get.height * 0.015 * PdfPageFormat.mm,
                width: 140,
                decoration: pw.BoxDecoration(
                  color: const PdfColor.fromInt(0xffF0EBEF),
                  border: pw.Border.all(
                    color: PdfColors.black,
                  ),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    pw.Text(truncateTextNew(item.title ?? '', 24),
                        style: commonTextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          font: boldFont,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        maxLines: 1,
                        overflow: pw.TextOverflow.span),
                    item.description != null && item.description != ''
                        ? pw.SizedBox(height: 0)
                        : pw.Container(),
                    item.description != null && item.description != ''
                        ? pw.Text(truncateTextNew(item.description ?? '', 25),
                            style: commonTextStyle(
                              fontSize: 8,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            maxLines: 1,
                            overflow: pw.TextOverflow.span)
                        : pw.SizedBox(),
                  ],
                ),
              ),
            ),
            pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.015 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  color: const PdfColor.fromInt(0xffF0EBEF),
                  border: pw.Border.all(
                    color: PdfColors.black,
                  ),
                ),
                child: pw.Center(
                  child: pw.SizedBox(
                    width: 65,
                    child: pw.Text(
                        truncateTextNew(
                            "$currencySymbol ${item.basePrice?.toString() ?? '0.0'}",
                            15),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        textAlign: pw.TextAlign.center,
                        maxLines: 2),
                  ),
                )),
            pw.Container(
              padding: const pw.EdgeInsets.only(left: 12, right: 12),
              height: Get.height * 0.015 * PdfPageFormat.mm,
              width: 75,
              decoration: pw.BoxDecoration(
                color: const PdfColor.fromInt(0xffF0EBEF),
                border: pw.Border.all(
                  color: PdfColors.black,
                ),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: [
                  pw.SizedBox(
                    width: 65,
                    child: pw.Text(
                        truncateTextNew(
                            (item.discount?.type == 'percentage')
                                ? '${item.discount!.value!.toStringAsFixed(2)}%'
                                : '$currencySymbol ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                            15),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        textAlign: pw.TextAlign.center,
                        maxLines: 2),
                  ),
                ],
              ),
            ),
            pdfModel.isQtyColumn == true
                ? pw.Container(
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 50,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        item.selectedQuantity?.toString() ?? '0',
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                      ),
                    ))
                : pw.SizedBox(),
            pw.Container(
              padding: const pw.EdgeInsets.only(left: 12, right: 12),
              height: Get.height * 0.015 * PdfPageFormat.mm,
              width: 75,
              decoration: pw.BoxDecoration(
                color: const PdfColor.fromInt(0xffF0EBEF),
                border: pw.Border.all(
                  color: PdfColors.black,
                ),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: [
                  pw.SizedBox(
                    width: 65,
                    child: pw.Text(
                        truncateTextNew(
                            '${taxInPercent.toStringAsFixed(2)}%', 15),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        textAlign: pw.TextAlign.center,
                        maxLines: 2),
                  ),
                ],
              ),
            ),
            pw.Container(
                padding: const pw.EdgeInsets.only(left: 12, right: 12),
                height: Get.height * 0.015 * PdfPageFormat.mm,
                width: 75,
                decoration: pw.BoxDecoration(
                  color: const PdfColor.fromInt(0xffF0EBEF),
                  border: pw.Border.all(
                    color: PdfColors.black,
                  ),
                ),
                child: pw.Center(
                  child: pw.SizedBox(
                    width: 65,
                    child: pw.Text(
                        truncateTextNew(
                            '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                            15),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                        textAlign: pw.TextAlign.center,
                        maxLines: 2),
                  ),
                )),
          ]);
        },
        itemCount: pdfModel.items.length);
  }

  static pw.Widget serviceList4th(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          ServiceData? item = pdfModel.services?[i]; // The item itself

          num price = 0.0;

          if (pdfModel.billType == 'Purchase Return' ||
              pdfModel.billType == 'Purchase Order') {
            if (item?.purchaseBasePrice != null) {
              price = item?.purchaseBasePrice ?? 0;
            } else {
              price = item?.basePrice ?? 0;
            }
          } else {
            price = item?.basePrice ?? 0;
          }

          num totalPrice = (item?.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          if (item?.discount?.type == 'percentage') {
            discountInAmount =
                totalPrice * ((item?.discount?.value ?? 0) / 100);
            totalPrice = totalPrice - discountInAmount;
          } else {
            discountInAmount = item?.discount?.discountAmount ?? 0;
            totalPrice =
                totalPrice - (discountInAmount * (item?.selectedQuantity ?? 0));
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item?.taxes != null && (item?.taxes?.isNotEmpty ?? false)) {
            for (int i = 0; i < item!.taxes!.length; i++) {
              taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
              taxInAmount =
                  taxInAmount + (totalPrice * (item.taxes![i].value! / 100));
            }
            totalPrice = totalPrice + taxInAmount;

            // taxInAmount = totalPrice * (item.taxes!.last.value! / 100);
            // totalPrice = totalPrice + taxInAmount;
          } else {
            taxInAmount = 0.0;
            totalPrice = totalPrice + taxInAmount;
          }

          subTotal = subTotal + totalPrice;

          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Container(
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 50,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        (pdfModel.items.length + i + 1).toString(),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                      ),
                    )),
                pw.Expanded(
                  child: pw.Container(
                    padding: const pw.EdgeInsets.only(left: 15),
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 140,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.Text(truncateTextNew(item?.title ?? '', 25),
                            style: commonTextStyle(
                              fontSize: 10,
                              font: boldFont,
                              fontWeight: FontWeight.bold,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            maxLines: 1,
                            overflow: pw.TextOverflow.span),
                        item?.description != null && item?.description != ''
                            ? pw.SizedBox(height: 0)
                            : pw.Container(),
                        item?.description != null && item?.description != ''
                            ? pw.Text(item?.description ?? '',
                                style: commonTextStyle(
                                  fontSize: 8,
                                  color: const PdfColor.fromInt(0xff333333),
                                ),
                                maxLines: 1,
                                overflow: pw.TextOverflow.span)
                            : pw.Container(),
                      ],
                    ),
                  ),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(left: 12, right: 12),
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 75,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Center(
                      child: pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                "$currencySymbol ${item?.basePrice?.toString() ?? '0.0'}",
                                15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    )),
                pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.015 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: const PdfColor.fromInt(0xffF0EBEF),
                    border: pw.Border.all(
                      color: PdfColors.black,
                    ),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                (item?.discount?.type == 'percentage')
                                    ? '${item?.discount!.value!.toStringAsFixed(2)}%'
                                    : '$currencySymbol ${item?.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                                15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    ],
                  ),
                ),
                pdfModel.isQtyColumn == true
                    ? pw.Container(
                        height: Get.height * 0.015 * PdfPageFormat.mm,
                        width: 50,
                        decoration: pw.BoxDecoration(
                          color: const PdfColor.fromInt(0xffF0EBEF),
                          border: pw.Border.all(
                            color: PdfColors.black,
                          ),
                        ),
                        child: pw.Center(
                          child: pw.Text(
                            item?.selectedQuantity?.toString() ?? '0',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                          ),
                        ))
                    : pw.Container(),
                pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.015 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: const PdfColor.fromInt(0xffF0EBEF),
                    border: pw.Border.all(
                      color: PdfColors.black,
                    ),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                '${taxInPercent.toStringAsFixed(2)}%', 15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    ],
                  ),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(left: 12, right: 12),
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 75,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Center(
                      child: pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                                15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    )),
              ]);
        },
        itemCount: pdfModel.services?.length ?? 0);
  }

  static pw.Widget subTotalData4th(PdfModel pdfModel, currencySymbol) {
    num productAndServiceTotal = 0.0;
    num productAndServiceDiscountTotal = 0.0;
    num productAndServiceQtyTotal = 0;
    num productAndServiceTaxTotal = 0.0;

    for (int i = 0; i < pdfModel.items.length; i++) {
      productAndServiceTotal += pdfModel.items[i].basePrice ?? 0;
      productAndServiceDiscountTotal +=
          pdfModel.items[i].discount?.discountAmount ?? 0;
      productAndServiceQtyTotal += pdfModel.items[i].selectedQuantity ?? 0;

      if (pdfModel.items[i].taxes != null) {
        for (int j = 0; j < pdfModel.items[i].taxes!.length; j++) {
          productAndServiceTaxTotal += pdfModel.items[i].taxes![j].value ?? 0;
        }
      }
    }

    if (pdfModel.services != null) {
      for (int i = 0; i < pdfModel.services!.length; i++) {
        productAndServiceTotal += pdfModel.services![i].basePrice ?? 0;
        productAndServiceDiscountTotal +=
            pdfModel.services![i].discount?.discountAmount ?? 0;
        productAndServiceQtyTotal +=
            pdfModel.services![i].selectedQuantity ?? 0;
        if (pdfModel.services![i].taxes != null) {
          for (int j = 0; j < pdfModel.services![i].taxes!.length; j++) {
            productAndServiceTaxTotal +=
                pdfModel.services![i].taxes![j].value ?? 0;
          }
        }
      }
    }

    return pw.Column(children: [
      pw.SizedBox(height: 5),
      pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            height: Get.height * 0.012 * PdfPageFormat.mm,
            padding: const pw.EdgeInsets.only(left: 15),
            width: 190,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Sub-total Amount',
                  style: commonTextStyle(
                    fontSize: 10,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                )
              ],
            ),
          ),
        ),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${productAndServiceTotal.toStringAsFixed(2)}',
                      15),
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2,
                ),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${productAndServiceDiscountTotal.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pdfModel.isQtyColumn == true
            ? pw.Container(
                height: Get.height * 0.012 * PdfPageFormat.mm,
                width: 50,
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.black),
                  color: const PdfColor.fromInt(0xffF0EBEF),
                ),
                child: pw.Center(
                  child: pw.Text(
                    '$productAndServiceQtyTotal',
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                  ),
                ))
            : pw.Container(),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '${productAndServiceTaxTotal.toStringAsFixed(2)}%', 15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${pdfModel.subTotalAmount.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
      ])
    ]);
  }

  static pw.Widget totalAmount4th(
      Uint8List byteList, PdfModel pdfModel, currencySymbol) {
    num finalDiscount = 0.0;
    num totalAmount = 0.0;
    if (pdfModel.fromLiveSetting == true) {
      finalDiscount = pdfModel.discountAmount;
      totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                  pdfModel.discountAmount) +
              getTax(pdfModel: pdfModel)) +
          pdfModel.totalChargeAmount;
    } else {
      finalDiscount = getDiscount(pdfModel: pdfModel);
      totalAmount = ((((subTotal == 0) ? pdfModel.subTotalAmount : subTotal) -
                  getDiscount(pdfModel: pdfModel)) +
              getTax(pdfModel: pdfModel)) +
          pdfModel.totalChargeAmount;
    }

    double dueAmount = totalAmount - pdfModel.paidAmount;
    return pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
      pw.Expanded(
        child: pw.Container(
          margin: const pw.EdgeInsets.only(top: 5),
          width: 540,
          decoration: pw.BoxDecoration(
            color: PdfColors.white,
            border: pw.Border.all(color: PdfColors.black),
          ),
          child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.only(left: 15, top: 5),
                  child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      children: [
                        if (pdfModel.note != null && pdfModel.note!.isNotEmpty)
                          pw.Align(
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              'Notes:',
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(
                                fontSize: 11,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                          ),
                        pw.SizedBox(height: 2),
                        if (pdfModel.note != null && pdfModel.note!.isNotEmpty)
                          pw.Align(
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              pdfModel.note ?? '',
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(
                                fontSize: 10,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ),
                      ]),
                ),
                pw.Container(
                    padding:
                        const pw.EdgeInsets.only(right: 15, top: 5, left: 5),
                    width: 300,
                    decoration: const pw.BoxDecoration(
                      border: pw.Border(
                          left: pw.BorderSide(color: PdfColors.black)),
                    ),
                    child:
                        pw.Column(mainAxisSize: pw.MainAxisSize.min, children: [
                      pw.Row(children: [
                        pw.Text('Estimated Discount',
                            style: commonTextStyle(
                              fontSize: 12,
                            )),
                        // pdfModel.discountSubType == 'percentage'
                        //     ? pw.Text(
                        //         '(${pdfModel.discountAmount.toString()}%)',
                        //         style: commonTextStyle(
                        //           fontSize: 12,
                        //         ))
                        //     : pw.SizedBox(),
                        pw.Spacer(),
                        pw.SizedBox(
                          width: 150,
                          child: pw.Text(
                              truncateTextNew(
                                  '- $currencySymbol ${finalDiscount.toStringAsFixed(2)}',
                                  15),
                              style: commonTextStyle(
                                fontSize: 12,
                              ),
                              textAlign: pw.TextAlign.end,
                              maxLines: 2),
                        ),
                      ]),

                      pw.ListView.builder(
                          itemBuilder: (context, index) {
                            num perticularTax = 0;

                            perticularTax = (pdfModel.subTotalAmount -
                                    finalDiscount) *
                                (pdfModel.alloverTaxList?[index].value ?? 0.0) /
                                100;

                            return pw.Row(children: [
                              pw.Text(
                                  '${pdfModel.alloverTaxList?[index].label ?? ''} (${pdfModel.alloverTaxList?[index].value ?? '0'}%)',
                                  style: commonTextStyle(
                                    fontSize: 12,
                                  )),
                              pw.Spacer(),
                              // pw.SizedBox(
                              //   width: 75,
                              //   child: pw.Text(
                              //       truncateTextNew(
                              //           '+ $currencySymbol ${pdfModel.alloverTaxList?[index].taxAmount?.toStringAsFixed(2)??'0'}',
                              //           15),
                              //       style: commonTextStyle(
                              //         fontSize: 12,
                              //       ),
                              //       textAlign: pw.TextAlign.end,
                              //       maxLines: 2),
                              // ),
                              pw.SizedBox(
                                width: 150,
                                child: pw.Text(
                                    pdfModel.alloverTaxList?[index]
                                                .taxDeduction ==
                                            0
                                        ? truncateTextNew(
                                            '+ $currencySymbol ${perticularTax.toStringAsFixed(2)}',
                                            15)
                                        : truncateTextNew(
                                            '- $currencySymbol ${perticularTax.toStringAsFixed(2)}',
                                            15),
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    ),
                                    textAlign: pw.TextAlign.end,
                                    maxLines: 2),
                              ),
                            ]);
                          },
                          itemCount: pdfModel.alloverTaxList?.length ?? 0),

                      // pw.Row(children: [
                      //   pw.Text('Tax',
                      //       style: commonTextStyle(
                      //         fontSize: 12,
                      //       )),
                      //   pw.Spacer(),
                      //   pw.SizedBox(
                      //     width: 75,
                      //     child: pw.Text(
                      //         truncateTextNew(
                      //             '$currencySymbol ${getTax(
                      //                 pdfModel: pdfModel)
                      //                 .toStringAsFixed(2)}',
                      //             15),
                      //         style: commonTextStyle(
                      //           fontSize: 12,
                      //         ),
                      //         textAlign: pw.TextAlign.end,
                      //         maxLines: 2),
                      //   ),
                      // ]),
                      pw.Row(children: [
                        pw.Text('Shipping Charge',
                            style: commonTextStyle(
                              fontSize: 12,
                            )),
                        pw.Spacer(),
                        pw.SizedBox(
                          width: 150,
                          child: pw.Text(
                              truncateTextNew(
                                  '+ $currencySymbol ${pdfModel.totalChargeAmount.toStringAsFixed(2)}',
                                  15),
                              style: commonTextStyle(
                                fontSize: 12,
                              ),
                              textAlign: pw.TextAlign.end,
                              maxLines: 2),
                        ),
                      ]),
                      pdfModel.billType == 'Invoice'
                          ? pw.Row(children: [
                              pw.Text('Received Amount',
                                  style: commonTextStyle(
                                    fontSize: 12,
                                  )),
                              pw.Spacer(),
                              pw.SizedBox(
                                width: 150,
                                child: pw.Text(
                                    truncateTextNew(
                                        '- $currencySymbol ${pdfModel.paidAmount.toStringAsFixed(2)}',
                                        15),
                                    style: commonTextStyle(
                                      fontSize: 12,
                                    ),
                                    textAlign: pw.TextAlign.end,
                                    maxLines: 2),
                              ),
                            ])
                          : pw.SizedBox(),
                      pw.Row(children: [
                        pw.Text('Due Amount',
                            style: commonTextStyle(
                              fontSize: 12,
                            )),
                        pw.Spacer(),
                        pw.SizedBox(
                          width: 150,
                          child: pdfModel.billType == 'Invoice'
                              ? pw.Text(
                                  truncateTextNew(
                                      '$currencySymbol ${dueAmount.toStringAsFixed(2)}',
                                      15),
                                  style: commonTextStyle(
                                    fontSize: 12,
                                  ),
                                  textAlign: pw.TextAlign.end,
                                  maxLines: 2)
                              : pw.Text(
                                  truncateTextNew(
                                      '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                      15),
                                  style: commonTextStyle(
                                    fontSize: 12,
                                  ),
                                  textAlign: pw.TextAlign.end,
                                  maxLines: 2),
                        ),
                      ]),
                      pw.Divider(
                        color: PdfColors.grey,
                      ),
                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text('Total',
                                  style: commonTextStyle(
                                    fontSize: 16,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                                    font: boldFont,
                                  )),
                            ],
                          ),
                          pw.Spacer(),
                          pw.SizedBox(
                            width: 150,
                            child: pw.Text(
                                truncateTextNew(
                                    '$currencySymbol ${totalAmount.toStringAsFixed(2)}',
                                    15),
                                style: commonTextStyle(
                                  fontSize: 16,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.bold,
                                  font: boldFont,
                                ),
                                textAlign: pw.TextAlign.end,
                                maxLines: 2),
                          ),
                        ],
                      ),
                      pw.SizedBox(
                        height: 5,
                      ),
                    ])),
              ]),
        ),
      ),
    ]);
  }

  static pw.Widget paymentInfo4th(PdfModel pdfModel) {
    return pw.Container(
      padding: (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
          ? const pw.EdgeInsets.symmetric(vertical: 9, horizontal: 10)
          : pw.EdgeInsets.zero,
      margin: (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
          ? const pw.EdgeInsets.only(top: 5)
          : pw.EdgeInsets.zero,
      width: double.infinity,
      decoration: pw.BoxDecoration(
        color: PdfColors.white,
        border: pw.Border.all(
            color: (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
                ? PdfColors.black
                : PdfColors.white),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
              ? pw.Text(
                  'Payment Info',
                  style: commonTextStyle(
                      color: PdfColors.black,
                      fontWeight: pw.FontWeight.bold,
                      font: boldFont,
                      fontSize: 12),
                )
              : pw.SizedBox(),
          (pdfModel.allPaymentMethods?.isNotEmpty ?? false)
              ? pw.SizedBox(
                  height: 5,
                )
              : pw.SizedBox(),
          pw.Wrap(
            spacing: 10, // Space between columns
            runSpacing: 15,
            // Space between rows
            children: List.generate(
              pdfModel.allPaymentMethods?.length ?? 0,
              (index) {
                return pw.SizedBox(
                  width: 170,
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        if (pdfModel.allPaymentMethods?[index].bankName != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Bank: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .bankName ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.bold),
                                  ),
                                ),
                              ]),
                        if (pdfModel
                                .allPaymentMethods?[index].accountHolderName !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Holder name: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                      pdfModel.allPaymentMethods?[index]
                                              .accountHolderName ??
                                          '',
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColors.grey,
                                          fontWeight: pw.FontWeight.normal),
                                      overflow: pw.TextOverflow.span),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].accountNumber !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Account number: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .accountNumber ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].branchName !=
                            null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Branch name: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .branchName ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].chequeId != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Check id: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .chequeId ??
                                        '',
                                    overflow: pw.TextOverflow.span,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].paypalId != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Paypal id: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .paypalId ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].ifscCode != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'IFSC: ',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .ifscCode ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    overflow: pw.TextOverflow.span,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.normal),
                                  ),
                                ),
                              ]),
                        if (pdfModel.allPaymentMethods?[index].address != null)
                          pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'Address:',
                                  textAlign: pw.TextAlign.start,
                                  style: commonTextStyle(
                                      fontWeight: pw.FontWeight.normal,
                                      font: fonts,
                                      color: PdfColors.black,
                                      fontSize: 10),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    pdfModel.allPaymentMethods?[index]
                                            .address ??
                                        '',
                                    textAlign: pw.TextAlign.start,
                                    style: pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColors.grey,
                                        fontWeight: pw.FontWeight.bold),
                                    overflow: pw.TextOverflow.span,
                                  ),
                                ),
                              ]),
                      ]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget termCondition4th(
      PdfModel pdfModel, signature, Uint8List qrImageByteList) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(top: 5),
      decoration: pw.BoxDecoration(
        color: PdfColors.white,
        border: pw.Border.all(color: PdfColors.black),
      ),
      width: double.infinity,
      child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Padding(
          padding: const pw.EdgeInsets.all(5),
          child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Align(
                  alignment: pw.Alignment.centerLeft,
                  child: pw.Text(
                    'Terms & Condition:',
                    textAlign: pw.TextAlign.right,
                    style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Align(
                  alignment: pw.Alignment.centerLeft,
                  child: pw.Text(
                    '1. Bills should be pay within 30 days',
                    textAlign: pw.TextAlign.right,
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.normal,
                    ),
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Align(
                  alignment: pw.Alignment.centerLeft,
                  child: pw.Text(
                    '2. no exchange policy',
                    textAlign: pw.TextAlign.right,
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.normal,
                    ),
                  ),
                ),
              ]),
        ),
        pw.Spacer(),
        pw.Container(
          padding: const pw.EdgeInsets.all(5),
          decoration: pw.BoxDecoration(
            color: PdfColors.white,
            border: pw.Border.all(color: PdfColors.black),
          ),
          child: pw.Column(mainAxisSize: pw.MainAxisSize.min, children: [
            pw.Image(
                pw.MemoryImage(
                  qrImageByteList,
                ),
                fit: pw.BoxFit.cover,
                height: 100,
                width: 100),
          ]),
        ),
      ]),
    );
  }

  static pw.Widget signatureBox4th(PdfModel pdfModel, signature) {
    if (signature != null) {
      return pw.Row(mainAxisAlignment: pw.MainAxisAlignment.end, children: [
        pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
          pw.SizedBox(
            height: 10,
          ),
          (pdfModel.signatureImage!.startsWith('https') ||
                  pdfModel.signatureImage!.startsWith('http'))
              ? pw.SizedBox(
                  height: 70,
                  width: 100,
                  child: pw.Image(
                    pw.MemoryImage(
                      Uint8List.fromList(img.encodeJpg(signature)),
                    ),
                    fit: pw.BoxFit.contain,
                  ),
                )
              : pw.SizedBox(
                  height: 70,
                  width: 100,
                  child: pw.Image(
                    pw.MemoryImage(signature),
                    fit: pw.BoxFit.contain,
                  ),
                ),
          pw.Text(
            'AUTHORISED SIGNATORY FOR',
            textAlign: pw.TextAlign.end,
            style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.black,
                fontWeight: pw.FontWeight.bold),
            overflow: pw.TextOverflow.span,
          ),
          pw.Text(
            pdfModel.billfrom.name ?? '',
            textAlign: pw.TextAlign.end,
            style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.grey,
                fontWeight: pw.FontWeight.normal),
            overflow: pw.TextOverflow.span,
          ),
        ]),
      ]);
    } else {
      return pw.Container();
    }
  }

  static pw.Widget purchaseProductList4th(PdfModel pdfModel, currencySymbol) {
    return pw.ListView.builder(
        itemBuilder: (ctx, i) {
          num subTotal = 0.0;

          Product item = pdfModel.items[i];

          num price = 0.0;

          if (item.purchaseBasePrice != null) {
            price = item.purchaseBasePrice ?? 0;
          } else {
            price = item.basePrice ?? 0;
          }

          num totalPrice = (item.selectedQuantity ?? 0) * price;

          num discountInAmount = 0.0;

          // if (item.purchaseBasePrice  == item.basePrice && (item.purchaseTax == item.taxes)) {
          if (item.sellingPrice == item.purchasePrice) {
            if (item.discount?.type == 'percentage') {
              discountInAmount = totalPrice * (item.discount!.value! / 100);
              totalPrice = totalPrice - discountInAmount;
            } else {
              discountInAmount = item.discount?.discountAmount ?? 0;
              totalPrice = totalPrice - discountInAmount;
            }
          }

          double taxInAmount = 0.0;
          double taxInPercent = 0.0;

          if (item.purchaseTax != null && item.purchaseTax!.isNotEmpty) {
            for (int i = 0; i < item.purchaseTax!.length; i++) {
              taxInPercent = taxInPercent + (item.purchaseTax![i].value ?? 0.0);
              taxInAmount = taxInAmount +
                  (totalPrice * (item.purchaseTax![i].value! / 100));
            }

            totalPrice = totalPrice + taxInAmount;
          } else {
            if (item.sellingPrice == item.purchasePrice) {
              if (item.taxes != null) {
                for (int i = 0; i < item.taxes!.length; i++) {
                  taxInPercent = taxInPercent + (item.taxes![i].value ?? 0.0);
                  taxInAmount = taxInAmount +
                      (totalPrice * (item.taxes![i].value! / 100));
                }
                totalPrice = totalPrice + taxInAmount;
              }
            }
          }

          subTotal = subTotal + totalPrice;
          int dataIndex = i + 1;
          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Container(
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 50,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        dataIndex.toString(),
                        style: commonTextStyle(
                          fontSize: 10,
                          color: const PdfColor.fromInt(0xff333333),
                        ),
                      ),
                    )),
                pw.Expanded(
                  child: pw.Container(
                    padding: const pw.EdgeInsets.only(left: 15),
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 140,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(truncateTextNew(item.title ?? '', 24),
                            style: commonTextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              font: boldFont,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            maxLines: 1,
                            overflow: pw.TextOverflow.span),
                        pw.SizedBox(height: 0),
                        pw.Text(truncateTextNew(item.description ?? '', 25),
                            style: commonTextStyle(
                              fontSize: 8,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            maxLines: 1,
                            overflow: pw.TextOverflow.span),
                      ],
                    ),
                  ),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(left: 12, right: 12),
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 75,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Center(
                      child: pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew('$currencySymbol $price', 15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    )),
                pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.015 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: const PdfColor.fromInt(0xffF0EBEF),
                    border: pw.Border.all(
                      color: PdfColors.black,
                    ),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            (item.sellingPrice == item.purchasePrice
                                // (item.purchaseBasePrice == item.basePrice )

                                /*&& (item.purchaseTax == null || item.purchaseTax!.isEmpty)*/)
                                ? truncateTextNew(
                                    (item.discount?.type == 'percentage')
                                        ? '${item.discount!.value!.toStringAsFixed(2)}%'
                                        : '$currencySymbol ${item.discount?.discountAmount?.toStringAsFixed(2) ?? 0}',
                                    15)
                                : '-',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    ],
                  ),
                ),
                pdfModel.isQtyColumn == true
                    ? pw.Container(
                        height: Get.height * 0.015 * PdfPageFormat.mm,
                        width: 50,
                        decoration: pw.BoxDecoration(
                          color: const PdfColor.fromInt(0xffF0EBEF),
                          border: pw.Border.all(
                            color: PdfColors.black,
                          ),
                        ),
                        child: pw.Center(
                          child: pw.Text(
                            item.selectedQuantity?.toString() ?? '0',
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                          ),
                        ))
                    : pw.Container(),
                pw.Container(
                  padding: const pw.EdgeInsets.only(left: 12, right: 12),
                  height: Get.height * 0.015 * PdfPageFormat.mm,
                  width: 75,
                  decoration: pw.BoxDecoration(
                    color: const PdfColor.fromInt(0xffF0EBEF),
                    border: pw.Border.all(
                      color: PdfColors.black,
                    ),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                '${taxInPercent.toStringAsFixed(2)}%', 15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    ],
                  ),
                ),
                pw.Container(
                    padding: const pw.EdgeInsets.only(left: 12, right: 12),
                    height: Get.height * 0.015 * PdfPageFormat.mm,
                    width: 75,
                    decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0xffF0EBEF),
                      border: pw.Border.all(
                        color: PdfColors.black,
                      ),
                    ),
                    child: pw.Center(
                      child: pw.SizedBox(
                        width: 65,
                        child: pw.Text(
                            truncateTextNew(
                                '$currencySymbol ${totalPrice.toStringAsFixed(2)}',
                                15),
                            style: commonTextStyle(
                              fontSize: 10,
                              color: const PdfColor.fromInt(0xff333333),
                            ),
                            textAlign: pw.TextAlign.center,
                            maxLines: 2),
                      ),
                    )),
              ]);
        },
        itemCount: pdfModel.items.length);
  }

  static pw.Widget purchaseSubTotalData4th(PdfModel pdfModel, currencySymbol) {
    num productTotal = 0.0;
    num productAndServiceDiscountTotal = 0.0;
    num productAndServiceQtyTotal = 0;
    num productAndServiceTaxTotal = 0.0;

    for (int i = 0; i < pdfModel.items.length; i++) {
      num price = 0.0;

      if (pdfModel.items[i].purchaseBasePrice != null) {
        price = pdfModel.items[i].purchaseBasePrice ?? 0;
      } else {
        price = pdfModel.items[i].basePrice ?? 0;
      }

      productTotal += price;

      if (pdfModel.items[i].purchaseBasePrice == pdfModel.items[i].basePrice) {
        if (pdfModel.items[i].discount?.type == 'percentage') {
          productAndServiceDiscountTotal = productAndServiceDiscountTotal +
              (price * (pdfModel.items[i].discount!.value! / 100));
        } else {
          productAndServiceDiscountTotal = productAndServiceDiscountTotal +
              (pdfModel.items[i].discount?.discountAmount ?? 0);
        }
      }

      productAndServiceQtyTotal += pdfModel.items[i].selectedQuantity ?? 0;

      if (pdfModel.items[i].purchaseTax != null &&
          pdfModel.items[i].purchaseTax!.isNotEmpty) {
        for (int k = 0; k < pdfModel.items[i].purchaseTax!.length; k++) {
          productAndServiceTaxTotal = productAndServiceTaxTotal +
              (pdfModel.items[i].purchaseTax![k].value ?? 0.0);
        }
      } else {
        if (pdfModel.items[i].taxes != null) {
          for (int k = 0; k < pdfModel.items[i].taxes!.length; k++) {
            productAndServiceTaxTotal = productAndServiceTaxTotal +
                (pdfModel.items[i].taxes![k].value ?? 0.0);
          }
        }
      }
    }

    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 5),
      child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Container(
            height: Get.height * 0.012 * PdfPageFormat.mm,
            padding: const pw.EdgeInsets.only(left: 15),
            width: 190,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Sub-total Amount',
                  style: commonTextStyle(
                    fontSize: 10,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                )
              ],
            ),
          ),
        ),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                  truncateTextNew(
                      '$currencySymbol ${productTotal.toStringAsFixed(2)}',
                      15), //janki
                  style: commonTextStyle(
                    fontSize: 8,
                    color: const PdfColor.fromInt(0xff333333),
                    fontWeight: pw.FontWeight.normal,
                    font: boldFont,
                  ),
                  textAlign: pw.TextAlign.center,
                  maxLines: 2,
                ),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${productAndServiceDiscountTotal.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pdfModel.isQtyColumn == true
            ? pw.Container(
                height: Get.height * 0.012 * PdfPageFormat.mm,
                width: 50,
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.black),
                  color: const PdfColor.fromInt(0xffF0EBEF),
                ),
                child: pw.Center(
                  child: pw.Text(
                    '$productAndServiceQtyTotal',
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                  ),
                ))
            : pw.Container(),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '${productAndServiceTaxTotal.toStringAsFixed(2)} %',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
        pw.Container(
            padding: const pw.EdgeInsets.only(left: 12, right: 12),
            height: Get.height * 0.012 * PdfPageFormat.mm,
            width: 75,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              color: const PdfColor.fromInt(0xffF0EBEF),
            ),
            child: pw.Center(
              child: pw.SizedBox(
                width: 65,
                child: pw.Text(
                    truncateTextNew(
                        '$currencySymbol ${pdfModel.subTotalAmount.toStringAsFixed(2)}',
                        15),
                    style: commonTextStyle(
                      fontSize: 8,
                      color: const PdfColor.fromInt(0xff333333),
                      fontWeight: pw.FontWeight.normal,
                      font: boldFont,
                    ),
                    textAlign: pw.TextAlign.center,
                    maxLines: 2),
              ),
            )),
      ]),
    );
  }
}
