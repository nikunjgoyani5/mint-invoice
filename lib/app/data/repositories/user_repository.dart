import '../../../exports.dart';

class UserRepository {
  static Future<Response?> getWithoutIAPUsingfeatureCount() async {
    try {
      Response? res = await ApiController.patch(
          ApiEndpoint.withoutIAPUsingFeatureCount,
          data: {});
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
