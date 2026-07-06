import 'dart:convert';

import '../../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../controllers/quick_report_controller.dart';

import '../../../../../exports.dart';

class TaxBottomsheet extends GetView<QuickReportController> {
  const TaxBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      height: MediaQuery.of(context).size.height - 70.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Tax List & Add New Tax',
            style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
          ).paddingOnly(left: 20.w),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: controller.addNewTaxPressed,
                icon: Assets.icons.add.svg(),
                label: Text(
                  'Add New Tax',
                  style: TextStyles.semiBold(14, fontColor: AppColors.green),
                ),
              ),
            ],
          ),


          GetBuilder<QuickReportController>(builder: (controller) {
            return     controller.taxList.isEmpty && controller.gstDataList.isEmpty?

            Expanded(
              child: Center(
                  child: Text(
                    'No Tax Found.',
                    style: TextStyles.semiBold(14),

                  )),
            ):
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.taxList.length,
                      itemBuilder: (context, index) {
                        return Obx(() => Container(
                          padding: EdgeInsets.only(right: 10.w),
                          decoration: BoxDecoration(
                            color: AppColors.webBg,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: GestureDetector(
                            onLongPress: () {
                              Get.bottomSheet(
                                CommonDeleteWarningBottomSheet(
                                  onClose: () {
                                    Get.back();
                                  },
                                  onCancel: () {
                                    Get.back();
                                  },
                                  onDelete: () {
                                    controller.taxList.removeAt(index);
                                    controller.onPressedTotalTax();
                                    Get.back();
                                    controller.update();
                                  },
                                ),
                                isScrollControlled: true,
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.only(right: 10.w),
                              decoration: BoxDecoration(
                                color: AppColors.webBg,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: RadioListTile(
                                activeColor: AppColors.green,
                                contentPadding: EdgeInsets.zero,
                                visualDensity: VisualDensity.comfortable,
                                groupValue:
                                controller.selectedSellingTaxWithValue,
                                onChanged: (value) {
                                  log(jsonEncode(value));
                                  controller.selectedSellingTaxWithValue =
                                  controller.taxList[index];
                                  controller.update();
                                  controller.onPressedTotalTax();
                                  Get.back();
                                },
                                value: controller.taxList[index],
                                title: Row(
                                  children: [
                                    Text(
                                      controller.taxList[index].label!,
                                      style: TextStyles.bold(
                                        14,
                                        fontColor: AppColors.black,
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      '${controller.taxList[index].value} %',
                                      style: TextStyles.bold(
                                        14,
                                        fontColor: AppColors.grey929da9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ));
                      },
                    ),
                    Gap(5.h),
                    if (appController.selectedBusiness?.countryCode
                        ?.toLowerCase() ==
                        'in')
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.gstDataList.length,
                        separatorBuilder: (context, index) => Gap(5.sp),
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        itemBuilder: (context, index) {
                          return Container(
                            padding: EdgeInsets.only(right: 10.w),
                            decoration: BoxDecoration(
                              color: AppColors.webBg,
                              borderRadius: BorderRadius.circular(10.r),
                            ),

                            child: RadioListTile(
                              activeColor: AppColors.green,
                              contentPadding: EdgeInsets.zero,
                              visualDensity: VisualDensity.comfortable,
                              groupValue:
                              controller.selectedSellingTaxWithValue,
                              onChanged: (value) {
                                log(jsonEncode(value));
                                controller.selectedSellingTaxWithValue =
                                controller.gstDataList[index];
                                controller.update();
                                controller.onPressedTotalTax();
                                Get.back();
                              },
                              value: controller.gstDataList[index],
                              title: Row(
                                children: [
                                  Text(
                                    controller.gstDataList[index].label +
                                        '@ ${controller.gstDataList[index].value}%',
                                    style: TextStyles.bold(
                                      14,
                                      fontColor: AppColors.black,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '${controller.gstDataList[index].value} %',
                                    style: TextStyles.bold(
                                      14,
                                      fontColor: AppColors.grey929da9,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            );
          },),
        ],
      ),
    );
  }
}
