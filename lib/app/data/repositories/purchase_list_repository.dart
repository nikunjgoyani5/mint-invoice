import '../../../exports.dart';
import '../models/purchase_list_model.dart';

class PurchaseListRepository {
  static Future<PurchaseListModel> getAllPurchaseList(
      {required String id}) async {
    try {
      final res = await ApiController.get(
        ApiEndpoint.getPurchaseList,
        queryParameters: {
          'businessId': id,
        },
      );
      return PurchaseListModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createPurchaseList({
    String? business,
    String? purchaseListNumber,
    String? supplier,
    String? productSubTotal,
    // String? serviceSubTotal,
    String? productItems,
    // String? serviceItems,
    // String? discountAndChargeValue,
    String? subtotal,
    String? total,
    String? status,
    // String? dueDate,
    String? purchaseOrderDate,
    String? note,
    bool? isDuplicate,
  }) async {
    try {
      final res = await ApiController.post(
        ApiEndpoint.createPurchaseList,
        data: {
          'business': business,
          if (isDuplicate != null) 'isDuplicate': isDuplicate,
          'purchaseOrderDate': purchaseOrderDate,
          'purchaseListNumber': purchaseListNumber,
          'supplier': supplier,
          'productItems': productItems,
          'productSubTotal': productSubTotal,
          'subtotal': subtotal,
          'total': total,
          'note': note,
          'status': status
          // 'serviceItems': serviceItems,
          // 'discountAndChargeValue': discountAndChargeValue,
          // 'dueDate': dueDate,
          // 'issueDate': issueDate,
          // 'serviceSubTotal': serviceSubTotal,
        },
      );
      log('Response? Messaghe :- ${res?.statusMessage.toString()}');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updatePurchaseList({
    String? purchaseListID,
    String? businessDetail,
    String? purchaseListNumber,
    String? supplier,
    String? productSubTotal,
    // String? serviceSubTotal,
    String? productItems,
    // String? serviceItems,
    // String? discountAndChargeValue,
    String? subtotal,
    String? total,
    // String? dueDate,
    String? purchaseOrderDate,
    String? note,
    String? status,
    // bool? isPaid,
  }) async {
    try {
      final res = await ApiController.patch(
        ApiEndpoint.updatePurchaseList + purchaseListID!,
        data: {
          if (businessDetail != null) 'business': businessDetail,
          if (purchaseListNumber != null)
            'purchaseListNumber': purchaseListNumber,
          if (supplier != null) 'supplier': supplier,
          if (productItems != null) 'productItems': productItems,
          // if (serviceItems != null) 'serviceItems': serviceItems,
          if (subtotal != null) 'subtotal': subtotal,
          // if (discountAndChargeValue != null)
          //   'discountAndChargeValue': discountAndChargeValue,
          // if (dueDate != null) 'dueDate': dueDate,
          if (purchaseOrderDate != null) 'purchaseOrderDate': purchaseOrderDate,
          if (note != null) 'note': note,
          if (total != null) 'total': total,
          // if (serviceSubTotal != null) 'serviceSubTotal': serviceSubTotal,
          if (productSubTotal != null) 'productSubTotal': productSubTotal,
          if (status != null) 'status': status,
          // if (isPaid != null) 'isPaid': isPaid,
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static deletePurchaseList({required purchaseListId}) async {
    try {
      final res = await ApiController.delete(
          '${ApiEndpoint.getPurchaseList}/$purchaseListId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDraftPurchaseList(
      {required Map<String, dynamic> data}) async {
    try {
      final res = await ApiController.post(
        ApiEndpoint.draftPurchaseList,
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateDraftPurchaseList({
    required String purchaseListId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final res = await ApiController.patch(
        '${ApiEndpoint.draftPurchaseList}/$purchaseListId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteDraftPurchaseList({required String id}) async {
    try {
      final res =
          await ApiController.delete('${ApiEndpoint.draftPurchaseList}/$id');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDuplicatePurchaseList(
      {required String purchaseListID}) async {
    try {
      Response<dynamic>? res = await ApiController.post(
        ApiEndpoint.duplicatePurchaseList,
        data: {'purchaseId': purchaseListID},
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
