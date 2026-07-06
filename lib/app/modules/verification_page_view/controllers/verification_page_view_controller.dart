import '../../../../exports.dart';
import '../../../data/models/otp_verification_model.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/location_bottomsheet.dart';
import '../../../utils/firebase_events.dart';
import '../../privacy_page/views/reset_pin_view.dart';

class VerificationPageViewController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final _args = ''.obs;

  String get args => _args.value;

  set args(String value) => _args.value = value;

  final _resendRemainingSeconds = 60.obs;

  int get resendRemainingSeconds => _resendRemainingSeconds.value;

  set resendRemainingSeconds(int value) =>
      _resendRemainingSeconds.value = value;

  final _enableResend = false.obs;

  bool get enableResend => _enableResend.value;

  set enableResend(bool value) => _enableResend.value = value;

  late bool isFromForgot;
  late bool isFromPinForgot;

  late Timer timer;

  late TextEditingController editController;
  late TextEditingController otpController;

  final _country = Rx<Country?>(Country(
    phoneCode: '91',
    countryCode: 'IN',
    e164Sc: -1,
    geographic: true,
    level: -1,
    name: 'India',
    example: '9123456789',
    displayName: 'India',
    displayNameNoCountryCode: 'India',
    e164Key: '',
  ));

  Country? get country => _country.value;

  set country(Country? value) => _country.value = value;

  final _userPassword = ''.obs;
  get userPassword => _userPassword.value;
  set userPassword(value) => _userPassword.value = value;

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('verification_screen', {});
    super.onInit();
    startTimer();
    var arguments = Get.arguments;
    args = arguments['email'] ?? arguments['phoneNumber'];
    isFromForgot = arguments['from'] == 'forgot';
    isFromPinForgot = arguments['from'] == 'pin';
    userPassword = arguments['password'];
    country = arguments['country'];
    editController = TextEditingController(text: args);
    otpController = TextEditingController();
  }

  @override
  void onClose() {
    timer.cancel();
    super.onClose();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendRemainingSeconds > 0) {
        resendRemainingSeconds--;
      } else {
        enableResend = true;
        timer.cancel();
      }
    });
  }

  /// NEEL * DISPLAY MESSAGE IF OTP NOT ENTER AND PRESS VERIFY BTN
  void verifyButtonPressed() async {
    if (otpController.text.isEmpty) {
      showSnackBar(
          title: 'Verify', message: 'Enter OTP', bgColor: AppColors.red);
    } else {
      if (args.isEmail) {
        await verifyMailOtp();
      } else {
        await verifyMobileOtp();
      }
    }
  }

  Future<void> verifyMobileOtp() async {
    try {
      Get.dialog(const Center(
          child: SizedBox(
              height: 40, width: 40, child: CircularProgressIndicator())));
      OtpVerificationResponse? res = await AuthRepository.verifyMobileOtp(
        mobileNumber: args,
        otp: otpController.text,
      );
      Get.back();
      StorageService.storeToken(res?.data?.token);
      showSnackBar(title: 'Verify', message: 'Verified successfully!');
      if (isFromForgot) {
        Get.offAllNamed(Routes.RESET_PASSWORD_PAGE);
      } else {
        if (StorageService.getIsIntro() == true &&
            !appController.onbordingAfterSplash) {
          if (appController.isShowIntroAndIAP) {
            Get.offAllNamed(Routes.INTRO_SCREEN);
          } else {
            Get.offAllNamed(Routes.HOME_PAGE);
          }
        } else {
          Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
        }
      }
    } on DioException catch (e) {
      Get.back();
      showSnackBar(
          title: 'Verify',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      Get.back();
      log('$e');
    }
  }

  Future<void> verifyMailOtp() async {
    try {
      Get.dialog(const Center(
          child: SizedBox(
              height: 40, width: 40, child: CircularProgressIndicator())));
      OtpVerificationResponse? res = await AuthRepository.verifyEmailOtp(
        email: args,
        otp: otpController.text,
      );
      Get.back();
      StorageService.storeToken(res?.data?.token);
      StorageService.saveEmail(res?.data?.email ?? '');
      showSnackBar(title: 'Verify', message: 'Verified successfully!');
      if (isFromForgot) {
        Get.toNamed(Routes.RESET_PASSWORD_PAGE);
      } else {
        if (isFromPinForgot) {
          Get.to(() => const ResetPinPageView());
        } else {
          if (StorageService.getIsBusinessCreated() == true) {
            StorageService.saveUserRole('User');
            Get.offAllNamed(Routes.HOME_PAGE);
          } else {
            Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
          }
        }
      }
    } on DioException catch (e) {
      Get.back();
      showSnackBar(
          title: 'Verify',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      Get.back();
      log('$e');
    }
  }

  convertGuestToUser(OtpVerificationResponse res) async {
    try {
      await AuthRepository.updateGuestToUser(
          email: res.data?.email ?? '',
          password: userPassword,
          deviceID: appController.deviceId ?? '');
    } on DioException catch (e) {
      showSnackBar(
          title: 'Verify Guest',
          message: e.response != null
              ? e.response?.data['message'] ?? 'Something went wrong.'
              : 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      log('$e');
    }
  }

  void openLocationBottomheet() async {
    Get.bottomSheet(
      const LocationBottomsheet(),
      isScrollControlled: true,
      enableDrag: false,
      isDismissible: false,
    );
  }

  void onSaveButtonPressed() {
    Get.back();
    args = editController.text;
  }

  void resendButtonPressed() async {
    otpController.clear();
    if (args.isEmail) {
      await resendOTPOnEmail();
    } else {
      await resendOTPOnMobile();
    }
    resendRemainingSeconds = 60;
    enableResend = false;
    startTimer();
  }

  // resend OTP on Mail
  Future<void> resendOTPOnEmail() async {
    try {
      Get.dialog(const Center(
          child: SizedBox(
              height: 40, width: 40, child: CircularProgressIndicator())));
      var res = await AuthRepository.resendOTPMail(email: args);
      Get.back();
      showSnackBar(
          title: 'Resend OTP',
          message: res?.data['message'] ?? 'OTP send successfully!');
    } on DioException catch (e) {
      Get.back();
      showSnackBar(
          title: 'Resend OTP',
          message: e.response?.data['message'],
          bgColor: AppColors.red);
    } catch (e) {
      Get.back();
      log('$e');
    }
  }

  // resend OTP on Mobile
  Future<void> resendOTPOnMobile() async {
    try {
      Get.dialog(const Center(
          child: SizedBox(
              height: 40, width: 40, child: CircularProgressIndicator())));
      var res = await AuthRepository.resendOTPMobile(mobileNumber: args);
      Get.back();
      showSnackBar(
          title: 'Resend OTP',
          message: res?.data['message'] ?? 'OTP send successfully!');
    } on DioException catch (e) {
      Get.back();
      showSnackBar(
          title: 'Resend OTP',
          message: e.response?.data['message'],
          bgColor: AppColors.red);
    } catch (e) {
      Get.back();
      log('$e');
    }
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}
