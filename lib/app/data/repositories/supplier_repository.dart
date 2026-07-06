import '../../../exports.dart';
import '../models/supplier_detail_model.dart';
import '../models/supplier_model.dart';

class SupplierRepository {
  static Future<SupplierModel> getAllBusinessSupplier(
      {required String id, String? searchQuery}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.supplier,
        queryParameters: {
          'searchQuery': searchQuery,
          'businessId': id,
        },
      );
      return SupplierModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createSupplier({
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.supplier,
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateSupplier(
      {required String supplierId, required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.supplier}/$supplierId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteSupplier({required String supplierId}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.supplier}/$supplierId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<SupplierDetailModel> getSupplierDetail(
      {required String supplierId}) async {
    try {
      Response? res =
          await ApiController.get('${ApiEndpoint.supplier}/$supplierId');
      return SupplierDetailModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }
}
