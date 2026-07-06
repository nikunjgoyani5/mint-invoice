import '../../../../exports.dart';

class LogOutWarningSheet extends StatelessWidget {
  void Function()? onClose;
  void Function()? onCancel;
  void Function()? onLogout;
  LogOutWarningSheet({super.key, this.onClose, this.onCancel, this.onLogout});

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      canCancel: false,
      child: Column(
        children: [
          Gap(28.h),
          Text(
            'Are you sure to logout ?',
            style: TextStyles.semiBold(24.sp),
          ),
          Gap(28.h),
          Padding(
            padding: EdgeInsets.only(left: 18.sp, right: 18.sp, bottom: 25.sp),
            child: Row(
              children: [
                Expanded(
                  child: CommonButton(
                    onPressed: onCancel,
                    color: AppColors.blueShade2nd,
                    widget: Text(
                      'Cancel',
                      style: TextStyles.semiBold(20.sp,
                          fontColor: AppColors.white),
                    ),
                  ),
                ),
                Gap(8.sp),
                Expanded(
                  child: CommonButton(
                    onPressed: onLogout,
                    color: AppColors().dynamicThemeColor,
                    widget: Text(
                      'Logout',
                      style: TextStyles.semiBold(20.sp,
                          fontColor: AppColors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
