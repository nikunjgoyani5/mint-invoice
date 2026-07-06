import '../../../../exports.dart';

class BatchBottomSheet extends StatelessWidget {
  final Function() onClose;
  final Function() onDiscard;
  final Function() onAddBatch;
  const BatchBottomSheet({
    super.key,
    required this.onClose,
    required this.onDiscard,
    required this.onAddBatch,
  });

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      canCancel: false,
      child: Column(
        children: [
          Gap(28.h),
          Text(
            'Add batch to select more quantity',
            style: TextStyles.semiBold(24.sp),
          ),
          Gap(28.h),
          Padding(
            padding: EdgeInsets.only(left: 18.sp, right: 18.sp, bottom: 18.sp),
            child: Row(
              children: [
                Expanded(
                  child: CommonButton(
                    onPressed: onDiscard,
                    color: AppColors.blueShade2nd,
                    widget: Text(
                      'Discard',
                      style: TextStyles.semiBold(20.sp,
                          fontColor: AppColors.white),
                    ),
                  ),
                ),
                Gap(8.sp),
                Expanded(
                  child: CommonButton(
                    onPressed: onAddBatch,
                    color: AppColors().dynamicThemeColor,
                    widget: Text(
                      'Add Batch',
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
