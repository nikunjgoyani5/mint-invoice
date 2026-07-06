import '../../../exports.dart';
import '../models/table_model.dart';

class TableRepository {
  static Future<AllTableModel> getAllTable({required String businessId}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.table,
        queryParameters: {'businessId': businessId},
      );
      return AllTableModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createTable(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.table, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateTable({
    required String tableId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.table}/$tableId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteTable({required String tableId}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.table}/$tableId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
