part of 'product_list_page_view.dart';

class ProductView extends GetView<ProductListPageController> {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductListPageController>(builder: (ctrl) {
      return Obx(() {
        if (!appController.isAPiLoading) {
          if (controller.tileTypeMenuSelected) {
            if (controller.productList.isNotEmpty) {
              return ProductTileView(
                page: 'product',
              );
            } else {
              return Center(
                heightFactor: 2.5.sp,
                child: Padding(
                  padding: EdgeInsets.only(right: 5.w),
                  child: SizedBox(
                    height: 200.h,
                    child: Lottie.asset('assets/animation/No_Data_Found.zip',
                        fit: BoxFit.cover),
                  ),
                ),
              );
            }
          } else {
            if (controller.productList.isNotEmpty) {
              return ProductCardView(
                page: 'product',
              );
            } else {
              return Center(
                heightFactor: 2.5.sp,
                child: Padding(
                  padding: EdgeInsets.only(right: 5.w),
                  child: SizedBox(
                    height: 200.h,
                    child: Lottie.asset('assets/animation/No_Data_Found.zip',
                        fit: BoxFit.cover),
                  ),
                ),
              );
            }
          }
        } else {
          return const ProductLoadingWidget();
        }
      });
    });
  }
}
