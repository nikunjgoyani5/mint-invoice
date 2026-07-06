part of 'product_create_page_view.dart';

class PurchasePriceTaxStatusBottomsheetView
    extends GetView<ProductCreatePageController> {
  const PurchasePriceTaxStatusBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductCreatePageController>(builder: (controller) {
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
                groupValue: controller.purchasePriceTaxStatus,
                onChanged: (value) {
                  controller.purchasePriceTaxStatus = TaxWith.withTax;
                  controller.calculatePurchaseBasePrice(
                      controller.purchasePriceTaxStatus);
                  controller.update();
                  Get.back();
                },
                value: TaxWith.withTax,
              ),
              onTap: () {
                controller.purchasePriceTaxStatus = TaxWith.withTax;
                controller.calculatePurchaseBasePrice(
                    controller.purchasePriceTaxStatus);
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
                groupValue: controller.purchasePriceTaxStatus,
                onChanged: (value) {
                  controller.purchaseGSTTax = ProductTax();
                  controller.purchaseTaxController.clear();
                  controller.purchasePriceTaxStatus = TaxWith.withoutTax;
                  controller.calculatePurchaseBasePrice(
                      controller.purchasePriceTaxStatus);
                  controller.update();
                  Get.back();
                },
                value: TaxWith.withoutTax,
              ),
              onTap: () {
                controller.purchaseGSTTax = ProductTax();
                controller.purchaseTaxController.clear();
                controller.purchasePriceTaxStatus = TaxWith.withoutTax;
                controller.calculatePurchaseBasePrice(
                    controller.purchasePriceTaxStatus);
                controller.update();
                Get.back();
              },
            ),
          ],
        ),
      );
    });
  }
}
