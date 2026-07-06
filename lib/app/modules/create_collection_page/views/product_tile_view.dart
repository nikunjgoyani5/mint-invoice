import '../../../data/models/all_product_reaponse.dart';
import '../../../service/money_formatter.dart';
import '../../../utils/app_image_viewer.dart';

import '../../../../exports.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../controllers/create_collection_page_controller.dart';

class ProductTileView extends GetView<CreateCollectionPageController> {
  const ProductTileView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (context, index) => Gap(12.sp),
      itemCount: appController.businessProducts.length,
      itemBuilder: (context, index) {
        Product product = appController.businessProducts[index];
        return GestureDetector(
          onTap: () {
            controller.onChangedTick(product, !product.isSelected!);
          },
          child: Container(
            height: 120.h,
            width: Get.width,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(5.r),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 17),
                    width: 67,
                    height: 67,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Center(
                      child: AppImageViewer.showNetworkImage(
                          url: product.thumbnail ?? ''),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.semiBold(18.sp),
                        ),
                        Gap(2.h),
                        Text(
                          (controller.productListPageController?.data
                                          .toString()
                                          .toLowerCase() ==
                                      'purchase list' ||
                                  controller.productListPageController?.data
                                          .toString()
                                          .toLowerCase() ==
                                      'purchase')
                              ? '${appController.currencySymbol} ${moneyFormatter(double.parse(product.purchasePrice?.toString() ?? '0'))}'
                              : '${appController.currencySymbol} ${moneyFormatter(double.parse(product.sellingPrice?.toString() ?? '0'))}',
                          style: TextStyles.semiBold(16.sp,
                              fontColor: AppColors.black),
                        ),
                      ],
                    ),
                  ),
                  GetBuilder<CreateCollectionPageController>(builder: (ctrl) {
                    return CustomCheckbox(
                      shape: BoxShape.circle,
                      size: 20.sp,
                      value: product.isSelected!,
                      checkColor: AppColors.white,
                      activeColor: AppColors().dynamicThemeColor,
                      onChanged: (val) {
                        controller.onChangedTick(product, val);
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
