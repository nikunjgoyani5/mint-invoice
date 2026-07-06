import 'package:google_sign_in/google_sign_in.dart';

import '../../../exports.dart';
import '../models/otp_verification_model.dart';
import '../models/user_model.dart';

class AuthRepository {
  static Future<UsersModel?> loginWithGuest({required String deviceId}) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.loginWithGuest,
          data: {'deviceId': deviceId});
      return UsersModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<UsersModel?> loginWithEmail(
      {required String email, required String password}) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.loginWithMail,
          data: {'email': email, 'password': password});
      return UsersModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<UsersModel?> loginWithApple(
      {required String token, String? deviceId}) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.loginWithApple,
        data: {
          'idToken': token,
          if (deviceId != null) 'deviceId': deviceId,
        },
      );
      return UsersModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<UsersModel?> loginWithGoogle(
      {required String email,
      required String name,
      required String tokenGoogle,
      String? deviceId}) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.googleSignIn, data: {
        'email': email,
        'name': name,
        'idToken': tokenGoogle,
        if (deviceId != null) 'deviceId': deviceId
      });
      return UsersModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  // login with mobile number
  static Future<UsersModel?> loginWithMobile(
      {required String phoneNumber, required String password}) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.loginWithMobile,
          data: {'mobileNumber': phoneNumber, 'password': password});
      return UsersModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  // Register with email and password
  static Future<Response?> registerWithEmail(
      {required String email, required String password}) async {
    try {
      return await ApiController.post(ApiEndpoint.registerWithMail,
          data: {'email': email, 'password': password});
    } catch (e) {
      return Future.error(e);
    }
  }

  // Register with mobile number and password
  static Future<Response?> registerWithMobile(
      {required String mobileNumber, required String password}) async {
    try {
      return await ApiController.post(ApiEndpoint.registerWithMobile,
          data: {'mobileNumber': mobileNumber, 'password': password});
    } catch (e) {
      return Future.error(e);
    }
  }

  // verify mobile otp
  static Future<OtpVerificationResponse?> verifyMobileOtp({
    required String otp,
    required String mobileNumber,
  }) async {
    try {
      Response? res = await ApiController.post(ApiEndpoint.verifyMobileOtp,
          data: {'otp': otp, 'mobileNumber': mobileNumber});
      return OtpVerificationResponse.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  // verify email otp
  static Future<OtpVerificationResponse?> verifyEmailOtp({
    required String otp,
    required String email,
  }) async {
    try {
      Response? res = await ApiController.post(
        ApiEndpoint.verifyEmailOtp,
        data: {
          /// NEEL * OTP SET AS NUM OTHERWISE THROW ERROR FROM BACKEND SIDE [DONE]
          'otp': num.parse(otp),
          'email': email,
        },
        isFormdata: false,
      );
      return OtpVerificationResponse.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  // Forgot password with mail address
  static Future<Response?> forgotPasswordWithMail(
      {required String email}) async {
    try {
      return await ApiController.post(ApiEndpoint.forgotPasswordMail,
          data: {'email': email});
    } catch (e) {
      return Future.error(e);
    }
  }

  // Forgot password with mobile number
  static Future<Response?> forgotPasswordWithMobile(
      {required String mobileNumber}) async {
    try {
      return await ApiController.post(ApiEndpoint.forgotPasswordMobile,
          data: {'mobileNumber': mobileNumber});
    } catch (e) {
      return Future.error(e);
    }
  }

  // Reset password with token
  static Future<Response?> resetPassword({required String password}) async {
    try {
      return await ApiController.patch(ApiEndpoint.resetPassword,
          data: {'password': password, 'confirmPassword': password});
    } catch (e) {
      return Future.error(e);
    }
  }

  // resend otp on mail address
  static Future<Response?> resendOTPMail({required String email}) async {
    try {
      return await ApiController.post(ApiEndpoint.resendOtpMail,
          data: {'email': email});
    } catch (e) {
      return Future.error(e);
    }
  }

  // resend otp on mobile number
  static Future<Response?> resendOTPMobile(
      {required String mobileNumber}) async {
    try {
      return await ApiController.post(ApiEndpoint.resendOtpMobile,
          data: {'mobileNumber': mobileNumber});
    } catch (e) {
      return Future.error(e);
    }
  }

  // Change password with token
  static Future<Response?> changePassword(
      {required String oldPassword,
      required String newPassword,
      required String confirmPassword}) async {
    try {
      return await ApiController.patch(
        ApiEndpoint.changePassword,
        data: {
          'oldPassword': oldPassword,
          'newPassword': newPassword,
          'confirmNewPassword': confirmPassword,
        },
      );
    } catch (e) {
      return Future.error(e);
    }
  }

  // Update Guest to User
  static Future<Response?> updateGuestToUser({
    required String email,
    required String password,
    required String deviceID,
    String? name,
  }) async {
    try {
      return await ApiController.post(ApiEndpoint.convertGuestToUser, data: {
        'email': email,
        'password': password,
        'deviceId': deviceID,
        if (name != null) 'name': name
      });
    } catch (e) {
      return Future.error(e);
    }
  }

  // logout
  static Future logout({bool isAccountDelete = false}) async {
    String email = StorageService.getUserEmail();
    String password = StorageService.getUserPass();
    bool isRemember = StorageService.getIsRemember();
    appController.selectedBusiness = null;
    appController.clearAddressControllers();
    StorageService.storage.erase();
    StorageService.saveIsIntro(false);
    if (isAccountDelete == false) {
      if (isRemember) {
        StorageService.saveIsRemember(true);
        StorageService.saveUserEmail(email);
        StorageService.saveUserPass(password);
      }
    }

    await GoogleSignIn().signOut();
    appController.businessInvoiceList.clear();
    Get.offAllNamed(Routes.LOGIN_PAGE);
  }

  static Future<UsersModel?> updateUserSessionCount() async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.updateUserSession, data: {});

      if (res?.data != null && res?.data['data'] != null) {
        final sessionCount = res!.data['data']['currentUserSessionCount'];
        log("sessionCount is here :- $sessionCount");
        StorageService.saveUserSessionCount(sessionCount);
      }
      return UsersModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }
}
