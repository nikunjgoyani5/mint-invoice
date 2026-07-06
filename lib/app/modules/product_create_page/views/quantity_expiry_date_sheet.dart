part of 'product_create_page_view.dart';

class QuantityExpiryDateSheet extends GetView<ProductCreatePageController> {
  const QuantityExpiryDateSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Quantity & Expiry Date',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
            Gap(20.h),
            Text(
              'Product Quantity',
              style: TextStyles.bold(16.sp),
            ),
            Gap(12.h),
            CommonTextField(
              hintText: 'Product Quantity',
              controller: controller.productQtyController,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
              ],
              keyboardType: const TextInputType.numberWithOptions(
                signed: true,
                decimal: true,
              ),
            ),
            Gap(20.h),
            Text(
              'Expiry Date',
              style: TextStyles.bold(16.sp),
            ),
            Gap(12.h),
            CommonTextField(
              hintText: 'Expiry Date',
              controller: controller.expiryDateController,
              keyboardType: TextInputType.number,
              readOnly: true,
              onTap: controller.data != null ? null : controller.pickExpiryDate,
              suffixIcon: const Icon(
                Icons.calendar_today,
                color: AppColors.grey929da9,
              ),
            ),
            Gap(20.h),
            CommonButton(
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
                  const Gap(10),
                  Assets.icons.nextArrow.svg(),
                ],
              ),
              onPressed: () {
                controller.productQtyController =
                    controller.productQtyController;
                controller.calculateProductFinalAmount();
                // controller.onChnagedVal();
                Get.back();
              },
            ),
            Gap(20.h),
          ],
        ),
      ),
    );
  }
}
