import '../../models/get_supports_model.dart';

import '../../../../exports.dart';

class GetSupportRepository {
  static Future<Response?> createSupport({
    String? email,
    String? subject,
    String? description,
    String? attachmentImage,
  }) async {
    try {
      final res = await ApiController.post(
        ApiEndpoint.createSupport,
        isFormdata: true,
        data: {
          'email': email,
          'subject': subject,
          'description': description,
          'businessId': StorageService.getBusinessId(),
          if (attachmentImage != null && attachmentImage != '')
            'attachments': await MultipartFile.fromFile(attachmentImage),
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<GetSupportModel?> getSupports(
      {required String businessId, required String status}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getSupport,
        queryParameters: {'businessId': businessId, 'status': status},
      );
      return GetSupportModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }
}
