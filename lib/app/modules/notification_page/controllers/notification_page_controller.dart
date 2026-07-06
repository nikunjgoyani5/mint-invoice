import '../../../../exports.dart';
import '../../../service/notification_services/one_signal_notification_service.dart';

class NotificationPageController extends GetxController {
  onTurnOnNotificationPressed() {
    try {
      OneSignalNotificationService.requestNotificationPermission().then(
        (value) {
          Future.delayed(const Duration(seconds: 2)).then(
            (value) {
              if (StorageService.getToken() == null) {
                Get.offAllNamed(Routes.REGISTER_PAGE);
              } else {
                if (StorageService.getIsBusinessCreated() == true) {
                  Get.offAllNamed(Routes.HOME_PAGE);
                } else {
                  Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
                }
              }
            },
          );
        },
      );
    } catch (e) {
      log('ON TURN ON NOTIFICATION == ERROR == $e');
    }
  }
}
