import '../../../../exports.dart';

class CommonDeleteWarningBottomSheet extends StatelessWidget {
  void Function()? onClose;
  void Function()? onCancel;
  void Function()? onDelete;
  String? title;
  CommonDeleteWarningBottomSheet(
      {super.key, this.onClose, this.onCancel, this.onDelete, this.title});

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      canCancel: false,
      child: Column(
        children: [
          Gap(32.h),
          Text(
            title ?? ' Are you sure to delete ?',
            style: TextStyles.semiBold(24.sp),
          ),
          Gap(28.h),
          Padding(
            padding: EdgeInsets.only(left: 18.sp, right: 18.sp, bottom: 18.sp),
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
                    onPressed: onDelete,
                    color: AppColors().dynamicThemeColor,
                    widget: Text(
                      'Delete',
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
