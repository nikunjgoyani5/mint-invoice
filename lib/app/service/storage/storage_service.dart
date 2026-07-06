import 'package:get_storage/get_storage.dart';

import '../../app_controller/app_controller.dart';
import '../../data/models/request/business_details_request_model.dart';
import 'storage_key.dart';

class StorageService {
  static final storage = GetStorage();

  // Method for Store token
  static void storeToken(String? token) {
    //if tokne is null then remove it
    if (token == null) {
      storage.remove(StorageKeys.token);
      return;
    }
    //else store it
    storage.write(StorageKeys.token, token);
  }

  // Method for get token
  static String? getToken() {
    return storage.read(StorageKeys.token);
  }

  // Method for get Email
  static String? getEmail() {
    return storage.read(StorageKeys.email);
  }

  static void saveEmail(String email) {
    storage.write(StorageKeys.email, email);
  }

  // Method for remove token
  static void removeToken() {
    storage.remove(StorageKeys.token);
  }

  // Method for save boolean for aknowladge that user created business details
  static void saveIsBusinessCreated(bool isBusinessCreated) {
    storage.write(StorageKeys.isBusinessCreated, isBusinessCreated);
  }

  // Method for get boolean for aknowladge that user created business details
  static bool getIsBusinessCreated() {
    return storage.read(StorageKeys.isBusinessCreated) ?? false;
  }

  static void savefontStyle(String fontStyle) {
    storage.write(StorageKeys.fontStyle, fontStyle);
  }

  static String getfontStyle() {
    return storage.read(StorageKeys.fontStyle) ?? 'Poppins';
  }

  static void savePin(String pin) {
    storage.write(StorageKeys.pin, pin);
  }

  static String getPin() {
    return storage.read(StorageKeys.pin) ?? '0';
  }

  static void saveBioMetricToUnlock(bool pinToUnlock) {
    storage.write(StorageKeys.bioMetricToUnlock, pinToUnlock);
  }

  static bool getBioMetricToUnlock() {
    return storage.read(StorageKeys.bioMetricToUnlock) ?? false;
  }

  static void saveUsePinToUnlock(bool usePinToUnlock) {
    storage.write(StorageKeys.usePinToUnlock, usePinToUnlock);
  }

  static bool getUsePinToUnlock() {
    return storage.read(StorageKeys.usePinToUnlock) ?? false;
  }

  static void saveBusinessId(String businessId) {
    storage.write(StorageKeys.businessID, businessId);
  }

  static String getBusinessId() {
    return storage.read(StorageKeys.businessID) ?? '';
  }

  static void saveAppOpenTime(int appOpenTime) {
    storage.write(StorageKeys.appOpenTime, appOpenTime);
  }

  static int getAppOpenTime() {
    return storage.read(StorageKeys.appOpenTime) ?? 0;
  }

  static void saveIsIntro(bool isIntro) {
    storage.write(StorageKeys.isIntro, isIntro);
  }

  static bool getIsIntro() {
    return storage.read(StorageKeys.isIntro) ?? true;
  }

  static bool getCreateNewTutShow() {
    return storage.read(StorageKeys.isCreateNewTutShow) ?? true;
  }

  static void setCreateNewTutShow(bool isCreateNewTut) {
    storage.write(StorageKeys.isCreateNewTutShow, isCreateNewTut);
  }

  static bool getCreateNewProductTutShow() {
    return storage.read(StorageKeys.isNewProductTutShow) ?? true;
  }

  static void setCreateNewProductTutShow(bool isCreateNewProductTut) {
    storage.write(StorageKeys.isNewProductTutShow, isCreateNewProductTut);
  }

  static bool getCreateNewInvoiceTutShow() {
    return storage.read(StorageKeys.isNewInvoiceTutShow) ?? true;
  }

  static void setCreateNewInvoiceTutShow(bool isCreateNewInvoiceTut) {
    storage.write(StorageKeys.isNewInvoiceTutShow, isCreateNewInvoiceTut);
  }

  // Method for get subscription status
  static bool? getSubStatus() {
    return storage.read(StorageKeys.isSubScribed) ?? false;
  }

  static void saveSubStatus(bool status) {
    storage.write(StorageKeys.isSubScribed, status);
  }

  /// set user credentials
  static void saveIsRemember(bool isRemember) {
    storage.write(StorageKeys.isRemember, isRemember);
  }

  static bool getIsRemember() {
    return storage.read(StorageKeys.isRemember) ?? false;
  }

  static void saveUserEmail(String userEmail) {
    storage.write(StorageKeys.userEmail, userEmail);
  }

  static String getUserEmail() {
    return storage.read(StorageKeys.userEmail) ?? '';
  }

  static void saveUserPass(String userPass) {
    storage.write(StorageKeys.password, userPass);
  }

  static String getUserRole() {
    return storage.read(StorageKeys.userRole) ?? '';
  }

  static void saveUserRole(String userRole) {
    storage.write(StorageKeys.userRole, userRole);
  }

  static String getUserPass() {
    return storage.read(StorageKeys.password) ?? '';
  }

  /// SAVE CURRENCY IN LOCAL
  static void saveCurrency({
    required String currencySymbol,
    required String currencyCode,
  }) {
    storage.write(
      StorageKeys.currency,
      InvoiceCurrency(symbol: currencySymbol, code: currencyCode).toJson(),
    );
  }

  /// GET CURRENCY ICON & CODE SAPERATELY
  static InvoiceCurrency? getCurrency() {
    Map<String, dynamic>? data = storage.read(StorageKeys.currency);
    if (data != null) {
      InvoiceCurrency? currency = InvoiceCurrency.fromJson(data);
      return currency;
    } else {
      return InvoiceCurrency();
    }
  }

  /// GET CURRENCY & CODE BOTH
  /// CURRENCY ICON & CODE EKSATHE MALSE
  static String? getCurrencyIconAndCode() {
    Map<String, dynamic>? data = storage.read(StorageKeys.currency);
    if (data != null) {
      InvoiceCurrency? currency = InvoiceCurrency.fromJson(data);
      String currencyIconAndCode = '${currency.symbol} ${currency.code}';
      return currencyIconAndCode;
    } else {
      return '';
    }
  }

  static bool? getRateStatus() {
    bool? data = storage.read(StorageKeys.hasRate);
    return data ?? false;
  }

  static saveRateStatus(bool val) {
    storage.write(StorageKeys.hasRate, val);
  }

  static String getTemplateId() {
    return storage.read(StorageKeys.templateId) ?? '1';
  }

  static void saveSelectedTempId(String tempId) {
    storage.write(StorageKeys.selectedTemplateId, tempId);
  }

  static String getSelectedTemplateId() {
    return storage.read(StorageKeys.selectedTemplateId) ??
        '${appController.selectedTempleteIndex}';
  }

  static void saveWithoutIAPUsingFeatureCount(int count) {
    storage.write(StorageKeys.withoutIAPUsingFeatureCount, count);
  }

  static int getWithoutIAPUsingFeatureCount() {
    return storage.read(StorageKeys.withoutIAPUsingFeatureCount) ?? 0;
  }

  static void saveUserGenerateFirstInvoice(bool isUserGenerateFirstInvoice) {
    storage.write(
        StorageKeys.isUserGenerateFirstInvoice, isUserGenerateFirstInvoice);
  }

  static bool getUserGenerateFirstInvoice() {
    return storage.read(StorageKeys.isUserGenerateFirstInvoice) ?? false;
  }

  static void saveShowFirstGenerateIAP(bool user) {
    storage.write(StorageKeys.user, user);
  }

  static bool getShowFirstGenerateIAP() {
    return storage.read(StorageKeys.user) ?? false;
  }

  static void saveSelectedBusinessName(String? name) {
    storage.write(StorageKeys.selectedBusinessName, name);
  }

  static String? getSelectedBusinessName() {
    return storage.read(StorageKeys.selectedBusinessName);
  }

  static void saveUserSessionCount(int? userSessionCount) {
    storage.write(StorageKeys.userSessionCount, userSessionCount);
  }

  static int getUserSessionCount() {
    return storage.read(StorageKeys.userSessionCount) ?? 0;
  }

  static void saveNotificationTime(String notificationTime) {
    storage.write(StorageKeys.notificationTime, notificationTime);
  }

  static String? getNotificationTime() {
    return storage.read(StorageKeys.notificationTime);
  }
}
