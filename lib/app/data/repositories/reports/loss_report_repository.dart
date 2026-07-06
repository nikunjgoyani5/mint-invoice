import '../../models/loss_report_model.dart';

import '../../../../exports.dart';

class LossReportRepository {
  static Future<LossReportModel?> getAllLossReport({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.lossReport,
        queryParameters: {
          'businessId': id,
        },
      );
      return LossReportModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createLossReport({
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log(data.toString());
    try {
      final res = await ApiController.post(
        '${ApiEndpoint.lossReport}?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateReport({
    required String lossReportId,
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log('Data :- ${data.toString()}');
    try {
      final res = await ApiController.patch(
        '${ApiEndpoint.lossReport}/$lossReportId?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteLossReport(
      {required String lossReportId, required ProgressLoader pl}) async {
    try {
      final res =
          await ApiController.delete('${ApiEndpoint.lossReport}/$lossReportId');
      await pl.hide();
      return res;
    } catch (e) {
      await pl.hide();
      return Future.error(e);
    }
  }
}
