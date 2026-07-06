import '../../../exports.dart';
import '../models/waiter_model.dart';

class WaiterRepository {
  static Future<AllWaiterModel> getAllWaiter(
      {required String businessId}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.waiter,
        queryParameters: {'businessId': businessId},
      );
      return AllWaiterModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createWaiter(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.waiter, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateWaiter({
    required String waiterId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.waiter}/$waiterId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteWaiter({required String waiterId}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.waiter}/$waiterId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
