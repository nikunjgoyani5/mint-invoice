import '../../../exports.dart';
import '../models/all_type_invoice_data_model.dart';
import '../models/expense_model.dart';

class ExpenseRepository {
  static Future<ExpenseModel?> getAllExpenses({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getAllExpences,
        queryParameters: {'businessId': id},
      );
      return ExpenseModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<GetSingleExpenssModel?> getEspanssById(
      {required String expenssId}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.craeteExpences}/$expenssId',
      );
      return GetSingleExpenssModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createExpanse({
    String? businessDetail,
    String? expanseNumber,
    String? expenseDate,
    String? vendorName,
    String? category,
    String? date,
    String? isPaid,
    String? taxPercentage,
    String? amount,
    String? description,
    String? attachmentImage,
    String? currencySymbol,
    bool? isDuplicate,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.craeteExpences,
        data: {
          'business': businessDetail,
          if (isDuplicate != null) 'isDuplicate': isDuplicate,
          'expense_date': expenseDate,
          'date': date,
          'expense_number': expanseNumber,
          'tax_amount': amount,
          'vendor_name': vendorName,
          'categories': category,
          'is_paid': isPaid,
          'tax_percentage': taxPercentage,
          'description': description,
          if (attachmentImage != null)
            'thumbnail': await MultipartFile.fromFile(attachmentImage),
          // 'currency_symbol': currencySymbol,
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateExpanse({
    String? expenssID,
    String? businessDetail,
    String? expanseNumber,
    String? expenseDate,
    String? vendorName,
    String? category,
    String? date,
    String? isPaid,
    String? taxPercentage,
    String? amount,
    String? description,
    String? attachmentImage,
  }) async {
    try {
      Response? res = await ApiController.patch(
        ApiEndpoint.updateExpences + expenssID!,
        data: {
          'business': StorageService.getBusinessId(),
          if (expenseDate != null) 'expense_date': expenseDate,
          if (date != null) 'date': date,
          if (expanseNumber != null) 'expense_number': expanseNumber,
          if (amount != null) 'tax_amount': amount,
          if (vendorName != null) 'vendor_name': vendorName,
          if (category != null) 'categories': category,
          if (isPaid != null) 'is_paid': isPaid,
          if (taxPercentage != null) 'tax_percentage': taxPercentage,
          if (description != null) 'description': description,
          if (attachmentImage != null &&
              attachmentImage.isNotEmpty == true &&
              !attachmentImage.startsWith('http'))
            'thumbnail': await MultipartFile.fromFile(attachmentImage)

          /*if ((attachmentImage != null) &&
              (attachmentImage.startsWith('http') == false))
            'thumbnail': await MultipartFile.fromFile(attachmentImage),*/
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteExpense({required String expenseId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.craeteExpences}/$expenseId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
