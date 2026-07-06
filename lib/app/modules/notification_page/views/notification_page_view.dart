import '../../../../exports.dart';
import '../controllers/notification_page_controller.dart';

class NotificationPageView extends GetView<NotificationPageController> {
  const NotificationPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 40.w, right: 40.w, bottom: 30.h),
        child: Text(
          'Manage your notification categories in Settings anytime',
          textAlign: TextAlign.center,
          style: TextStyles.medium(
            16.sp,
            fontColor: AppColors.grey929da9,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 30.w, right: 30.w, top: 100.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Assets.icons.icNotificationBell.svg(),
              Gap(16.h),
              Text(
                'Get Notified',
                style: TextStyles.semiBold(24.sp,
                    fontColor: AppColors.blueShade2nd),
              ),
              Gap(5.h),
              Text(
                'Keep up with event invites, updates, and chats from your friends.',
                style:
                    TextStyles.medium(18.sp, fontColor: AppColors.grey929da9),
              ),
              Gap(65.h),
              Center(
                child: Assets.images.notificationImg
                    .image(height: 200.h, width: 300.w),
              ),
              Gap(65.h),
              CommonButton(
                onPressed: controller.onTurnOnNotificationPressed,
                radius: 30.r,
                widget: Text(
                  'Turn On Notifications',
                  style: TextStyles.semiBold(
                    20.sp,
                    fontColor: AppColors.white,
                  ),
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: () {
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
      ),
    );
  }
}
