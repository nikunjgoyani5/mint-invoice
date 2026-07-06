part of 'service_create_page_view.dart';

class ServiceGSTBottomSheetView extends GetView<ServiceCreatePageController> {
  final String taxType;
  const ServiceGSTBottomSheetView({super.key, required this.taxType});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height),
      child: SingleChildScrollView(
        controller: controller.scrollController,
        child: CommonBottomSheet(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'GST Tax List',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ),
              GetBuilder<ServiceCreatePageController>(builder: (ctrl) {
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.gstDataList.length,
                  separatorBuilder: (context, index) => Gap(5.sp),
                  padding: EdgeInsets.symmetric(horizontal: 15.sp),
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
                        groupValue: controller.selectedPurchaseTaxWithValue,
                        onChanged: (value) {
                          controller.totalPurchaseTax =
                              controller.gstDataList[index].value;
                          controller.purchaseTaxController.text =
                              controller.totalPurchaseTax.toString();
                          controller
                              .calculatePurchaseBasePrice(TaxWith.withTax);
                          controller.update();
                          Get.back();
                        },
                        value: controller.gstDataList[index],
                        title: Row(
                          children: [
                            Text(
                              '${controller.gstDataList[index].label}@ ${controller.gstDataList[index].value}%',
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
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
