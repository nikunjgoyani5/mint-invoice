import '../../../exports.dart';
import '../models/all_purchase_return_model.dart';
import '../models/all_type_invoice_data_model.dart';

class PurchaseReturnRepository {
  static Future<AllPurchaseReturnModel> getAllPurchaseReturn(
      {required String businessId}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.purchaseReturn,
        queryParameters: {'businessId': businessId},
      );
      return AllPurchaseReturnModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<GetSinglePurchaseReturnModel> getPurchaseReturnById(
      {required String purchaseReturnId}) async {
    try {
      Response? res = await ApiController.get(
          '${ApiEndpoint.purchaseReturn}/$purchaseReturnId');
      return GetSinglePurchaseReturnModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createPurchaseReturn({
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.purchaseReturn, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updatePurchaseReturn({
    required String purchaseReturnId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.purchaseReturn}/$purchaseReturnId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deletePurchaseReturn(
      {required String purchaseReturnId, required ProgressLoader pl}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.purchaseReturn}/$purchaseReturnId');
      await pl.show();
      return res;
    } catch (e) {
      await pl.show();
      return Future.error(e);
    }
  }

  static Future<Response?> createDuplicatePurchaseReturn(
      {required String businessId, required String purchaseReturnID}) async {
    try {
      Response<dynamic>? res = await ApiController.post(
        ApiEndpoint.duplicatePurchaseReturn,
        data: {'businessId': businessId, 'purchaseId': purchaseReturnID},
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
