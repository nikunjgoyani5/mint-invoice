import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../theme/common_widget/common_snack_bar.dart';

class ForgotPasswordPageController extends GetxController {
  final formKey = GlobalKey<FormState>();

  late bool isFromMail;

  late TextEditingController emailController;
  late TextEditingController phoneNumberController;

  // for Country Pick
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

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('forgot_password_screen', {});
    var args = Get.arguments as Map;
    emailController = TextEditingController(text: args['email']);
    phoneNumberController = TextEditingController(text: args['phoneNumber']);
    country = args['country'];
    isFromMail = args['fromMail'];
    isPinForgot = args['isPinForgot'] ?? false;
    super.onInit();
  }

  bool isPinForgot = false;

  void submitButtonClicked() async {
    if (formKey.currentState?.validate() == true) {
      formKey.currentState?.save();
      if (isFromMail) {
        await sendOTPOnEmail();
      } else {
        await sendOTPOnPhone();
      }
    }
  }

  // Send OTP on Mail
  Future<void> sendOTPOnEmail() async {
    try {
      Get.dialog(const Center(
          child: SizedBox(
              height: 40, width: 40, child: CircularProgressIndicator())));
      var res = await AuthRepository.forgotPasswordWithMail(
          email: emailController.text);
      Get.back();
      showSnackBar(
          title: 'Otp Verification', message: 'OTP send successfully!');
      Get.toNamed(
        Routes.VERIFICATION_PAGE_VIEW,
        arguments: {
          'email': emailController.text,
          'from': (isPinForgot) ? 'pin' : 'forgot',
        },
      );
    } on DioException catch (e) {
      Get.back();
      showSnackBar(
          title: 'Forgot Password!',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      Get.back();
      log('$e');
    }
  }

  // Send OTP on Phone
  Future<void> sendOTPOnPhone() async {
    try {
      Get.dialog(const Center(
          child: SizedBox(
              height: 40, width: 40, child: CircularProgressIndicator())));
      var res = await AuthRepository.forgotPasswordWithMobile(
          mobileNumber: phoneNumberController.text);
      Get.back();
      showSnackBar(
          title: 'Forgot Password!',
          message: res?.data['message'] ?? 'OTP send successfully!');
      Get.toNamed(
        Routes.VERIFICATION_PAGE_VIEW,
        arguments: {
          'phoneNumber': phoneNumberController.text,
          'country': country,
          'from': 'forgot',
        },
      );
    } on DioException catch (e) {
      Get.back();
      showSnackBar(
          title: 'Forgot Password!',
          message: e.response != null
              ? e.response?.data['message'] ?? 'Something went wrong.'
              : 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      Get.back();
      log('$e');
    }
  }
}
