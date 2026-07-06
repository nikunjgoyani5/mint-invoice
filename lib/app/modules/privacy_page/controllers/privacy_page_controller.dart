import '../../../../exports.dart';
import '../../../utils/firebase_events.dart';

class PrivacyPageController extends GetxController {
  List<BiometricType> bioMetricType = [];
  String storedPin = '0';

  getPin() {
    try {
      storedPin = StorageService.getPin();
      log('STORED PIN == $storedPin');
    } catch (e) {
      log('GET PIN ERROR == $e');
    }
  }

  void checkBiometricType() async {
    LocalAuthentication auth = LocalAuthentication();

    try {
      bool canCheckBiometrics = await auth.canCheckBiometrics;

      if (canCheckBiometrics) {
        List<BiometricType> availableBiometrics =
            await auth.getAvailableBiometrics();
        bioMetricType = availableBiometrics;
        update();
      }
    } catch (e) {
      log('CHECK BIOMETRIC TYPE == ERROR == $e');
    }
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('privacy_screen', {});
    getPin();
    checkBiometricType();
    super.onInit();
  }
}
