import '../../models/client_report_model.dart';

import '../../../../exports.dart';

class ClientReportRepository {
  static Future<ClientReportModel?> getAllClientReport(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.clientReport,
        queryParameters: {
          'businessId': id,
        },
      );
      return ClientReportModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createClientReport({
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log(data.toString());
    try {
      final res = await ApiController.post(
        '${ApiEndpoint.clientReport}?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateReport({
    required String clientReportId,
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log('Data :- ${data.toString()}');
    try {
      final res = await ApiController.patch(
        '${ApiEndpoint.clientReport}/$clientReportId?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteClientReport(
      {required String clientReportId, required ProgressLoader pl}) async {
    try {
      final res = await ApiController.delete(
          '${ApiEndpoint.clientReport}/$clientReportId');
      await pl.hide();
      return res;
    } catch (e) {
      await pl.hide();
      return Future.error(e);
    }
  }
}
