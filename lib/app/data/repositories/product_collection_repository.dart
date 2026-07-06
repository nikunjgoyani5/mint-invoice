import '../../../exports.dart';
import '../models/product_collection_response_model.dart';

class ProductCollectionRepository {
  static Future<AllProductCollectionResponseModel?> getAllCollection(
      {required String businessId}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.createProductCollection,
        queryParameters: {'businessId': businessId},
      );
      return AllProductCollectionResponseModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createCollection(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.post(
          ApiEndpoint.createProductCollection,
          data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateCollection({
    required String collectionId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.createProductCollection}/$collectionId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteCollection(
      {required String collectionId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.createCollection}/$collectionId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
