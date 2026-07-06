import '../../../exports.dart';
import '../models/all_clients_of_business_response_model.dart';
import '../models/client_detail_model.dart';
import '../models/ledger_data_model.dart';

class ClientsRepository {
  static Future<AllClientsOfBusinessDTO?> getAllClientsOfBusiness(
      {required String id, String? searchQuery}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.clients,
        queryParameters: {
          'searchQuery': searchQuery,
          'businessId': id,
        },
      );
      return AllClientsOfBusinessDTO.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<ClientDetailModel?> getClientDetails(
      {required String clientId}) async {
    try {
      Response? res =
          await ApiController.get('${ApiEndpoint.clients}/$clientId');
      return ClientDetailModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createClient(
      {required List<ClientRequestModel> clientList,
      required String businessId}) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.clients,
          data: {
            'business': businessId,
            'clients': clientList,
          },
          isFormdata: false);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateClient(
      {required String clientId, required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.clients}/$clientId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteClient({required String clientId}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.clients}/$clientId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<LedgerList?> getLedgers({required String clientId}) async {
    try {
      Response<dynamic>? res =
          await ApiController.get('${ApiEndpoint.clientPayment}/$clientId');
      LedgerList ledgers = LedgerList.fromJson(res?.data);
      return ledgers;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createPayOut({
    required Map<String, dynamic> data,
  }) async {
    try {
      Response<dynamic>? res = await ApiController.post(
        ApiEndpoint.clientPaymentOut,
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createPayIn({
    required Map<String, dynamic> data,
  }) async {
    try {
      Response<dynamic>? res = await ApiController.post(
        ApiEndpoint.clientPaymentIn,
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
