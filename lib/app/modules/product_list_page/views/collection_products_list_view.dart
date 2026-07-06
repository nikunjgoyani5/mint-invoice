part of 'product_list_page_view.dart';

class CollectionProductListPageView extends GetView<ProductListPageController> {
  int index = 0;
  String? collectionID;
  CollectionProductListPageView({
    super.key,
    required this.index,
    this.collectionID,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductListPageController>(builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Obx(() => Text(
                '${controller.selectedCollection[0].name}',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              )),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              children: [
                Gap(20.h),
                CommonTextField(
                  hintText: 'Search...',
                  fillColor: AppColors.white,
                  controller: controller.searchController,
                  prefixIcon: SizedBox(
                    height: 18.sp,
                    width: 18.sp,
                    child: Center(child: Assets.icons.search.svg()),
                  ),
                  onChanged: (newVal) {
                    controller.searchCollectionProduct(newVal, index);
                  },
                ),
                Gap(20.h),
                (controller.selectedCollection[0].product!.isEmpty)
                    ? Center(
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
                      )
                    : ProductCardView(
                        page: 'CollectionList',
                        collectionID: collectionID,
                      )
              ],
            ),
          ),
        ),
      );
    });
  }
}
