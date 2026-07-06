import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';

class ChangePasswordPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();

  final _showOldPassword = true.obs;

  bool get showOldPassword => _showOldPassword.value;

  set showOldPassword(bool value) => _showOldPassword.value = value;

  final _showNewPassword = true.obs;

  bool get showNewPassword => _showNewPassword.value;

  set showNewPassword(bool value) => _showNewPassword.value = value;

  final _showConfirmNewPassword = true.obs;

  bool get showConfirmNewPassword => _showConfirmNewPassword.value;

  set showConfirmNewPassword(bool value) =>
      _showConfirmNewPassword.value = value;

  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('change_password_screen', {});
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  void resetPasswordClicked() {
    if (formKey.currentState?.validate() == true) {
      formKey.currentState?.save();
      log('Chnage Password:\n Old Password ${oldPasswordController.text} \n New Password ${newPasswordController.text} \n Confirm New Password ${confirmNewPasswordController.text}');
    }
  }
}
