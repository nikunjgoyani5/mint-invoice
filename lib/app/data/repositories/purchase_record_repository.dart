import '../models/all_purchase_record_model.dart';
import '../../../exports.dart';
import '../models/all_type_invoice_data_model.dart';

class PurchaseRecordRepository {
  static Future<AllPurchaseRecord> getAllPurchaseRecord(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.purchase,
        queryParameters: {'businessId': id},
      );
      return AllPurchaseRecord.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<GetSinglePurchaseModel> getPurchaseById(
      {required String purchaseId}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.purchase}/$purchaseId',
      );
      return GetSinglePurchaseModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<AllPurchaseRecord> getPurchaseDetail(
      {required String purchaseId}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.purchase}/$purchaseId',
      );
      return AllPurchaseRecord.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createPurchaseRecord(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.purchase, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updatePurchaseRecord({
    required Map<String, dynamic> data,
    required String id,
  }) async {
    try {
      Response? res =
          await ApiController.patch('${ApiEndpoint.purchase}/$id', data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deletePurchaseRecord(
      {required String purchaseRecordId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.purchase}/$purchaseRecordId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDraftPurchase(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.draftPurchaseOrder, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateDraftPurchase({
    required String purchaseId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.draftPurchaseOrder}/$purchaseId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteDraftPurchaseRecord(
      {required String purchaseRecordId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.draftPurchaseOrder}/$purchaseRecordId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDuplicatePurchaseOrder(
      {required String businessId, required String purchaseOrderId}) async {
    try {
      Response<dynamic>? res = await ApiController.post(
        ApiEndpoint.duplicatePurchaseOrder,
        data: {'businessId': businessId, 'purchaseId': purchaseOrderId},
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
