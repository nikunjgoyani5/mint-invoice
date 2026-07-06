import '../../../../exports.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/firebase_events.dart';

class ResetPasswordPageController extends GetxController {
  final formKey = GlobalKey<FormState>();

  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();

  final _showNewPassword = true.obs;

  bool get showNewPassword => _showNewPassword.value;

  set showNewPassword(bool value) => _showNewPassword.value = value;

  final _showConfirmNewPassword = true.obs;

  bool get showConfirmNewPassword => _showConfirmNewPassword.value;

  set showConfirmNewPassword(bool value) =>
      _showConfirmNewPassword.value = value;

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('reset_password_screen', {});
    super.onInit();
  }

  Future<void> resetPasswordClicked() async {
    if (formKey.currentState?.validate() == true) {
      formKey.currentState?.save();
      try {
        Get.dialog(const Center(
            child: SizedBox(
                height: 40, width: 40, child: CircularProgressIndicator())));
        var res = await AuthRepository.resetPassword(
            password: newPasswordController.text);
        Get.back();
        showSnackBar(
            title: 'Reset Password!',
            message: res?.data['message'] ?? 'Reset Password successfully!');
        Get.offAllNamed(Routes.LOGIN_PAGE);
      } on DioException catch (e) {
        Get.back();
        showSnackBar(
            title: 'Reset Password!',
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
}
