import '../../../../exports.dart';
import '../../models/sales_report_model.dart';

class SalesReportRepository {
  static Future<SalesReportModel?> getAllSalesReport(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.salesReport,
        queryParameters: {
          'businessId': id,
        },
      );
      return SalesReportModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createSalesReport({
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    try {
      final res = await ApiController.post(
        '${ApiEndpoint.salesReport}?type=$reportType',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateReport({
    required String salesReportId,
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    try {
      final res = await ApiController.patch(
        '${ApiEndpoint.salesReport}/$salesReportId?type=$reportType',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteSalesReport(
      {required String salesReportId, required ProgressLoader pl}) async {
    try {
      final res = await ApiController.delete(
          '${ApiEndpoint.salesReport}/$salesReportId');
      await pl.hide();
      return res;
    } catch (e) {
      await pl.hide();
      return Future.error(e);
    }
  }
}
