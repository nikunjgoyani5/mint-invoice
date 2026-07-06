import '../models/all_service_response_model.dart';
import '../../../exports.dart';

class ServiceRepository {
  static Future<AllServiceResponseModel> getAllServicesOfBusiness(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.services,
        queryParameters: {'businessId': id},
      );
      return AllServiceResponseModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createService(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.services,
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateService({
    required String serviceId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.services}/$serviceId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteService({required String serviceId}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.services}/$serviceId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteServiceOfCollection({
    required String collectionID,
    required Map<String, dynamic> data,
  }) async {
    try {
      /// NEEL * THIS IS FOR UNDERSTAND
      String url =
          '${ApiEndpoint.createServiceCollection}/$collectionID/${ApiEndpoint.services}';
      log('DELETE SERVICE FROM COLLECTION - $url');

      Response<dynamic>? res = await ApiController.delete(url, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
