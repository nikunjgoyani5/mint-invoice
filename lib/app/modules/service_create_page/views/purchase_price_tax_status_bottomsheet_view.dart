part of 'service_create_page_view.dart';

class ServicePurchasePriceTaxStatusBottomsheetView
    extends GetView<ServiceCreatePageController> {
  const ServicePurchasePriceTaxStatusBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              groupValue: controller.purchasePriceTaxStatus,
              onChanged: (value) {
                controller.purchasePriceTaxStatus = Tax.withTax;
                Get.back();
                controller.update();
              },
              value: Tax.withTax,
            ),
            onTap: () {
              controller.purchasePriceTaxStatus = Tax.withTax;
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
              groupValue: controller.purchasePriceTaxStatus,
              onChanged: (value) {
                controller.purchasePriceTaxStatus = Tax.withoutTax;
                Get.back();
                controller.update();
              },
              value: Tax.withoutTax,
            ),
            onTap: () {
              controller.purchasePriceTaxStatus = Tax.withoutTax;
              Get.back();
              controller.update();
            },
          ),
        ],
      ),
    );
  }
}
