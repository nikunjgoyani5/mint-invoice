import '../../../exports.dart';

void showGuestAlertDailoge() {
  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      iconPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.symmetric(horizontal: 35.w),
      titlePadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      buttonPadding: EdgeInsets.symmetric(horizontal: 35.w),
      actionsPadding: EdgeInsets.symmetric(horizontal: 35.w),
      contentPadding: EdgeInsets.symmetric(horizontal: 35.w),
      icon: Container(
        height: 220.h,
        width: 50.h,
        decoration: BoxDecoration(
          color: AppColors.green,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
          ),
          image: DecorationImage(
            image: AssetImage(
              Assets.images.guestAlertImage.path,
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: Text(
        'Please sign in or register',
        style: TextStyles.bold(22.sp),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Log in to your account to get access to Mint Invoice Features.',
            style: TextStyles.medium(18.sp),
            textAlign: TextAlign.center,
          ),
          Gap(20.h),
          CommonButton(
            onPressed: () async {
              Get.back();
              await Get.toNamed(Routes.REGISTER_PAGE);
            },
            radius: 30.r,
            widget: Text(
              'Login / Sign Up',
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
          Gap(10.h),
        ],
      ),
    ),
  );
}
