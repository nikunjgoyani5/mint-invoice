import '../../../../../exports.dart';
import '../../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../controllers/quick_report_controller.dart';

class WaiterNameBottomsheet extends GetView<QuickReportController> {
  const WaiterNameBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height),
      child: SingleChildScrollView(
        controller: controller.scrollController,
        child: CommonBottomSheet(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Waiter Name',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ).paddingOnly(left: 20.w),
              /* Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Text(
                      'Waiter Name',
                      style: TextStyles.bold(16.sp),
                    ),
                  ),*/
              Gap(12.sp),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: CommonTextField(
                  controller: controller.waiterNameController,
                  hintText: 'Enter waiter name',
                ),
              ),
              Gap(20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: CommonButton(
                  widget: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Continue',
                        style: TextStyles.semiBold(
                          18,
                          fontColor: AppColors.white,
                        ),
                      ),
                      const Gap(10),
                      Assets.icons.nextArrow.svg(),
                    ],
                  ),
                  onPressed: () async {
                    await controller.addWaiterAndTable('Waiter', pl);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TableNumberBottomsheet extends GetView<QuickReportController> {
  const TableNumberBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height),
      child: SingleChildScrollView(
        child: CommonBottomSheet(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Table Number',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ).paddingOnly(left: 20.w),
              /*Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Text(
                      'Table Number',
                      style: TextStyles.bold(16.sp),
                    ),
                  ),*/
              Gap(12.sp),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: CommonTextField(
                  controller: controller.tableNumberController,
                  hintText: 'Enter table number',
                ),
              ),
              Gap(20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: CommonButton(
                  widget: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Continue',
                        style: TextStyles.semiBold(
                          18,
                          fontColor: AppColors.white,
                        ),
                      ),
                      const Gap(10),
                      Assets.icons.nextArrow.svg(),
                    ],
                  ),
                  onPressed: () async {
                    await controller.addWaiterAndTable('Table', pl);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WaiterAndTableDeleteBottomSheet extends GetView<QuickReportController> {
  final String id;
  final String page;
  const WaiterAndTableDeleteBottomSheet(
      {super.key, required this.id, required this.page});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return Obx(() => Container(
          constraints: BoxConstraints(maxHeight: Get.height),
          child: SingleChildScrollView(
            child: CommonBottomSheet(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Actions',
                    style:
                        TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                  ),
                  Gap(10.h),
                  InkWell(
                    onTap: () {
                      Get.bottomSheet(
                        CommonDeleteWarningBottomSheet(
                          onCancel: () {
                            Get.back();
                          },
                          onClose: () {
                            Get.back();
                          },
                          onDelete: () async {
                            Get.back();
                            await controller.deleteWaiterAndTable(id, page, pl);
                          },
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 20.w),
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
                                  color: AppColors.f9f9f9,
                                  shape: BoxShape.circle),
                              alignment: Alignment.center,
                              child: Assets.icons.deleteGreen.svg(
                                color: AppColors.green,
                                height: 20,
                                width: 20,
                              ),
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
                  Gap(10.h),
                ],
              ),
            ),
          ),
        ));
  }
}
