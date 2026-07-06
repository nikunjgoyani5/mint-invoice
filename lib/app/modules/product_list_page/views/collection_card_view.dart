part of 'product_list_page_view.dart';

class CollectionCardView extends GetView<ProductListPageController> {
  const CollectionCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: GetBuilder<ProductListPageController>(builder: (ctrl) {
        return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 180 / 200,
            ),
            // itemCount: appController.collectionList.length,
            itemCount: controller.collectionData == null
                ? 0
                : controller.collectionList.length,
            itemBuilder: (context, i) {
              ProductCollectionData collection = controller.collectionList[i];
              return GestureDetector(
                onTap: () {
                  controller.openCollectionProductList(
                    controller.collectionList[i].products!,
                    controller.collectionList[i].name!,
                    i,
                    collectionID: controller.collectionList[i].id,
                  );
                },
                onLongPress: () {
                  controller.onCollectionLongPressed(
                    controller.collectionList[i],
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10.r),
                    boxShadow: const [
                      BoxShadow(
                          color: AppColors.tileBoxShadow,
                          spreadRadius: 0,
                          blurRadius: 0,
                          offset: Offset(0, 3)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 150.h,
                        width: Get.size.width,
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10.r),
                            topRight: Radius.circular(10.r),
                          ),
                          child: AppImageViewer.showNetworkImage(
                              url: collection.thumbnail, boxFit: BoxFit.cover),
                        ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Text(
                        collection.name ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyles.bold(16.sp),
                      ).paddingSymmetric(horizontal: 5),
                      // const Spacer(),
                      // SizedBox(
                      //   height: 52,
                      //   child: SingleChildScrollView(
                      //     child: ListView(
                      //       physics: const NeverScrollableScrollPhysics(),
                      //       shrinkWrap: true,
                      //       children: [
                      //         for (int j = 0;
                      //             j < collection.products!.length;
                      //             j++)
                      //           Text(
                      //             '• ${collection.products![j].title}',
                      //             style: TextStyles.semiBold(15.sp,
                      //                 fontColor: AppColors.grey929da9),
                      //           )
                      //       ],
                      //     ),
                      //   ),
                      // )
                    ],
                  ),
                ),
              );
            });
      }),
    );
  }
}
