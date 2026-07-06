import '../../models/gst_report_model.dart';

import '../../../../exports.dart';

class GstReportRepository {
  static Future<GstReportModel?> getAllGstReport({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.gstReport,
        queryParameters: {
          'businessId': id,
        },
      );
      return GstReportModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createGstReport({
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log(data.toString());
    try {
      final res = await ApiController.post(
        '${ApiEndpoint.gstReport}?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateReport({
    required String gstReportId,
    required Map<String, dynamic> data,
    required String reportType,
  }) async {
    log('Data :- ${data.toString()}');
    try {
      final res = await ApiController.patch(
        '${ApiEndpoint.gstReport}/$gstReportId?type=$reportType',
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteGstReport(
      {required String gstReportId, required ProgressLoader pl}) async {
    try {
      final res =
          await ApiController.delete('${ApiEndpoint.gstReport}/$gstReportId');
      await pl.hide();
      return res;
    } catch (e) {
      await pl.hide();
      return Future.error(e);
    }
  }
}
