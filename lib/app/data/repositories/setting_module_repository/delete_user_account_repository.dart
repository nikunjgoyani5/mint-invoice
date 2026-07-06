import '../../../../exports.dart';

class SettingsRepository {
  static Future<Response?> deleteUserAccount() async {
    try {
      Response<dynamic>? res = await ApiController.delete(ApiEndpoint.users);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
