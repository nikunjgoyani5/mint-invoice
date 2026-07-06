import '../../../exports.dart';
import '../models/product_collection_response_model.dart';
import '../models/quick_bill_draft_model.dart';
import '../models/quick_bill_history_model.dart';

class QuickBillRepository {
  static Future<AllProductCollectionResponseModel> getEasyCollection(
      {required String businessId}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.easyProductCollection,
        queryParameters: {'businessId': businessId},
      );
      return AllProductCollectionResponseModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<QuickBillDraftModel> getQuickBillDraftList(
      {required String businessId}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.quickBillDraftList,
        queryParameters: {'businessId': businessId},
      );
      return QuickBillDraftModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createQuickBill({
    String? businessDetail,
    List<Map<String, dynamic>>? productItems,
    num? subtotal,
    num? total,
    String? note,
    num? items,
    String? discountType,
    num? discountValue,
    String? taxLabel,
    num? taxValue,
    String? orderType,
    String? waiterName,
    String? tableNumber,
    String? paidBy,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.quickBill,
        data: {
          'business': businessDetail,
          'products': productItems,
          'subTotal': subtotal,
          if (discountValue != null)
            'discount': {'type': discountType, 'value': discountValue},
          'taxes': {'label': taxLabel, 'value': taxValue},
          'total': total,
          'items': items,
          'orderType': orderType,
          if (paidBy != null) 'paidBy': paidBy,
          if (tableNumber != null) 'tableNumber': tableNumber,
          if (waiterName != null) 'waiterName': waiterName,
          if (note != null) 'note': note,
        },
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> draftQuickBill({
    String? businessDetail,
    List<Map<String, dynamic>>? productItems,
    String? subtotal,
    String? total,
    String? note,
    String? items,
    String? discountType,
    String? discountValue,
    String? taxLabel,
    String? taxValue,
    String? orderType,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.draftQuickBill,
        data: {
          if (businessDetail != null) 'business': businessDetail,
          if (productItems != null) 'products': productItems,
          if (subtotal != null) 'subTotal': subtotal,
          if (discountValue != null && discountType != null)
            'discount': {'type': discountType, 'value': discountValue},
          if (taxValue != null && taxLabel != null)
            'taxes': {'label': taxLabel, 'value': taxValue},
          if (total != null) 'total': total,
          if (items != null) 'items': items,
          if (orderType != null) 'orderType': orderType,
          if (note != null) 'note': note,
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateDraftQuickBill({
    String? billId,
    String? businessDetail,
    List<Map<String, dynamic>>? productItems,
    String? subtotal,
    String? total,
    String? note,
    String? items,
    String? discountType,
    String? discountValue,
    String? taxLabel,
    String? taxValue,
    String? orderType,
  }) async {
    try {
      Response? res = await ApiController.patch(
        ApiEndpoint.updateDraftQuickBill + billId!,
        data: {
          if (businessDetail != null) 'business': businessDetail,
          if (productItems != null) 'products': productItems,
          if (subtotal != null) 'subTotal': subtotal,
          if (discountValue != null && discountType != null)
            'discount': {'type': discountType, 'value': discountValue},
          if (taxValue != null && taxLabel != null)
            'taxes': {'label': taxLabel, 'value': taxValue},
          if (total != null) 'total': total,
          if (items != null) 'items': items,
          if (orderType != null) 'orderType': orderType,
          if (note != null) 'note': note,
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<QuickBillHistoryModel> getQuickBillHistoryList(
      {required String businessId,
      required String date,
      required String page}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.quickBillHistoryList,
        queryParameters: {
          'businessId': businessId,
          'date': date,
          'page': page,
          'row': '10'
        },
      );
      return QuickBillHistoryModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }
}
