import '../../../exports.dart';
import '../models/signature_model.dart';

class SignatureRepository {
  static Future<SignatureModel> getAllSignature({
    required String id,
  }) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.createSignature,
        queryParameters: {
          'businessId': id,
        },
      );
      return SignatureModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createSignature({
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.createSignature,
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteSignature({required String id}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.createSignature}/$id');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
