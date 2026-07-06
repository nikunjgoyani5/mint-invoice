import '../../../exports.dart';
import '../models/all_type_invoice_data_model.dart';
import '../models/estimate_list_response_model.dart';

class EstimateRepository {
  static Future<EstimatesModel?> getAllEstimates({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.estimate,
        queryParameters: {'businessId': id},
      );
      return EstimatesModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<GetSingleEstimateModel?> getEstimateById(
      {required String estimateId}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.estimate}/$estimateId',
      );
      return GetSingleEstimateModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createEstimate(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.estimate, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateEstimate({
    required Map<String, dynamic> data,
    required String estimateId,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.estimate}/$estimateId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deeteEstimate({required String estimateId}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.estimate}/$estimateId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDraftEstimate(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.draftEstimate, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateDraftEstimate(
      {required String estimateId, required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.patch(
          '${ApiEndpoint.draftEstimate}/$estimateId',
          data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteDraftEstimate(
      {required String estimateId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.draftEstimate}/$estimateId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDuplicateEstimate({
    required String businesssID,
    required String estimateId,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.duplicateEstimate,
        data: {'businessId': businesssID, 'estimateId': estimateId},
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
