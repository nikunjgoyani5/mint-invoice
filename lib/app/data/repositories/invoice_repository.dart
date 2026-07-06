import '../models/all_type_invoice_data_model.dart';

import '../../../exports.dart';
import '../models/invoice_list_response_model.dart';

class InvoiceRepository {
  static Future<InvoicesModel?> getAllInvoices({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getAllInvoices,
        queryParameters: {'businessId': id},
      );
      return InvoicesModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<GetSingleInvoiceModel?> getInvoicesById(
      {required String invoiceId}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.createInvoice}/$invoiceId',
      );
      return GetSingleInvoiceModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createInvoice({
    String? businessDetail,
    String? paymentDetail,
    String? invoiceNumber,
    String? invoicePrefix,
    String? client,
    String? productSubTotal,
    String? serviceSubTotal,
    String? productItems,
    String? serviceItems,
    String? discountAndChargeValue,
    String? subtotal,
    String? total,
    String? partialPayments,
    String? dueAmount,
    String? issueDate,
    String? invoiceStatus,
    String? dueDate,
    String? note,
    bool? isSelectedCashPaymentMethod,
    bool? isDuplicate,
    String? signatureImage,
    String? attachmentImage,
    String? invoiceUrl,
  }) async {
    log('businessDetail :- $businessDetail');
    try {
      Stream<List<int>>? stream;
      int? length;

      if (invoiceUrl != null) {
        File file = File(invoiceUrl);
        stream = file.openRead();
        length = await file.length();
      }

      Response? res = await ApiController.post(
        ApiEndpoint.createInvoice,
        data: {
          if (businessDetail != null) 'business': businessDetail,
          if (invoiceNumber != null) 'invoiceNumber': invoiceNumber,
          if (invoicePrefix != null) 'prefix': invoicePrefix,
          if (client != null) 'client': client,
          if (productItems != null) 'productItems': productItems,
          if (serviceItems != null) 'serviceItems': serviceItems,
          if (subtotal != null) 'subtotal': subtotal,
          if (discountAndChargeValue != null)
            'discountAndChargeValue': discountAndChargeValue,
          if (partialPayments != null) 'partialPayments': partialPayments,
          if (dueAmount != null) 'dueAmount': dueAmount,
          if (issueDate != null) 'issueDate': issueDate,
          if (dueDate != null) 'dueDate': dueDate,
          if (note != null) 'note': note,
          if (total != null) 'total': total,
          if (invoiceStatus != null) 'invoiceStatus': invoiceStatus,
          if (paymentDetail != null) 'paymentDetail': paymentDetail,
          if (serviceSubTotal != null) 'serviceSubTotal': serviceSubTotal,
          if (productSubTotal != null) 'productSubTotal': productSubTotal,
          if (isSelectedCashPaymentMethod != null)
            'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
          if (isDuplicate != null) 'isDuplicate': isDuplicate,
          if (attachmentImage != null)
            if (attachmentImage.startsWith('http') == false)
              'attachmentImage': await MultipartFile.fromFile(attachmentImage),
          if (signatureImage != null && signatureImage.isNotEmpty)
            'signatureImage': signatureImage,
          if (invoiceUrl != null && invoiceUrl.isNotEmpty)
            // 'InvoiceUrl': await MultipartFile.fromFile(invoiceUrl),
            'InvoiceUrl': MultipartFile(stream!, length!,
                filename: 'invoice.pdf',
                contentType: DioMediaType.parse('application/pdf')),
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateInvoice({
    String? invoiceID,
    String? businessDetail,
    String? paymentDetail,
    String? invoiceNumber,
    String? invoicePrefix,
    String? client,
    String? productSubTotal,
    String? serviceSubTotal,
    String? productItems,
    String? serviceItems,
    String? discountAndChargeValue,
    String? subtotal,
    String? total,
    String? partialPayments,
    String? dueAmount,
    String? issueDate,
    String? dueDate,
    String? note,
    String? invoiceStatus,
    bool? isSelectedCashPaymentMethod,
    String? signatureImage,
    String? attachmentImage,
    String? invoiceUrl,
  }) async {
    try {
      Stream<List<int>>? stream;
      int? length;

      if (invoiceUrl != null) {
        File file = File(invoiceUrl);
        stream = file.openRead();
        length = await file.length();
      }

      Response? res = await ApiController.patch(
        ApiEndpoint.updateInvoice + invoiceID!,
        data: {
          if (businessDetail != null) 'business': businessDetail,
          if (invoiceNumber != null) 'invoiceNumber': invoiceNumber,
          if (invoicePrefix != null) 'prefix': invoicePrefix,
          if (client != null) 'client': client,
          if (productItems != null) 'productItems': productItems,
          if (serviceItems != null) 'serviceItems': serviceItems,
          if (subtotal != null) 'subtotal': subtotal,
          if (discountAndChargeValue != null)
            'discountAndChargeValue': discountAndChargeValue,
          if (partialPayments != null) 'partialPayments': partialPayments,
          if (dueAmount != null) 'dueAmount': dueAmount,
          if (issueDate != null) 'issueDate': issueDate,
          if (dueDate != null) 'dueDate': dueDate,
          if (note != null) 'note': note,
          if (total != null) 'total': total,
          if (paymentDetail != null) 'paymentDetail': paymentDetail,
          if (serviceSubTotal != null) 'serviceSubTotal': serviceSubTotal,
          if (productSubTotal != null) 'productSubTotal': productSubTotal,
          if (isSelectedCashPaymentMethod != null)
            'isSelectedCashPaymentMethod': isSelectedCashPaymentMethod,
          if (invoiceStatus != null) 'invoiceStatus': invoiceStatus,
          if (attachmentImage != null)
            if (attachmentImage.startsWith('http') == false)
              'attachmentImage': await MultipartFile.fromFile(attachmentImage),
          if (signatureImage != null && signatureImage.isNotEmpty)
            'signatureImage': signatureImage,
          if (invoiceUrl != null && invoiceUrl.isNotEmpty)
            // 'InvoiceUrl': await MultipartFile.fromFile(invoiceUrl,
            //     contentType: DioMediaType.parse('application/pdf')),
            'InvoiceUrl': MultipartFile(stream!, length!,
                filename: 'invoice.pdf',
                contentType: DioMediaType.parse('application/pdf')),
        },
      );

      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteInvoice({required String invoiceId}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.createInvoice}/$invoiceId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDraftInvoice(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.draftInvoice, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateDraftInvoice({
    required String invoiceId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.draftInvoice}/$invoiceId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteDraftInvoice(
      {required String invoiceId}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.draftInvoice}/$invoiceId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDuplicateInvoice({
    required String businessID,
    required String invoiceId,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.duplicateInvoice,
        data: {'businessId': businessID, 'invoiceId': invoiceId},
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
