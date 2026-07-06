import '../models/unit_model.dart';

import '../../../exports.dart';
import '../models/all_product_reaponse.dart';

class ProductRepository {
  static Future<AllProductResponseModel?> getAllProductsOfBusiness(
      {required String id,
      required String searchVal,
      required String page}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.products,
        queryParameters: {
          'businessId': id,
          if (searchVal != '') 'title': searchVal,
          if (page != '') 'page': page,
        },
      );
      return AllProductResponseModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createProduct(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.products, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateProduct({
    required String productId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.products}/$productId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteProduct({required String productId}) async {
    try {
      Response<dynamic>? res =
          await ApiController.delete('${ApiEndpoint.products}/$productId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteProductOfCollection({
    required String collectionID,
    required Map<String, dynamic> data,
  }) async {
    try {
      /// NEEL * THIS IS FOR UNDERSTAND
      String url =
          '${ApiEndpoint.createCollection}/$collectionID/${ApiEndpoint.products}';
      log('DELETE PRODUCT FROM COLLECTION - $url');

      Response<dynamic>? res = await ApiController.delete(url, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<UnitModel?> getAllUnits() async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.unitList,
      );
      return UnitModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }
}
