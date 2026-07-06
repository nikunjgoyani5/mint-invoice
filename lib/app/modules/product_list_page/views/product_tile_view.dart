part of 'product_list_page_view.dart';

class ProductTileView extends StatelessWidget {
  String? page;

  ProductTileView({super.key, this.page});

  Product? product;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductListPageController>(builder: (ctrl) {
      return Padding(
        padding: EdgeInsets.only(
            bottom: 10.h /*(page == 'CollectionList' ? 0 : 85.h)*/),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            if (page == 'CollectionList') {
              product = ctrl.selectedCollection[0].product![index];
            } else {
              product = ctrl.productList[index];
            }
            return Stack(
              children: [
                GestureDetector(
                  onLongPress: () {
                    if (ctrl.isProductSelected != 'Batch') {
                      if (page == 'CollectionList') {
                        ctrl.onLongPresseed(
                            ctrl.selectedCollection[0].product![index]);
                      } else {
                        ctrl.onLongPresseed(ctrl.productList[index]);
                      }
                    }
                  },
                  onTap: () {
                    if (ctrl.isProductSelected == 'Batch') {
                      Get.to(() =>
                          BatchDetailsView(product: ctrl.productList[index]));
                    } else {
                      if (page == 'CollectionList') {
                        Get.to(
                          () => ProductDetailsView(
                            product: ctrl.selectedCollection[0].product![index],
                            page: 'Inventory',
                          ),
                        );
                      } else {
                        Get.to(
                          () => ProductDetailsView(
                            product: ctrl.productList[index],
                            page: 'Inventory',
                          ),
                        );
                      }
                    }
                  },
                  child: Container(
                    height: 120.h,
                    width: Get.width,
                    decoration: BoxDecoration(
                      color: (product?.selectedQuantity ?? 0) == 0
                          ? AppColors.white
                          : AppColors().dynamicThemeColor.withOpacity(.15),
                      border: Border.all(
                          color: (product?.selectedQuantity ?? 0) == 0
                              ? AppColors.white
                              : AppColors().dynamicThemeColor),
                      borderRadius: BorderRadius.circular(14.r),
                      boxShadow: const [
                        BoxShadow(
                            color: AppColors.tileBoxShadow,
                            spreadRadius: 0,
                            blurRadius: 0,
                            offset: Offset(0, 2)),
                      ],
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
                                  url: product?.thumbnail ?? ''),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product?.title ?? '',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyles.semiBold(18.sp),
                                ),
                                Gap(2.h),
                                Text(
                                  (ctrl.data == 'Purchase List' ||
                                          ctrl.data == 'Purchase')
                                      ? '${appController.currencySymbol} ${moneyFormatter(double.parse(product?.purchasePrice?.toString() ?? '0'))}'
                                      : '${appController.currencySymbol} ${moneyFormatter(double.parse(product?.sellingPrice?.toString() ?? '0'))}',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors.black),
                                ),
                              ],
                            ),
                          ),
                          // const Spacer(),
                          if (ctrl.data != 'Inventory')
                            QtyButton(
                              width: 120.w,
                              height: 35.h,
                              totalQty: product?.quantity?.toInt() ?? 0,
                              onQtyTap: () {
                                ctrl.openProductQtySheet(
                                  index: index,
                                  product: ctrl.productList[index],
                                );
                              },
                              onQtyChanged: (p0, totalQty) {
                                if (totalQty == 0) {
                                  ctrl.openBatchBottomSheet(
                                      ctrl.productList[index], p0);
                                } else {
                                  if (page == 'CollectionList') {
                                    if (p0 >
                                        ctrl.selectedCollection[0]
                                            .product![index].quantity!
                                            .toInt()) {
                                      ctrl.openBatchBottomSheet(
                                          ctrl.selectedCollection[0]
                                              .product![index],
                                          p0);
                                    } else {
                                      ctrl.onChangeQtyFunc(
                                          p0,
                                          ctrl.selectedCollection[0]
                                              .product![index]);
                                      ctrl.selectedCollection[0].product![index]
                                          .selectedQuantity = p0;
                                      for (var element in ctrl.productList) {
                                        if (ctrl.selectedCollection[0]
                                                .product![index].id ==
                                            element.id) {
                                          element.selectedQuantity = p0;
                                        }
                                      }
                                    }
                                  } else {
                                    if (p0 >
                                        ctrl.productList[index].quantity!) {
                                      ctrl.openBatchBottomSheet(
                                          ctrl.productList[index], p0);
                                    } else {
                                      ctrl.onChangeQtyFunc(
                                          p0, ctrl.productList[index]);
                                      ctrl.productList[index].selectedQuantity =
                                          p0;
                                      for (var element
                                          in ctrl.selectedCollection) {
                                        for (var productss
                                            in element.product!) {
                                          if (productss ==
                                              ctrl.selectedCollection[0]
                                                  .product![index]) {
                                            productss.selectedQuantity = p0;
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              },
                              initialValue: (page == 'CollectionList')
                                  ? ctrl.selectedCollection[0].product![index]
                                      .selectedQuantity
                                  : ctrl.productList[index].selectedQuantity,
                            )
                        ],
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    // margin: EdgeInsets.only(
                    //   right: 1.sp,
                    //   top: 1.sp,
                    // ),
                    height: 25.h,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    constraints: BoxConstraints(maxWidth: 250.w),
                    decoration: BoxDecoration(
                      color: ((product?.quantity?.toInt() ?? 0) != 0)
                          ? AppColors().dynamicThemeColor
                          : AppColors.redFFD7D7,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8.r),
                        topRight: Radius.circular(14.r),
                      ),
                      border: Border(
                        top: BorderSide(
                          color: (product?.selectedQuantity ?? 0) != 0
                              ? AppColors().dynamicThemeColor
                              : (((product?.quantity?.toInt() ?? 0) != 0))
                                  ? AppColors().dynamicThemeColor
                                  : AppColors.redFFD7D7,
                        ),
                        right: BorderSide(
                          color: (product?.selectedQuantity ?? 0) != 0
                              ? AppColors().dynamicThemeColor
                              : (((product?.quantity?.toInt() ?? 0) != 0))
                                  ? AppColors().dynamicThemeColor
                                  : AppColors.redFFD7D7,
                        ),
                      ),
                    ),
                    child: Text(
                      ((product?.quantity?.toInt() ?? 0) != 0)
                          ? '${product?.quantity?.toInt() ?? 0} ${product?.unit?.symbol ?? 'PCS'}'
                          : 'Qty: ${product?.quantity?.toInt() ?? 0}',
                      style: TextStyles.semiBold(
                        15.sp,
                        fontColor: ((product?.quantity?.toInt() ?? 0) != 0)
                            ? Colors.white
                            : AppColors.red812121,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            );
          },
          separatorBuilder: (context, index) => Gap(12.sp),
          itemCount: (page == 'CollectionList')
              ? ctrl.selectedCollection[0].product!.length
              : ctrl.productList.length,
        ),
      );
    });
  }
}
