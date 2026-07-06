import '../../../exports.dart';
import '../models/batch_model.dart';

class BatchAndExpiryRepository {
  static Future<BatchModel?> getProductWiseBatch(
      {required String id,
      required String productId,
      required String status}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.productBatch}/$productId',
        queryParameters: {'businessId': id, 'status': status},
      );
      return BatchModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createBatch({
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.batch,
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateBatch({
    required String batchID,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.batch}/$batchID',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteBatch({required String id}) async {
    try {
      Response? res = await ApiController.delete('${ApiEndpoint.batch}/$id');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
