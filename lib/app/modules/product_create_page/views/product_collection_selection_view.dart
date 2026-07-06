part of 'product_create_page_view.dart';

class ProductSelectCollectionPageView
    extends GetView<ProductCreatePageController> {
  const ProductSelectCollectionPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductCreatePageController>(builder: (ctrl) {
      return GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: Scaffold(
          backgroundColor: AppColors.webBg,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              child: Center(child: Assets.icons.backArrow.svg()),
              onTap: () {
                Get.back();
              },
            ),
            title: Text(
              'Select Collection',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
            actions: [
              if (!controller.isCollectionSearchEneble)
                IconButton(
                  onPressed: () {
                    ctrl.productSelectionFocusNode.requestFocus();
                    controller.isCollectionSearchEneble =
                        !controller.isCollectionSearchEneble;
                    if (controller.isCollectionSearchEneble == false) {
                      controller.searchCollectionController.clear();
                      controller.searchedCollectionList =
                          controller.collectionList;
                    }
                    controller.update();
                  },
                  icon: Assets.icons.search.svg(),
                ),
            ],
          ),
          bottomNavigationBar: (controller.searchedCollectionList
                      .any((e) => e.easyAccess == true) &&
                  controller.searchedCollectionList.isNotEmpty)
              ? Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10) +
                          (Platform.isIOS
                              ? const EdgeInsets.only(bottom: 10)
                              : EdgeInsets.zero),
                  child: CommonButton(
                    widget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Add',
                          style: TextStyles.semiBold(20.sp,
                              fontColor: AppColors.white),
                        ),
                        Gap(10.w),
                        Assets.icons.nextArrow.svg(),
                      ],
                    ),
                    onPressed: controller.onAddPressed,
                  ),
                )
              : const SizedBox.shrink(),
          body: Column(
            children: [
              Visibility(
                visible: controller.isCollectionSearchEneble,
                child: Padding(
                  padding: EdgeInsets.only(
                      left: 20.w, top: 8.h, right: 20.w, bottom: 8.h),
                  child: CommonTextField(
                    hintText: 'Search...',
                    fillColor: AppColors.white,
                    controller: controller.searchCollectionController,
                    focusNode: ctrl.productSelectionFocusNode,
                    prefixIcon: SizedBox(
                      height: 18.sp,
                      width: 18.sp,
                      child: Center(child: Assets.icons.search.svg()),
                    ),
                    onChanged: (newVal) {
                      controller.searchCollectionList(newVal);
                      if (newVal.isEmpty) {
                        controller.isCollectionSearchEneble = false;
                        controller.update();
                      }
                    },
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: 20.w,
                  top: (controller.isCollectionSearchEneble == false)
                      ? 20.h
                      : 8.h,
                  right: 20.w,
                  bottom: 20.h,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: 'HISTORY',
                        children: [
                          TextSpan(
                            text: ' & CREATE',
                            style: TextStyles.semiBold(16.sp),
                          ),
                        ],
                        style: TextStyles.semiBold(16.sp,
                            fontColor: AppColors().dynamicThemeColor),
                      ),
                    ),
                    GestureDetector(
                      onTap: controller.menuTypeChanged,
                      child: Container(
                        height: 35.h,
                        width: 35.w,
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Center(child: Obx(() {
                          if (controller.tileTypeMenuSelected) {
                            return Assets.icons.cardMenu.svg();
                          } else {
                            return Assets.icons.tileMenu.svg();
                          }
                        })),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: (controller.searchedCollectionList.isEmpty)
                    ? Center(
                        child: Lottie.asset(
                          Assets.animation.noDataFound.path,
                          height: 200.h,
                          fit: BoxFit.cover,
                        ),
                      )
                    : (controller.tileTypeMenuSelected)
                        ? ListView.separated(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            shrinkWrap: true,
                            itemCount: controller.searchedCollectionList.length,
                            itemBuilder: (context, index) {
                              ProductCollectionData collection =
                                  controller.searchedCollectionList[index];
                              return GestureDetector(
                                onTap: () {
                                  controller.onChangedTick(
                                    collection,
                                    !(collection.easyAccess ?? false),
                                  );
                                },
                                child: Container(
                                  height: 120.h,
                                  width: Get.width,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(14.r),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        margin:
                                            const EdgeInsets.only(right: 17),
                                        width: 67,
                                        height: 67,
                                        clipBehavior: Clip.hardEdge,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14.r),
                                        ),
                                        child: Center(
                                          child:
                                              AppImageViewer.showNetworkImage(
                                                  url: collection.thumbnail ??
                                                      ''),
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              collection.name ?? '',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyles.semiBold(
                                                18.sp,
                                              ),
                                            ),
                                            Gap(2.h),
                                            Expanded(
                                              child: ListView.separated(
                                                separatorBuilder:
                                                    (BuildContext context,
                                                            int index) =>
                                                        Gap(1.h),
                                                itemCount: collection
                                                        .products?.length ??
                                                    0,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  Product product = collection
                                                          .products?[index] ??
                                                      Product();
                                                  return Text(
                                                    '• ${product.title ?? ''}',
                                                    style: TextStyles.semiBold(
                                                        15.sp,
                                                        fontColor:
                                                            AppColors.b4b4b4),
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      CustomCheckbox(
                                        shape: BoxShape.circle,
                                        size: 20.sp,
                                        value: collection.easyAccess ?? false,
                                        checkColor: AppColors.white,
                                        activeColor:
                                            AppColors().dynamicThemeColor,
                                        onChanged: (val) {
                                          controller.onChangedTick(
                                              collection, val);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => Gap(12.sp),
                          )
                        : GridView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            shrinkWrap: true,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 180 / 200,
                            ),
                            itemCount: controller.searchedCollectionList.length,
                            itemBuilder: (context, index) {
                              ProductCollectionData collection =
                                  controller.searchedCollectionList[index];
                              return GestureDetector(
                                onTap: () {
                                  controller.onChangedTick(
                                    collection,
                                    !(collection.easyAccess ?? false),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Stack(
                                        children: [
                                          SizedBox(
                                            height: 150.h,
                                            width: Get.size.width,
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(10.r),
                                                topRight: Radius.circular(10.r),
                                              ),
                                              child: AppImageViewer
                                                  .showNetworkImage(
                                                      url: collection.thumbnail,
                                                      boxFit: BoxFit.cover),
                                            ),
                                          ),
                                          Positioned(
                                            top: 10,
                                            right: 10,
                                            child: CustomCheckbox(
                                              shape: BoxShape.circle,
                                              size: 25.sp,
                                              value: collection.easyAccess ??
                                                  false,
                                              checkColor: AppColors.white,
                                              activeColor:
                                                  AppColors().dynamicThemeColor,
                                              onChanged: (val) {
                                                controller.onChangedTick(
                                                    collection, val);
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                      Gap(20.h),
                                      Text(
                                        collection.name ?? '',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: TextStyles.bold(18.sp),
                                      ).paddingSymmetric(horizontal: 5),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
