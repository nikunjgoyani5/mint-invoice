import '../../../exports.dart';
import '../models/all_sales_return_model.dart';
import '../models/get_single_sales_return_model.dart';

class SalesReturnRepository {
  static Future<AllSalesReturnModel> getAllSalesReturn(
      {required String businessId}) async {
    try {
      Response? res = await ApiController.get(ApiEndpoint.salesReturn,
          queryParameters: {'businessId': businessId});
      return AllSalesReturnModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<GetSingleSalesReturnModel> getSalesReturnById(
      {required String salesReturnId}) async {
    try {
      Response? res =
          await ApiController.get('${ApiEndpoint.salesReturn}/$salesReturnId');
      return GetSingleSalesReturnModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createSalesReturn({
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.salesReturn,
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateSalesReturn({
    required String salesReturnId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.salesReturn}/$salesReturnId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteSalesReturn({
    required String salesReturnId,
  }) async {
    try {
      Response? res = await ApiController.delete(
        '${ApiEndpoint.salesReturn}/$salesReturnId',
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDuplicateSalesReturn({
    required String businessId,
    required String salesReturnID,
  }) async {
    try {
      Response<dynamic>? res = await ApiController.post(
        ApiEndpoint.duplicateSalesReturn,
        data: {'businessId': businessId, 'salesId': salesReturnID},
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
