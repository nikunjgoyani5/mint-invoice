import '../../../../exports.dart';
import '../../models/inventory_report_model.dart';

class InventoryReportRepository {
  static Future<InventoryReportModel?> getAllInventoryReport(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.inventoryReport,
        queryParameters: {
          'businessId': id,
        },
      );
      return InventoryReportModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createInventoryReport({
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log(data.toString());
    try {
      final res = await ApiController.post(
        '${ApiEndpoint.inventoryReport}?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateInventoryReport({
    required String inventoryReportId,
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log('Data :- ${data.toString()}');
    try {
      final res = await ApiController.patch(
        '${ApiEndpoint.inventoryReport}/$inventoryReportId?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteInventoryReport(
      {required String inventoryReportId, required ProgressLoader pl}) async {
    try {
      final res = await ApiController.delete(
          '${ApiEndpoint.inventoryReport}/$inventoryReportId');
      await pl.hide();
      return res;
    } catch (e) {
      await pl.hide();
      return Future.error(e);
    }
  }
}
