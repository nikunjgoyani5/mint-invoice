import '../../../exports.dart';

class CommonRepository {
  static Future<Response?> invoicePreview({
    required Map<String, dynamic> data,
    required String apiEndPoint,
  }) async {
    try {
      Response? res = await ApiController.post(
        apiEndPoint,
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
