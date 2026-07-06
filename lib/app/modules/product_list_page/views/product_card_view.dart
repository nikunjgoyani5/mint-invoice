part of 'product_list_page_view.dart';

class ProductCardView extends StatelessWidget {
  String? page;
  String? collectionID;

  ProductCardView({super.key, this.page, this.collectionID});

  Product? product;
  ProductListPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(bottom: 10.h),
        child: GetBuilder<ProductListPageController>(builder: (ctrl) {
          return GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 170 / 230,
            ),
            physics: const NeverScrollableScrollPhysics(),
            itemCount: (page == 'CollectionList')
                ? controller.selectedCollection[0].product!.length
                // ? controller.selectedCollection[0].product!.length
                : controller.productList.length,
            itemBuilder: (context, index) {
              if (page == 'CollectionList') {
                product = controller.selectedCollection[0].product![index];
              } else {
                product = controller.productList[index];
              }
              if (controller.productList.isEmpty) {
                return Center(
                  child: SizedBox(
                    height: 200.h,
                    child: Lottie.asset('assets/animation/No_Data_Found.zip',
                        fit: BoxFit.cover),
                  ),
                );
              }
              return Stack(
                children: [
                  GestureDetector(
                    onLongPress: () {
                      if (controller.isProductSelected != 'Batch') {
                        if (page == 'CollectionList') {
                          controller.onLongPresseed(
                            controller.selectedCollection[0].product![index],
                            isFromCollection: true,
                            collectionID: collectionID,
                          );
                        } else {
                          controller
                              .onLongPresseed(controller.productList[index]);
                        }
                      }
                    },
                    child: Container(
                      // padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: (product?.selectedQuantity ?? 0) == 0
                            ? AppColors.white
                            : AppColors().dynamicThemeColor.withOpacity(0.2),
                        // : AppColors().dynamicThemeColor.withOpacity(.15),
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                            color: (product?.selectedQuantity ?? 0) == 0
                                ? AppColors.white
                                : AppColors().dynamicThemeColor),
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
                          GestureDetector(
                            onTap: () {
                              if (controller.isProductSelected != 'Batch') {
                                if (page == 'CollectionList') {
                                  Get.to(() => ProductDetailsView(
                                        product: controller
                                            .selectedCollection[0]
                                            .product![index],
                                        page: 'Inventory',
                                      ));
                                } else {
                                  Get.to(() => ProductDetailsView(
                                        product: controller.productList[index],
                                        page: 'Inventory',
                                      ));
                                }
                              } else {
                                Get.to(() => BatchDetailsView(
                                      product: controller.productList[index],
                                    ));
                              }
                            },
                            child: SizedBox(
                              height: (controller.data != 'Inventory')
                                  ? 120.h
                                  : 145.h,
                              width: Get.size.width,
                              child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10.r),
                                  topRight: Radius.circular(10.r),
                                ),
                                child: AppImageViewer.showNetworkImage(
                                    url: product!.thumbnail,
                                    boxFit: BoxFit.cover),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                product?.title ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyles.bold(18.sp),
                              ).paddingSymmetric(horizontal: 5),
                              Text(
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                (controller.data == 'Purchase List' ||
                                        controller.data == 'Purchase')
                                    ? '${appController.currencySymbolOnly} ${moneyFormatter(double.parse(product?.purchasePrice?.toString() ?? '0'))}'
                                    : '${appController.currencySymbolOnly} ${moneyFormatter(double.parse(product?.sellingPrice?.toString() ?? '0'))}',
                                /*(controller.data == 'Purchase List' ||
                                        controller.data == 'Purchase')
                                    ? '${appController.currencySymbolOnly} ${double.parse(product?.purchasePrice?.toString() ?? '0').toStringAsFixed(2)}'
                                    : '${appController.currencySymbolOnly} ${double.parse(product?.sellingPrice?.toString() ?? '0').toStringAsFixed(2)}',*/
                                style: TextStyles.medium(16.sp),
                              ),
                            ],
                          ),
                          // const Separator(
                          //   color: AppColors.d9d9d9,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Expanded(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       Text(
                                //         product!.priceWithTax != 0
                                //             ? '${appController.currencySymbol} ${product!.priceWithTax?.toStringAsFixed(1)}'
                                //             : '${appController.currencySymbol} ${product!.priceWithoutTax?.toStringAsFixed(1)}',
                                //         // '${appController.currencySymbol} ${product!.priceWithTax?.toStringAsFixed(1)}',
                                //         style: TextStyles.semiBold(16.sp,
                                //             fontColor: AppColors().dynamicThemeColor),
                                //         overflow: TextOverflow.ellipsis,
                                //       ),
                                //       Text(
                                //         'Unit: ${product!.quantity}',
                                //         style: TextStyles.medium(12.sp,
                                //             fontColor: AppColors.c666666),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                                // const SizedBox(
                                //   width: 5,
                                // ),
                                if (controller.data != 'Inventory')
                                  GetBuilder<ProductListPageController>(
                                      builder: (ctrl) {
                                    return QtyButton(
                                      width: 120.w,
                                      height: 40.h,
                                      totalQty: product?.quantity?.toInt() ?? 0,
                                      onQtyTap: () {
                                        controller.openProductQtySheet(
                                          index: index,
                                          product:
                                              controller.productList[index],
                                        );
                                      },
                                      onQtyChanged: (p0, totalQty) {
                                        if (totalQty == 0) {
                                          controller.openBatchBottomSheet(
                                              controller.productList[index],
                                              p0);
                                        } else {
                                          if (page == 'CollectionList') {
                                            if (p0 >
                                                controller.selectedCollection[0]
                                                    .product![index].quantity!
                                                    .toInt()) {
                                              controller.openBatchBottomSheet(
                                                  controller
                                                      .selectedCollection[0]
                                                      .product![index],
                                                  p0);
                                            } else {
                                              controller.onChangeQtyFunc(
                                                  p0,
                                                  controller
                                                      .selectedCollection[0]
                                                      .product![index]);
                                              controller
                                                  .selectedCollection[0]
                                                  .product![index]
                                                  .selectedQuantity = p0;
                                              for (var element
                                                  in controller.productList) {
                                                if (controller
                                                        .selectedCollection[0]
                                                        .product![index]
                                                        .id ==
                                                    element.id) {
                                                  element.selectedQuantity = p0;
                                                }
                                              }
                                            }
                                          } else {
                                            if (p0 >
                                                controller.productList[index]
                                                    .quantity!) {
                                              if (controller.data ==
                                                      'Purchase' ||
                                                  controller.data ==
                                                      'Purchase List') {
                                                controller.onChangeQtyFunc(
                                                    p0,
                                                    controller
                                                        .productList[index]);
                                                controller.productList[index]
                                                    .selectedQuantity = p0;
                                                for (var element in controller
                                                    .selectedCollection) {
                                                  for (var productss
                                                      in element.product!) {
                                                    if (productss ==
                                                        controller
                                                            .selectedCollection[
                                                                0]
                                                            .product![index]) {
                                                      productss
                                                          .selectedQuantity = p0;
                                                    }
                                                  }
                                                }
                                              } else {
                                                controller.openBatchBottomSheet(
                                                    controller
                                                        .productList[index],
                                                    p0);
                                              }
                                            } else {
                                              controller.onChangeQtyFunc(
                                                  p0,
                                                  controller
                                                      .productList[index]);
                                              controller.productList[index]
                                                  .selectedQuantity = p0;
                                              for (var element in controller
                                                  .selectedCollection) {
                                                for (var productss
                                                    in element.product!) {
                                                  if (productss ==
                                                      controller
                                                          .selectedCollection[0]
                                                          .product![index]) {
                                                    productss.selectedQuantity =
                                                        p0;
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      },
                                      initialValue: (page == 'CollectionList')
                                          ? controller.selectedCollection[0]
                                              .product![index].selectedQuantity
                                          : controller.productList[index]
                                              .selectedQuantity,
                                    );
                                  })
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: const Alignment(1, -1),
                    child: Container(
                      height: 30.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: ((product?.quantity?.toInt() ?? 0) != 0)
                            ? AppColors().dynamicThemeColor
                            : AppColors.redFFD7D7,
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
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8.r),
                          topRight: Radius.circular(14.r),
                        ),
                      ),
                      child: Center(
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
                  ),
                ],
              );
            },
          );
        }));
  }
}
