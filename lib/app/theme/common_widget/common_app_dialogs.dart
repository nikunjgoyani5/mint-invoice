import 'package:permission_handler/permission_handler.dart';

import '../../../exports.dart';

void showPermissionAlert(
    {required String title,
    required String message,
    required SvgPicture iconName}) {
  Get.dialog(
    AlertDialog(
      icon: iconName,
      title: Text(
        title,
        style: TextStyles.bold(26.sp),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: TextStyles.regular(19.sp),
            textAlign: TextAlign.center,
          ),
          Gap(30.h),
          CommonButton(
            onPressed: () {
              Get.back();
              openAppSettings();
            },
            radius: 30.r,
            widget: Text(
              'Allow Permission ',
              style: TextStyles.semiBold(
                20.sp,
                fontColor: AppColors.white,
              ),
            ),
          ),
          Center(
            child: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Not Right Now',
                style: TextStyles.medium(
                  18.sp,
                  fontColor: AppColors.grey929da9,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
