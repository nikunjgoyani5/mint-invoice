import 'package:flutter/cupertino.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../exports.dart';
import '../../../main.dart';
import '../../service/notification_services/local_notification_service.dart';

class PermissionDailoge extends StatefulWidget {
  const PermissionDailoge({super.key});

  @override
  _PermissionDailogeState createState() => _PermissionDailogeState();
}

class _PermissionDailogeState extends State<PermissionDailoge> {
  bool notificationGranted = false;
  bool exactAlarmGranted = false;

  @override
  void initState() {
    super.initState();
    checkPermissions();
  }

  Future<void> checkPermissions() async {
    notificationGranted = await Permission.notification.isGranted;
    exactAlarmGranted = await Permission.scheduleExactAlarm.isGranted;
    if (exactAlarmGranted) {
      if (subActive != true) {
        await LocalNotificationService.scheduleRandomNotificationsOffer();
        await LocalNotificationService.scheduleRandomNotificationsTrial();
        await LocalNotificationService.scheduleRandomNotificationsActivity();
      }
    }
    setState(() {});
  }

  Future<void> requestPermission(Permission permission) async {
    await permission.request();
    checkPermissions();
  }

  @override
  Widget build(BuildContext context) {
    // if (Platform.isAndroid) {
    return CupertinoAlertDialog(
      title: Text(
        'Allow Exact Reminder',
        style: TextStyles.semiBold(20.sp),
      ),
      content: Text(
        'Mint Invoice want to notify you with latest updates. Please allow app to send notification.',
        style: TextStyles.medium(16.sp),
      ),
      actions: [
        CupertinoDialogAction(
          child: Text(
            'Cancel',
            style: TextStyles.semiBold(18.sp),
          ),
          onPressed: () => Get.back(),
        ),
        CupertinoDialogAction(
          child: Text(
            'Allow Permission',
            style: TextStyles.semiBold(18.sp),
          ),
          onPressed: () async {
            await requestPermission(Permission.scheduleExactAlarm);
            Get.back();
          },
        ),
      ],
    );
    // } else {
    //   return AlertDialog(
    //     title: Text(
    //       'Allow Exact Reminder',
    //       style: TextStyles.semiBold(20.sp),
    //     ),
    //     content: Text(
    //       'Mint Invoice want to notify you with latest updates. Please allow app to send notification.',
    //       style: TextStyles.medium(16.sp),
    //     ),
    //     actions: [
    //       ElevatedButton(
    //         child: Text(
    //           'Cancel',
    //           style: TextStyles.semiBold(18.sp),
    //         ),
    //         onPressed: () => Get.back(),
    //       ),
    //       ElevatedButton(
    //         child: Text(
    //           'Allow Permission',
    //           style: TextStyles.semiBold(18.sp),
    //         ),
    //         onPressed: () async {
    //           await requestPermission(Permission.scheduleExactAlarm);
    //           Get.back();
    //         },
    //       ),
    //     ],
    //   )
    // }
  }
}
