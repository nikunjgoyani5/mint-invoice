import '../../../exports.dart';
import '../models/debit_note_model.dart';

class DebitNoteRepository {
  static Future<DebitNoteModel?> getAllDebitNote({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getDebitNote,
        queryParameters: {
          'businessId': id,
        },
      );
      return DebitNoteModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDebitNote({
    String? businessDetail,
    String? debitNoteNumber,
    String? client,
    String? productSubTotal,
    String? serviceSubTotal,
    String? productItems,
    String? serviceItems,
    String? discountAndChargeValue,
    String? subtotal,
    String? total,
    String? partialPayments,
    String? debitNoteDate,
    String? note,
  }) async {
    log('signatureImage :- $businessDetail');
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.createDebitNote,
        data: {
          'businessDetail': businessDetail,
          'debitNoteNumber': debitNoteNumber,
          'client': client,
          'productItems': productItems,
          'serviceItems': serviceItems,
          'subtotal': subtotal,
          'discountAndChargeValue': discountAndChargeValue,
          'debitNoteDate': debitNoteDate,
          'note': note,
          'total': total,
          'serviceSubTotal': serviceSubTotal,
          'productSubTotal': productSubTotal,
          'partialPayments': partialPayments
        },
      );
      log('Response Messaghe :- ${res?.statusMessage.toString()}');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateDebitNote({
    String? debitNoteId,
    String? businessDetail,
    String? debitNoteNumber,
    String? client,
    String? productSubTotal,
    String? serviceSubTotal,
    String? productItems,
    String? serviceItems,
    String? discountAndChargeValue,
    String? subtotal,
    String? total,
    String? partialPayments,
    String? debitNoteDate,
    String? note,
  }) async {
    log('signatureImage :- $businessDetail');
    try {
      Response? res = await ApiController.patch(
        ApiEndpoint.updateDebitNote + debitNoteId!,
        data: {
          if (businessDetail != null) 'businessDetail': businessDetail,
          if (debitNoteNumber != null) 'debitNoteNumber': debitNoteNumber,
          if (client != null) 'client': client,
          if (productItems != null) 'productItems': productItems,
          if (serviceItems != null) 'serviceItems': serviceItems,
          if (subtotal != null) 'subtotal': subtotal,
          if (discountAndChargeValue != null)
            'discountAndChargeValue': discountAndChargeValue,
          if (debitNoteDate != null) 'debitNoteDate': debitNoteDate,
          if (note != null) 'note': note,
          if (total != null) 'total': total,
          if (serviceSubTotal != null) 'serviceSubTotal': serviceSubTotal,
          if (productSubTotal != null) 'productSubTotal': productSubTotal,
          // 'partialPayments': partialPayments
        },
      );
      log('Response Messaghe :- ${res?.statusMessage.toString()}');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static deleteDebitNote(
      {required debitNoteId, required ProgressLoader pl}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.createDebitNote}/$debitNoteId');
      await pl.hide();
      return res;
    } catch (e) {
      await pl.hide();
      return Future.error(e);
    }
  }
}
