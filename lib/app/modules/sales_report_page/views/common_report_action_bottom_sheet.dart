import '../../../../exports.dart';

class CommonReportActionBottomSheet extends StatelessWidget {
  Function() onEdit;
  Function() onOpenIn;
  Function() onDelete;
  Function() onShare;
  Function() onDownload;
  CommonReportActionBottomSheet({
    super.key,
    required this.onEdit,
    required this.onOpenIn,
    required this.onDelete,
    required this.onShare,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: CommonBottomSheet(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Actions',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ),
              Gap(15.h),
              GestureDetector(
                onTap: onEdit,
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.editPenWhite.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 25,
                              width: 25),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        'Edit',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              Gap(5.h),
              GestureDetector(
                onTap: onOpenIn,
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.visible.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 20,
                              width: 20),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        'Open in...',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              Gap(5.h),
              GestureDetector(
                onTap: onShare,
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.share.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 16,
                              width: 16),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        'Share',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              Gap(5.h),
              GestureDetector(
                onTap: onDownload,
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.download.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 20,
                              width: 20),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        'Download',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              Gap(5.h),
              GestureDetector(
                onTap: onDelete,
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.delete.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 25,
                              width: 25),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        'Delete',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              Gap(15.h),
            ],
          ),
        ),
      ),
    );
  }
}
