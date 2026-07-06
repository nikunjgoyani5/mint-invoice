import '../../../../exports.dart';
import '../controllers/delete_account_controller.dart';

class AccountRemovedScreen extends GetView<DeleteAccountController> {
  const AccountRemovedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: false);

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Center(child: Assets.icons.backArrow.svg()),
        ),
        title: Text(
          'Account removed',
          style: TextStyles.semiBold(
            20.spMax,
            fontColor: AppColors.blueShade2nd,
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20.sp),
        child: CommonButton(
          onPressed: () {
            controller.deleteUser(pl);
          },
          widget: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Done',
                style: TextStyles.semiBold(18.sp, fontColor: AppColors.white),
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 22.w, right: 22.w, top: 30.h),
        child: SingleChildScrollView(
          controller: controller.scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Thank you for using our app!',
                style: TextStyles.bold(
                  24.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              Gap(20.h),
              Text(
                'We’re sorry to see you go, but we respect your decision to delete your account. Your account deletion request has been successfully processed, and your account is now permanently deactivated.',
                style: TextStyles.medium(
                  18.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              Gap(35.h),
              Text(
                'If you ever decide to return, we’ll be here with new updates and features to make your experience even better. ',
                style: TextStyles.medium(
                  18.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
