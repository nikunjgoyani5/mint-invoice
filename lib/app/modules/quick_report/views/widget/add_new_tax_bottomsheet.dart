import '../../../../../exports.dart';
import '../../../../service/two_decimal_input_formatter.dart';
import '../../controllers/quick_report_controller.dart';

class AddQuickBillTaxBottomsheetView extends GetView<QuickReportController> {
  const AddQuickBillTaxBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        constraints: BoxConstraints(maxHeight: Get.height),
        child: SingleChildScrollView(
          controller: controller.scrollController,
          child: CommonBottomSheet(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Add New Tax',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ).paddingOnly(left: 20.w),
                Gap(20.h),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                  separatorBuilder: (context, index) => const Gap(8),
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Label',
                                style: TextStyles.semiBold(14.sp),
                              ),
                              Gap(10.sp),
                              CommonTextField(
                                maxLines: 1,
                                controller: controller
                                    .customTaxControllerList[index].name,
                                keyboardType: TextInputType.streetAddress,
                                hintText: 'Enter Label (GST/TDS)',
                                validator: (p0) {
                                  if (p0 == null || p0.isEmpty) {
                                    return S.of(context).pleaseEnterACity;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                        Gap(12.sp),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Tax in Percentage',
                                style: TextStyles.semiBold(14.sp),
                              ),
                              Gap(10.sp),
                              CommonTextField(
                                maxLines: 1,
                                controller: controller
                                    .customTaxControllerList[index].percentage,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  TwoDecimalInputFormatter(),
                                ],
                                hintText: 'Enter Tax in Percentage',
                                onChanged: (val) {
                                  controller.onChnagedTaxAmountPr(
                                      val,
                                      controller.customTaxControllerList[index]
                                          .percentage);
                                },
                                validator: (p0) {
                                  if (p0 == null || p0.isEmpty) {
                                    return S.of(context).pleaseEnterAPostalCode;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                  itemCount: controller.customTaxControllerList.length,
                ),
                Gap(20.h),
                // TextButton.icon(
                //   onPressed: controller.addMoreCustomTaxPressed,
                //   icon: Assets.icons.add.svg(),
                //   label: Text(
                //     'Add More',
                //     style: TextStyles.semiBold(14,
                //         fontColor: AppColors.green),
                //   ),
                // ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: CommonButton(
                    widget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Save',
                          style: TextStyles.semiBold(
                            18,
                            fontColor: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                    onPressed: controller.onPressedContinue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
