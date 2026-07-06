part of 'service_create_page_view.dart';

class ServiceSellingPriceTaxStatusBottomsheetView
    extends GetView<ServiceCreatePageController> {
  const ServiceSellingPriceTaxStatusBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      child: Column(
        children: [
          Text(
            'Tax Type',
            style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
          ),
          const Separator(),
          ListTile(
            title: Text(
              'With Tax',
              style: TextStyles.semiBold(18, fontColor: AppColors.c545454),
            ),
            leading: Radio(
              groupValue: controller.sellingPriceTaxStatus,
              onChanged: (value) {
                controller.sellingPriceTaxStatus = Tax.withTax;
                controller.calculateProductFinalAmount();
                Get.back();
                controller.update();
              },
              value: Tax.withTax,
            ),
            onTap: () {
              controller.sellingPriceTaxStatus = Tax.withTax;
              controller.calculateProductFinalAmount();
              Get.back();
              controller.update();
            },
          ),
          ListTile(
            title: Text(
              'Without Tax',
              style: TextStyles.semiBold(18, fontColor: AppColors.c545454),
            ),
            leading: Radio(
              groupValue: controller.sellingPriceTaxStatus,
              onChanged: (value) {
                controller.sellingPriceTaxStatus = Tax.withoutTax;
                controller.calculateProductFinalAmount();
                Get.back();
                controller.update();
              },
              value: Tax.withoutTax,
            ),
            onTap: () {
              controller.sellingPriceTaxStatus = Tax.withoutTax;
              controller.calculateProductFinalAmount();
              Get.back();
              controller.update();
            },
          ),
        ],
      ),
    );
  }
}
