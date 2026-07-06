import '../../../../exports.dart';

class FeedbackRepository {
  static Future<Response?> sendFeedbackApi({
    String? title,
    String? description,
  }) async {
    try {
      final res = await ApiController.post(
        ApiEndpoint.feedback,
        isFormdata: false,
        data: {'title': title, 'description': description},
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
