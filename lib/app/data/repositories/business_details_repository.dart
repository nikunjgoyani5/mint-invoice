import 'dart:convert';

import '../../../exports.dart';
import '../models/request/business_details_request_model.dart';

class BusinessDetailsRepository {
  static Future<AllBusinessInfoResponseDto?> getAllBusinessDetails() async {
    try {
      Response? res = await ApiController.get(ApiEndpoint.businessDetails);

      return AllBusinessInfoResponseDto.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<BusinessInfo?> getBusinessDetails(
    String businessId,
  ) async {
    try {
      Response? res =
          await ApiController.get('${ApiEndpoint.businessDetails}/$businessId');
      return BusinessInfo.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> addBusinessDetails({
    String? name,
    String? email,
    String? website,
    String? fax,
    String? cell,
    String? taxId,
    String? tin,
    String? fssai,
    String? gst,
    String? mobileNumber,
    String? countryCode,
    String? industryType,
    String? template,
    String? numberOfEmployee,
    AnnualRevenues? annualRevenue,
    Address? address,
    String? file,
  }) async {
    try {
      return await ApiController.post(
        ApiEndpoint.businessDetails,
        data: {
          if (name != null) 'name': name,
          if (email != null) 'email': email,
          if (website != null) 'website': website,
          if (mobileNumber != null) 'mobileNumber': mobileNumber,
          if (gst != null) 'gstinNumber': gst,
          if (industryType != null) 'industryType': industryType,
          if (numberOfEmployee != null) 'numberOfEmployee': numberOfEmployee,
          if (annualRevenue != null) 'annualRevenue': jsonEncode(annualRevenue),
          if (address != null) 'address': jsonEncode(address),
          if (taxId != null) 'tax_id': taxId,
          if (countryCode != null) 'countryCode': countryCode,
          if (tin != null) 'tinNumber': tin,
          if (fssai != null) 'fssaiNumber': fssai,
          if (file != null) 'file': await MultipartFile.fromFile(file),
        },
      );
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<TemplateImagesResponse?> fetchTemplateImages() async {
    try {
      Response? response =
          await ApiController.get(ApiEndpoint.documentTemplates);
      return TemplateImagesResponse.fromJson(response?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateBusinessDetails({
    String? businessId,
    String? businessName,
    String? businessIdentiId,
    String? taxID,
    bool? isApplyTax,
    String? email,
    String? faxNumber,
    String? cellNumber,
    String? website,
    String? mobileNumber,
    String? currency,
    String? industryType,
    String? countryCode,
    String? address,
    String? gst,
    String? tin,
    String? fssai,
    String? logo,
    AnnualRevenues? annualRevenue,
  }) async {
    try {
      return await ApiController.patch(
          '${ApiEndpoint.businessDetails}/$businessId',
          data: {
            'business': StorageService.getBusinessId(),
            if (businessName != null) 'name': businessName,
            if (email != null) 'email': email,
            if (website != null) 'website': website,
            if (faxNumber != null) 'faxNumber': faxNumber,
            if (cellNumber != null) 'cellNumber': cellNumber,
            if (currency != null) 'currency': currency,
            if (businessIdentiId != null) 'business_id': businessIdentiId,
            if (taxID != null) 'tax_id': taxID,
            if (taxID != null) 'tax_id': taxID,
            if (isApplyTax != null) 'apply_tax': isApplyTax.toString(),
            if (mobileNumber != null) 'mobileNumber': mobileNumber,
            if (industryType != null) 'industryType': industryType,
            if (address != null) 'address': address,
            if (gst != null) 'gstinNumber': gst,
            if (tin != null) 'tinNumber': tin,
            if (fssai != null) 'fssaiNumber': fssai,
            if (annualRevenue != null)
              'annualRevenue': jsonEncode(annualRevenue),
            if (countryCode != null) 'countryCode': countryCode,
            if (logo != null && logo.startsWith('http') == false)
              'file': await MultipartFile.fromFile(logo),
          });
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteBusiness({required String businessID}) async {
    try {
      Response<dynamic>? res = await ApiController.delete(
          '${ApiEndpoint.businessDetails}/$businessID');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> removeBusinessImage(
      {required String businessID}) async {
    try {
      Response<dynamic>? res = await ApiController.patch(
        '${ApiEndpoint.businessDetails}/$businessID',
        isFormdata: false,
        data: {
          'logo': null,
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
