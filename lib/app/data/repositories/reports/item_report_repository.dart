import '../../models/item_report_model.dart';

import '../../../../exports.dart';

class ItemReportRepository {
  static Future<ItemReportModel?> getAllItemReport({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.itemReport,
        queryParameters: {
          'businessId': id,
        },
      );
      return ItemReportModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createItemReport({
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log(data.toString());
    try {
      final res = await ApiController.post(
        '${ApiEndpoint.itemReport}?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateReport({
    required String itemReportId,
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log('Data :- ${data.toString()}');
    try {
      final res = await ApiController.patch(
        '${ApiEndpoint.itemReport}/$itemReportId?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteItemReport(
      {required String itemReportId, required ProgressLoader pl}) async {
    try {
      final res =
          await ApiController.delete('${ApiEndpoint.itemReport}/$itemReportId');
      await pl.hide();
      return res;
    } catch (e) {
      await pl.hide();
      return Future.error(e);
    }
  }
}
