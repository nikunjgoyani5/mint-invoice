import 'dart:developer';
import 'dart:math' as math;
import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../data/firebase_config.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// **🔹 Step 1: Initialize Notifications**
  static Future<void> initNotifications() async {
    const AndroidInitializationSettings androidInitSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosInitSettings =
        DarwinInitializationSettings(requestAlertPermission: true);

    const InitializationSettings initSettings = InitializationSettings(
        android: androidInitSettings, iOS: iosInitSettings);

    await flutterLocalNotificationsPlugin.initialize(initSettings);
  }

  /// **🔹 Step 2: Initialize Time Zones**
  static void initTimeZones() {
    tz.initializeTimeZones();
  }

  static List<String> messages = [
    '🤑 60% OFF on PRO invoicing—grab it now!',
    '🚀 Upgrade smarter—60% OFF on PRO features',
    '💰 Save BIG! 60% OFF on premium invoicing',
    '🕒  Final hours: Save 60%! Tap to upgrade',
    '🔥 Hurry! PRO invoicing at 60% OFF!',
    '🎯 Seal the deal! Premium invoicing at 60% OFF—offer ends soon',
    '💼 Special Sale Alert: Unlock premium features at 60% OFF. Act now!',
    '⚡ Limited time: 60% OFF! Unlock PRO now'
  ];

  static List<String> trialMessages = [
    '🤑 60% OFF on PRO invoicing—grab it now!',
    '🚀 Upgrade smarter—60% OFF on PRO features',
    '💰 Save BIG! 60% OFF on premium invoicing',
    '🕒  Final hours: Save 60%! Tap to upgrade',
    '🔥 Hurry! PRO invoicing at 60% OFF!',
    '🎯 Seal the deal! Premium invoicing at 60% OFF—offer ends soon',
    '💼 Special Sale Alert: Unlock premium features at 60% OFF. Act now!',
    '⚡ Limited time: 60% OFF! Unlock PRO now'
  ];

  static List<String> activityMessages = [
    '🤑 60% OFF on PRO invoicing—grab it now!',
    '🚀 Upgrade smarter—60% OFF on PRO features',
    '💰 Save BIG! 60% OFF on premium invoicing',
    '🕒  Final hours: Save 60%! Tap to upgrade',
    '🔥 Hurry! PRO invoicing at 60% OFF!',
    '🎯 Seal the deal! Premium invoicing at 60% OFF—offer ends soon',
    '💼 Special Sale Alert: Unlock premium features at 60% OFF. Act now!',
    '⚡ Limited time: 60% OFF! Unlock PRO now'
  ];

  static List<String> onExitMessages = [
    '👋 Invoice waiting! Tap to finish now!',
    '⚡ Left something? Complete your invoice in 1 tap!',
    '✨ Quick finish = quick results! Tap to complete your invoice!',
    '💼 Clients are waiting—send your invoice now!',
    '🛠️ Unfinished invoice? Tap here to complete fast!',
    '🕒 Your invoice is just a tap away! Resume now'
  ];

  static int cycleCount = 0;
  static Future<void> scheduleRandomNotificationsOffer() async {
    List<String> shuffledMessages = List.from(messages)..shuffle();
    for (int i = 0; i < shuffledMessages.length; i++) {
      await scheduleDailyNotificationOffer(i, shuffledMessages[i], i);
    }

    cycleCount++;
    if (cycleCount < 3) {
      Future.delayed(Duration(days: shuffledMessages.length), () {
        scheduleRandomNotificationsOffer();
      });
    }
  }

  static int cycleCount1 = 0;
  static Future<void> scheduleRandomNotificationsTrial() async {
    List<String> shuffledMessages = List.from(trialMessages)..shuffle();
    for (int i = 0; i < shuffledMessages.length; i++) {
      await scheduleDailyNotificationTrial(i, shuffledMessages[i], i);
    }

    cycleCount1++;
    if (cycleCount1 < 3) {
      Future.delayed(Duration(days: shuffledMessages.length), () {
        scheduleRandomNotificationsTrial();
      });
    }
  }

  static int cycleCount2 = 0;
  static Future<void> scheduleRandomNotificationsActivity() async {
    List<String> shuffledMessages = List.from(activityMessages)..shuffle();
    for (int i = 0; i < shuffledMessages.length; i++) {
      await scheduleDailyNotificationActivity(i, shuffledMessages[i], i);
    }

    cycleCount2++;
    if (cycleCount2 < 3) {
      Future.delayed(Duration(days: shuffledMessages.length), () {
        scheduleRandomNotificationsActivity();
      });
    }
  }

  static tz.Location? findTimezoneByOffset(Duration offset) {
    for (String name in tz.timeZoneDatabase.locations.keys) {
      tz.Location location = tz.getLocation(name);
      tz.TZDateTime nowInZone = tz.TZDateTime.now(location);

      if (nowInZone.timeZoneOffset == offset) {
        return location;
      }
    }
    return null; // Return null if no matching timezone is found
  }

  static Future<void> scheduleDailyNotificationOffer(
      int id, String message, int index) async {
    tz.TZDateTime nextInstanceOfDay(int index) {
      final now = tz.TZDateTime.now(tz.local);
      tz.TZDateTime scheduledDate = tz.TZDateTime(
              tz.local,
              now.year,
              now.month,
              now.day,
              firebaseRemoteConfigService
                      .getNotificationTimeData()
                      .offerTimeHour ??
                  19,
              firebaseRemoteConfigService
                      .getNotificationTimeData()
                      .offerTimeMinit ??
                  00,
              0)
          .add(Duration(days: index));

      if (scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      log('✅ Notification scheduled at: ${scheduledDate.toString()}');
      return scheduledDate;
    }

    await flutterLocalNotificationsPlugin.zonedSchedule(
        id,
        '💰 Save Big Today!',
        message,
        nextInstanceOfDay(index),
        const NotificationDetails(
            android: AndroidNotificationDetails(
              'full_screen_channel_id',
              'Full Screen Notifications',
              channelDescription: 'Channel for full-screen notifications',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(
              presentAlert: true,
              presentSound: true,
            )),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: '');

    log('✅ Notifications scheduled successfully!');
  }

  static Future<void> scheduleDailyNotificationTrial(
      int id, String message, int index) async {
    tz.TZDateTime nextInstanceOfDay(int index) {
      final now = tz.TZDateTime.now(tz.local);
      tz.TZDateTime scheduledDate = tz.TZDateTime(
              tz.local,
              now.year,
              now.month,
              now.day,
              firebaseRemoteConfigService
                      .getNotificationTimeData()
                      .trialTimeHour ??
                  10,
              firebaseRemoteConfigService
                      .getNotificationTimeData()
                      .trialTimeMinit ??
                  00,
              0)
          .add(Duration(days: index));

      if (scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      log('✅ Notification scheduled at: ${scheduledDate.toString()}');
      return scheduledDate;
    }

    await flutterLocalNotificationsPlugin.zonedSchedule(
        id,
        '🚀 Don’t Miss Your Trial!',
        message,
        nextInstanceOfDay(index),
        const NotificationDetails(
            android: AndroidNotificationDetails(
              'full_screen_channel_id',
              'Full Screen Notifications',
              channelDescription: 'Channel for full-screen notifications',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(
              presentAlert: true,
              presentSound: true,
            )),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: '');

    log('✅ Notifications scheduled successfully!');
  }

  static Future<void> scheduleDailyNotificationActivity(
      int id, String message, int index) async {
    tz.TZDateTime nextInstanceOfDay(int index) {
      final now = tz.TZDateTime.now(tz.local);
      tz.TZDateTime scheduledDate = tz.TZDateTime(
              tz.local,
              now.year,
              now.month,
              now.day,
              firebaseRemoteConfigService
                      .getNotificationTimeData()
                      .activityTimeHour ??
                  16,
              firebaseRemoteConfigService
                      .getNotificationTimeData()
                      .activityTimeMinit ??
                  30,
              0)
          .add(Duration(days: index));

      if (scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      log('✅ Notification scheduled at: ${scheduledDate.toString()}');
      return scheduledDate;
    }

    await flutterLocalNotificationsPlugin.zonedSchedule(
        id,
        '📄 Invoice in Seconds!',
        message,
        nextInstanceOfDay(index),
        const NotificationDetails(
            android: AndroidNotificationDetails(
              'full_screen_channel_id',
              'Full Screen Notifications',
              channelDescription: 'Channel for full-screen notifications',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(
              presentAlert: true,
              presentSound: true,
            )),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: '');

    log('✅ Notifications scheduled successfully!');
  }

  /// **🔹 Step 5: Request Notification & Exact Alarm Permissions**
  Future<void> requestPermission() async {
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }
  }

  Future<void> requestExactAlarmPermission() async {
    if (Platform.isAndroid) {
      // Check if permission is already granted before requesting
      if (await Permission.scheduleExactAlarm.isGranted) {
        log('✅ Exact alarm permission already granted');
        return;
      }

      // Open settings manually if permission is permanently denied
      if (await Permission.scheduleExactAlarm.isPermanentlyDenied) {
        log('❌ Exact alarm permission permanently denied. Open settings manually.');
        await openAppSettings();
        return;
      }

      // Request permission if it's denied
      if (await Permission.scheduleExactAlarm.isDenied) {
        await Permission.scheduleExactAlarm.request();
      }
    }
  }

  static Future<void> showRandomExitNotification() async {
    final random = math.Random();
    final randomMessage = onExitMessages[random.nextInt(onExitMessages.length)];

    await flutterLocalNotificationsPlugin.show(
      101,
      '👋 Your Work Awaits!',
      randomMessage,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'exit_channel_id',
          'Exit Notifications',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }
}
