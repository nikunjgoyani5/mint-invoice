import '../../../exports.dart';
import '../models/payment_method_details_response_model.dart';

class PaymentDetailsRepository {
  static Future<Response?> createPaymentMethod({
    String? business,
    String? type,
    Map<String, dynamic>? paymentDetails,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.createPaymentMethod,
        data: {
          'business': business,
          'type': type,
          if (type == 'bank transfer') 'bankTransfer': paymentDetails,
          if (type == 'paypal') 'paypal': paymentDetails,
          if (type == 'cheque') 'cheque': paymentDetails,
          if (type == 'other') 'otherPayments': paymentDetails,
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<PaymentMethodDetailsModel?> getAllPaymentMethod(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getAllPaymentMethod,
        queryParameters: {
          'businessId': id,
        },
      );
      return PaymentMethodDetailsModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updatePaymentMethod({
    required String paymentMethodId,
    String? business,
    String? type,
    required Map<String, dynamic> paymentDetails,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.updatePaymentMethod}/$paymentMethodId',
        data: {
          'business': business,
          'type': type,
          if (type == 'bank transfer') 'bankTransfer': paymentDetails,
          if (type == 'paypal') 'paypal': paymentDetails,
          if (type == 'cheque') 'cheque': paymentDetails,
          if (type == 'other') 'otherPayments': paymentDetails,
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deletePaymentMethod(
      {required String paymentMethodId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.createPaymentMethod}/$paymentMethodId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
