import '../../../exports.dart';
import '../models/payment_out_model.dart';

class PaymentOutRepository {
  static Future<PaymentOutModel?> getAllPaymentOut({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getPaymentOut,
        queryParameters: {
          'businessId': id,
        },
      );
      return PaymentOutModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createPaymentOut({
    String? business,
    String? paymentOutNumber,
    String? supplier,
    String? total,
    String? paymentMethod,
    bool? isCashSelected,
    String? transactionId,
    String? note,
    bool? isDuplicate,
    String? purchaseId,
    bool? isPaid,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.createPaymentOut,
        data: {
          'business': business,
          if (isDuplicate != null) 'isDuplicate': isDuplicate,
          'paymentOutNumber': paymentOutNumber,
          'supplier': supplier,
          'amount': total,
          'paymentMethods': paymentMethod,
          'purchase': purchaseId,
          'isPaid': isPaid,
          'isSelectedCashPaymentMethod': isCashSelected,
          if (transactionId != null && transactionId.isNotEmpty)
            'transactionId': transactionId,
          if (note != null) 'note': note,
        },
      );
      log('Response Messaghe :- ${res?.statusMessage.toString()}');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updatePaymentOut({
    String? paymentOutID,
    String? business,
    String? paymentOutNumber,
    String? supplier,
    String? total,
    String? paymentMethod,
    bool? isCashSelected,
    String? transactionId,
    String? note,
  }) async {
    try {
      Response? res = await ApiController.patch(
        ApiEndpoint.updatePaymentOut + paymentOutID!,
        data: {
          if (business != null) 'business': business,
          if (paymentOutNumber != null) 'paymentOutNumber': paymentOutNumber,
          if (supplier != null) 'supplier': supplier,
          if (total != null) 'amount': total,
          if (paymentMethod != null) 'paymentMethods': paymentMethod,
          if (isCashSelected != null)
            'isSelectedCashPaymentMethod': isCashSelected,
          if (transactionId != null && transactionId.isNotEmpty)
            'transactionId': transactionId,
          if (note != null) 'note': note,
        },
      );
      log('Response Messaghe :- ${res?.statusMessage.toString()}');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static deletePaymentOut({required paymentOutId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.createPaymentOut}/$paymentOutId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  /// CREATE DUPLICATE PAYMENT OUT
  static Future<Response?> createDuplicatePaymentOut(
      {required String paymentOutID}) async {
    try {
      Response<dynamic>? res = await ApiController.post(
        ApiEndpoint.duplicatePaymentOut,
        data: {'paymentOutId': paymentOutID},
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
