import '../models/request/service_collection_response_model.dart';
import '../../../exports.dart';

class ServiceCollectionRepository {
  static Future<AllServiceCollectioResponseModel> getAllCollectionOfService(
      {required String businessId}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.createServiceCollection,
        queryParameters: {'businessId': businessId},
      );
      return AllServiceCollectioResponseModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateCollectionOfService({
    required String collectionID,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.createServiceCollection}/$collectionID',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createCollectionOfService(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.createServiceCollection,
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteCollectionOfService(
      {required String collectionId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.createServiceCollection}/$collectionId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
