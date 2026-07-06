import '../../../exports.dart';

class SubscriptionRepository {
  static Future<Response?> updateSubscription(
      {required String originalAppUserId}) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.addSubscription,
        isFormdata: false,
        data: {'appUserId': originalAppUserId},
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> getSubscriptionStatus() async {
    try {
      Response? res = await ApiController.get(ApiEndpoint.checkSubscription);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
