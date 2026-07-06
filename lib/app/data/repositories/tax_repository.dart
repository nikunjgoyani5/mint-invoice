import '../models/country_base_tax_model.dart';

import '../models/all_tax_model.dart';
import '../../../exports.dart';

class TaxRepository {
  static Future<AllTax> getAllTax({required String businessId}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.tax,
        queryParameters: {'businessId': businessId},
      );
      return AllTax.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createTax(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.tax, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateTax({
    required String taxId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.tax}/$taxId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteTax({required String taxID}) async {
    try {
      Response? res = await ApiController.delete('${ApiEndpoint.tax}/$taxID');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<CountryBaseTaxModel> getCountryBaseTax(
      {String? country}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.countryBaseTax,
        queryParameters: {'country': country},
      );
      return CountryBaseTaxModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<CountryBaseTaxModel> getAllInvLvlTax(
      {String? businessId}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.listInvLvlTax}$businessId',
      );
      return CountryBaseTaxModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createInvLvlTax(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.addInvLvlTax,
        data: data,
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateInvLvlTax({
    required String taxId,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.updateInvLvlTax}$taxId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteInvLvlTax({required String taxID}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.deleteInvLvlTax}/$taxID');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
