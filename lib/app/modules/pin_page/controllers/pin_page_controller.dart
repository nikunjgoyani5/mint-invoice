import '../../../utils/firebase_events.dart';
import '../../../../exports.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../home_page/controllers/home_page_controller.dart';

class PinController extends GetxController {
  String storedPin = '0';
  bool isSplash = Get.arguments ?? false;

  getPin() {
    try {
      storedPin = StorageService.getPin();
      log('STORED PIN == $storedPin');
    } catch (e) {
      log('GET PIN ERROR == $e');
    }
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('pin_generate_screen', {});
    getPin();
    if (isSplash == true) {
      authenticate();
    }
    super.onInit();
  }

  /// == == == == == SPLASH PIN == == == == ==
  String tempPin = '';
  String input = '';

  onDeletePress() {
    input = input.isNotEmpty ? input.substring(0, input.length - 1) : '';
    tempPin =
        tempPin.isNotEmpty ? tempPin.substring(0, tempPin.length - 1) : '';
    update();
  }

  void onNumberTap(String value) {
    if (input.length < 4) {
      input += value;
    }
    if (storedPin == input) {
      Get.offAllNamed(Routes.HOME_PAGE);
    }
    tempPin += value;
    if (input.length == 4) {
      if (tempPin.length > input.length) {
        tempPin = '';
        tempPin += value;
        input = '';
        input += value;
      }
    }
    update();
  }

  /// == == == == == PIN SAVE TO LOCAL STORAGE == == == == ==

  String enteredPin = '';
  String previousPin = '';

  onCancelPress() {
    if (enteredPin.isNotEmpty) {
      enteredPin = enteredPin.substring(0, enteredPin.length - 1);
    }
    update();
  }

  onContinuePress() {
    if (previousPin.isEmpty) {
      if (enteredPin.length == 4) {
        previousPin = enteredPin;
        enteredPin = '';
      }
    }
    if (previousPin.isNotEmpty) {
      if (enteredPin.length == 4) {
        if (previousPin == enteredPin) {
          setMintPin();
        } else {
          appController.showToast('Pin does not match');
        }
      }
    }
    update();
  }

  onNumberPress(String number) {
    if (enteredPin.length < 4) {
      enteredPin += number;
    }
    if (previousPin.isEmpty) {
      if (enteredPin.length == 4) {
        previousPin = enteredPin;
        enteredPin = '';
      }
    }
    if (enteredPin.length == 4) {
      if (previousPin.isNotEmpty) {
        if (previousPin == enteredPin) {
          setMintPin();
        }
      }
    }
    update();
  }

  setMintPin() {
    String pin = enteredPin;
    StorageService.savePin(pin);
    StorageService.saveUsePinToUnlock(true);
    StorageService.saveBioMetricToUnlock(true);
    showSnackBar(title: 'Pin', message: 'Pin set successfully');
    HomePageController homePageController = Get.find();
    homePageController.selectIndex = 1;
    homePageController.selectedDashboardTab = DashboardTab.invoice;
    Get.offAllNamed(Routes.HOME_PAGE);
  }

  /// == == == == == LOCAL AUTH * FINGERPRINT & FACE == == == == ==

  LocalAuthentication localAuthentication = LocalAuthentication();

  Future<bool> checkBiometric() async {
    return await localAuthentication.canCheckBiometrics;
  }

  Future<List<BiometricType>> getAvailableBiometrics() async {
    List<BiometricType> availableBiometrics =
        await localAuthentication.getAvailableBiometrics();
    bioMetricType = availableBiometrics;
    update();
    return availableBiometrics;
  }

  List<BiometricType> bioMetricType = [];

  Future<void> authenticate() async {
    try {
      bool isSupported = await checkBiometric();
      if (isSupported) {
        List<BiometricType> availableBioMetric = await getAvailableBiometrics();
        bool isAuthenticated = false;
        if (availableBioMetric.isNotEmpty &&
            StorageService.getBioMetricToUnlock() == true) {
          try {
            isAuthenticated = await localAuthentication.authenticate(
              localizedReason: 'Authenticate to access the app',
              options: const AuthenticationOptions(
                biometricOnly: true,
                useErrorDialogs: true,
                stickyAuth: true,
              ),
            );
          } on PlatformException catch (e) {
            log('AUTH == PLATFORM EXCEPTION == ${e.code} == ${e.message}');
            if (e.code == 'LockedOut') {
              showSnackBar(
                title: 'Security',
                message: 'Try after 30 Seconds',
                bgColor: AppColors.red,
              );
            }
          } catch (e) {
            log('AUTH == ERROR == $e');
          }
        }
        if (isAuthenticated == true) {
          Get.offAllNamed(Routes.HOME_PAGE);
        }
      }
    } catch (e) {
      log('AUTHENTICATE == ERROR == $e');
    }
  }
}
