import '../models/chart_data_model.dart';

import '../models/type_wise_data_model.dart';
import '../models/dashdoard_model.dart';
import '../../../exports.dart';

class DashboardRepository {
  static Future<DashboardModel?> getAllDashboardData(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getDashboardData,
        queryParameters: {'businessId': id},
      );
      return DashboardModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<TypeWiseDataModel?> getTypeWiseInvoiceData(
      {required String id,
      required String type,
      required String date,
      String? searchVal = '',
      String? invType = '',
      String? startDate = '',
      String? endDate = '',
      required String page}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.getDashboardData}/$type',
        queryParameters: {
          'businessId': id,
          if (page != '') 'page': page,
          if (date != '') 'date': date,
          if (searchVal != '') 'search': searchVal,
          if (invType != '') 'invoiceStatus': invType,
          if (startDate != '') 'startDate': startDate,
          if (endDate != '') 'endDate': endDate,
        },
      );
      return TypeWiseDataModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<ChartDataModel?> getAllChartData(
      {required String id, required String filter}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.dashboardChart,
        queryParameters: {'businessId': id, 'search': filter},
      );
      return ChartDataModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }
}
