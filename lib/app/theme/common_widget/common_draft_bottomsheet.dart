import '../../../../exports.dart';

class CommonDraftBottomSheet extends StatelessWidget {
  void Function()? onClose;
  void Function()? onDiscard;
  void Function()? onDraft;
  final String? title;
  final String? subtitle;
  final String? btn1;
  final String? btn2;
  CommonDraftBottomSheet(
      {super.key,
      this.onClose,
      this.onDiscard,
      this.onDraft,
      this.title,
      this.subtitle,
      this.btn1,
      this.btn2});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250.h,
      color: AppColors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title ?? 'Unsaved Changes',
                  style: TextStyles.bold(20.sp, fontColor: AppColors.black)),
              GestureDetector(onTap: onClose, child: Assets.icons.close.svg()),
            ],
          ).paddingSymmetric(horizontal: 15.w, vertical: 15.h),
          Gap(20.h),
          Text(subtitle ?? 'Do you want to save or discard changes?',
                  style: TextStyles.medium(18.sp, fontColor: AppColors.black))
              .paddingSymmetric(horizontal: 20.w),
          const Spacer(),
          Row(
            children: [
              Expanded(
                  child: InkWell(
                onTap: onDiscard,
                child: Container(
                    alignment: Alignment.center,
                    height: 60,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border(
                            top: BorderSide(
                                color: AppColors.grey929da9.withOpacity(0.15)),
                            right: BorderSide(
                                color:
                                    AppColors.grey929da9.withOpacity(0.15)))),
                    child: Text(
                      btn1 ?? 'Discard',
                      style: TextStyles.medium(20.sp, fontColor: AppColors.red),
                    )),
              )),
              Expanded(
                  child: InkWell(
                onTap: onDraft,
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border(
                        top: BorderSide(
                            color: AppColors.grey929da9.withOpacity(0.15)),
                      )),
                  child: Center(
                    child: Text(
                      btn2 ?? 'Draft',
                      style: TextStyles.medium(20.sp,
                          fontColor: AppColors().dynamicThemeColor),
                    ),
                  ),
                ),
              )),
            ],
          ),
        ],
      ),
    );
    // CommonBottomSheet(
    //   child: Column(
    //     children: [
    //       Padding(
    //         padding: EdgeInsets.only(right: 22.sp),
    //         child: Row(
    //           mainAxisAlignment: MainAxisAlignment.end,
    //           children: [
    //             GestureDetector(
    //               onTap: onClose,
    //               child: const Icon(Icons.close),
    //             ),
    //           ],
    //         ),
    //       ),
    //       Gap(28.h),
    //       Text(
    //         'Your changes will be discarded',
    //         style: TextStyles.semiBold(24.sp),
    //       ),
    //       Gap(28.h),
    //       Padding(
    //         padding: EdgeInsets.only(left: 18.sp, right: 18.sp, bottom: 18.sp),
    //         child: Row(
    //           children: [
    //             Expanded(
    //               child: CommonButton(
    //                 onPressed: onDiscard,
    //                 color: AppColors.blueShade2nd,
    //                 widget: Text(
    //                   'Discard Changes',
    //                   style: TextStyles.semiBold(20.sp,
    //                       fontColor: AppColors.white),
    //                 ),
    //               ),
    //             ),
    //             Gap(8.sp),
    //             Expanded(
    //               child: CommonButton(
    //                 onPressed: onDraft,
    //                 color: AppColors().dynamicThemeColor,
    //                 widget: Text(
    //                   'Draft',
    //                   style: TextStyles.semiBold(20.sp,
    //                       fontColor: AppColors.white),
    //                 ),
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
