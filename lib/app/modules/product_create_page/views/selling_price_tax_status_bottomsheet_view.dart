part of 'product_create_page_view.dart';

class SellingPriceTaxStatusBottomsheetView
    extends GetView<ProductCreatePageController> {
  const SellingPriceTaxStatusBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Tax Type',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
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
                controller.sellingPriceTaxStatus = TaxWith.withTax;
                controller.calculateProductFinalAmount();
                controller.update();
                Get.back();
              },
              value: TaxWith.withTax,
            ),
            onTap: () {
              controller.sellingPriceTaxStatus = TaxWith.withTax;
              controller.calculateProductFinalAmount();
              controller.update();
              Get.back();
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
                controller.sellingPriceTaxStatus = TaxWith.withoutTax;
                controller.calculateProductFinalAmount();
                controller.update();
                Get.back();
              },
              value: TaxWith.withoutTax,
            ),
            onTap: () {
              controller.sellingPriceTaxStatus = TaxWith.withoutTax;
              controller.calculateProductFinalAmount();
              controller.update();
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}
