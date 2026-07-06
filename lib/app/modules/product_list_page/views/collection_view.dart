part of 'product_list_page_view.dart';

class CollectionView extends GetView<ProductListPageController> {
  const CollectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductListPageController>(builder: (ctrl) {
      return ListView(
        controller: controller.scrollController,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          Obx(() {
            if (controller.isLoadCollection == false) {
              if (controller.tileTypeMenuSelected) {
                if (controller.collectionList.isNotEmpty) {
                  return CollectionTileView();
                } else {
                  return Center(
                    heightFactor: 2.5.sp,
                    child: Padding(
                      padding: EdgeInsets.only(right: 5.w),
                      child: SizedBox(
                        height: 200.h,
                        child: Lottie.asset(
                            'assets/animation/No_Data_Found.zip',
                            fit: BoxFit.cover),
                      ),
                    ),
                  );
                }
              } else {
                if (controller.collectionList.isNotEmpty) {
                  return const CollectionCardView();
                } else {
                  return Center(
                    heightFactor: 2.5.sp,
                    child: Padding(
                      padding: EdgeInsets.only(right: 5.w),
                      child: SizedBox(
                        height: 200.h,
                        child: Lottie.asset(
                            'assets/animation/No_Data_Found.zip',
                            fit: BoxFit.cover),
                      ),
                    ),
                  );
                }
              }
            } else {
              return const ProductLoadingWidget();
            }
          }),
        ],
      );
    });
  }
}
