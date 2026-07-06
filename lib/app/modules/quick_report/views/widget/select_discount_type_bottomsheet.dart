import '../../../../../exports.dart';
import '../../controllers/quick_report_controller.dart';

class SelectDiscountTypeBottomsheet extends GetView<QuickReportController> {
  const SelectDiscountTypeBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Obx(() => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Gap(4.sp),
              Container(
                height: 4,
                width: 80,
                decoration: BoxDecoration(
                    color: AppColors.grey929da9,
                    borderRadius: BorderRadius.circular(50)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Discount Type',
                      style: TextStyles.bold(22),
                    ),
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Assets.icons.close.svg(),
                    ),
                  ],
                ),
              ),
              const Separator(),
              ListTile(
                title: Text(
                  'In Amount',
                  style: TextStyles.semiBold(18, fontColor: AppColors.c545454),
                ),
                leading: Radio(
                  groupValue: controller.selectedDiscountType,
                  onChanged: (value) {
                    if (controller.selectedDiscountType ==
                        DiscountWith.inPurcentage) {
                      controller.totalDiscount = 0.0;
                      controller.discountController.clear();
                    }
                    controller.selectedDiscountType = DiscountWith.inAmount;
                    controller.update();
                    Get.back();
                  },
                  value: DiscountWith.inAmount,
                ),
                onTap: () {
                  if (controller.selectedDiscountType ==
                      DiscountWith.inPurcentage) {
                    controller.totalDiscount = 0.0;
                    controller.discountController.clear();
                  }
                  controller.selectedDiscountType = DiscountWith.inAmount;
                  controller.update();
                  Get.back();
                },
              ),
              ListTile(
                title: Text(
                  'In Percentage',
                  style: TextStyles.semiBold(18, fontColor: AppColors.c545454),
                ),
                leading: Radio(
                  groupValue: controller.selectedDiscountType,
                  onChanged: (value) {
                    if (controller.selectedDiscountType ==
                        DiscountWith.inAmount) {
                      controller.totalDiscount = 0.0;
                      controller.discountController.clear();
                    }
                    controller.selectedDiscountType = DiscountWith.inPurcentage;
                    controller.update();
                    Get.back();
                  },
                  value: DiscountWith.inPurcentage,
                ),
                onTap: () {
                  if (controller.selectedDiscountType ==
                      DiscountWith.inAmount) {
                    controller.totalDiscount = 0.0;
                    controller.discountController.clear();
                  }
                  controller.selectedDiscountType = DiscountWith.inPurcentage;
                  controller.update();
                  Get.back();
                },
              ),
            ],
          )),
    );
  }
}
