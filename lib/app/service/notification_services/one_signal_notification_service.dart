import 'package:onesignal_flutter/onesignal_flutter.dart';

class OneSignalNotificationService {
  static const String oneSignalAppId = '9e3597fe-4007-46eb-ba9b-e6216a06ab46';

  static Future<void> initOneSignalPlatformState() async {
    OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
    OneSignal.initialize(oneSignalAppId);
  }

  static Future<void> requestNotificationPermission() async {
    OneSignal.Notifications.requestPermission(true);
  }
}
