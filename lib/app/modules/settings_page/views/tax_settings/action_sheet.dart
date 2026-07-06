import '../../../../../exports.dart';
import '../../controllers/settings_page_controller.dart';

class TaxActionBottomSheet extends GetView<SettingsPageController> {
  final Function() onEdit;
  final Function() onDelete;
  const TaxActionBottomSheet({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller.scrollController,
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
