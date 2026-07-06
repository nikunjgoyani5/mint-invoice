import '../../../../exports.dart';
import '../../models/payment_report_model.dart';

class PaymentReportRepository {
  static Future<PaymentReportModel?> getAllPaymentReport(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.paymentReport,
        queryParameters: {
          'businessId': id,
        },
      );
      return PaymentReportModel.fromJson(res?.data);
    } catch (e) {
      log('Get All Payment Report Error :- $e');
      return null;
    }
  }

  static Future<Response?> createPaymentReport({
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log(data.toString());
    try {
      final res = await ApiController.post(
        '${ApiEndpoint.paymentReport}?type=$reportType',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateReport({
    required String paymentReportId,
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    try {
      final res = await ApiController.patch(
        '${ApiEndpoint.paymentReport}/$paymentReportId?type=$reportType',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deletePaymentReport(
      {required String paymentReportId, required ProgressLoader pl}) async {
    try {
      final res = await ApiController.delete(
          '${ApiEndpoint.paymentReport}/$paymentReportId');
      await pl.hide();
      return res;
    } catch (e) {
      await pl.hide();
      return Future.error(e);
    }
  }
}
