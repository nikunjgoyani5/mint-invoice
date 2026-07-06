import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/product_collection_response_model.dart';
import '../../../service/money_formatter.dart';
import '../../../utils/app_image_viewer.dart';
import '../../../utils/firebase_events.dart';
import '../controllers/product_list_page_controller.dart';
import 'batch/batch_details_view.dart';
import 'product_details_view.dart';
import 'product_loading_widget.dart';

part 'collection_card_view.dart';

part 'collection_products_list_view.dart';

part 'collection_tile_view.dart';

part 'collection_view.dart';

part 'product_card_view.dart';

part 'product_tile_view.dart';

part 'product_view.dart';

class ProductListPageView extends GetView<ProductListPageController> {
  const ProductListPageView({super.key});

  @override
  Widget build(BuildContext context) {
    // void showTutorial() {
    //   controller.tutorialCoachMark = TutorialCoachMark(
    //     targets: controller.targets,
    //     colorShadow: Colors.black,
    //     alignSkip: Alignment.topLeft,
    //     textStyleSkip: TextStyles.regular(19.sp, fontColor: AppColors.white),
    //     textSkip: 'SKIP',
    //     paddingFocus: 5,
    //     opacityShadow: 0.8,
    //     onSkip: () {
    //       if (controller.tutorialCoachMark != null) {
    //         controller.tutorialCoachMark!.finish();
    //       }
    //       return false;
    //     },
    //   )..show(context: context);
    // }

    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: GetBuilder<ProductListPageController>(
          initState: (state) {},
          builder: (controller) {
            return Scaffold(
              appBar: AppBar(
                scrolledUnderElevation: 0,
                leading: InkWell(
                  child: Center(child: Assets.icons.backArrow.svg()),
                  onTap: () {
                    Get.back();
                  },
                ),
                title: Text(
                  'Product',
                  style: TextStyles.semiBold(22.sp,
                      fontColor: AppColors.blueShade2nd),
                ),
                actions: [
                  /*
              (controller.isProductSelected == 'Product' &&
                          controller.productList.isNotEmpty) ||
                      (controller.isProductSelected == 'Collection' &&
                          controller.collectionList.isNotEmpty)
                  ? IconButton(
                      onPressed: () {
                        controller.isSearchEnable = !controller.isSearchEnable;
                        if (controller.isSearchEnable == false) {
                          controller.searchController.clear();
                          controller.searchProductList('');
                          controller.searchCollectionList('');
                        }
                        controller.update();
                      },
                      icon: Assets.icons.search.svg(),
                    )
                  : const SizedBox.shrink(),*/
                  (controller.isProductSelected == 'Batch' ||
                          controller.isProductSelected == 'Expired' ||
                          controller.isProductSelected == 'History')
                      ? const SizedBox.shrink()
                      : TextButton(
                          onPressed: () {
                            FirebaseEvents.setFirebaseEvent(
                                'product_list_add_new_product_event', {});
                            HapticFeedback.vibrate();
                            if (controller.isProductSelected == 'Product') {
                              Get.toNamed(
                                Routes.PRODUCT_CREATE_PAGE,
                                arguments: [null, controller.data],
                              );
                            } else if (controller.isProductSelected ==
                                'Collection') {
                              Get.toNamed(Routes.CREATE_COLLECTION_PAGE);
                            }
                          },
                          child: Row(
                            children: [
                              Icon(
                                Icons.add,
                                color: AppColors().dynamicThemeColor,
                              ),
                              Text(
                                'Add New',
                                style: TextStyles.regular(
                                  17.sp,
                                  fontColor: AppColors().dynamicThemeColor,
                                ),
                              )
                            ],
                          ))
                ],
              ),
              backgroundColor: AppColors.webBg,
              body: Stack(
                children: [
                  ListView(
                    controller: controller.scrollController,
                    // controller: controller.scrollController,
                    // padding: EdgeInsets.all(20.sp),
                    children: [
                      Gap(20.h),
                      SizedBox(
                        height: 45.h,
                        child: SingleChildScrollView(
                          controller: controller.scrollController,
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Gap(20.w),
                              Obx(() => GestureDetector(
                                    onTap: () async {
                                      controller.isProductSelected = 'Product';
                                      controller.searchController.clear();
                                      appController.closeKeyboard();
                                      controller.searchProductList('');
                                      controller.update();
                                    },
                                    child: AnimatedContainer(
                                      // margin: EdgeInsets.only(left: 20.h),
                                      duration: 200.milliseconds,
                                      height: 35.h,
                                      width: 130.w,
                                      decoration: BoxDecoration(
                                        color: controller.isProductSelected ==
                                                'Product'
                                            ? AppColors().dynamicThemeColor
                                            : AppColors.white,
                                        borderRadius:
                                            BorderRadius.circular(50.r),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Product',
                                          style: TextStyles.medium(
                                            16.sp,
                                            fontColor:
                                                controller.isProductSelected ==
                                                        'Product'
                                                    ? AppColors.white
                                                    : null,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )),
                              Gap(16.sp),
                              Obx(() => GestureDetector(
                                    onTap: () async {
                                      controller.isProductSelected =
                                          'Collection';
                                      controller.searchController.clear();
                                      appController.closeKeyboard();
                                      controller.update();
                                      controller.searchCollectionList('');
                                    },
                                    child: AnimatedContainer(
                                      duration: 200.milliseconds,
                                      height: 35.h,
                                      width: 130.w,
                                      decoration: BoxDecoration(
                                        color: controller.isProductSelected ==
                                                'Collection'
                                            ? AppColors().dynamicThemeColor
                                            : AppColors.white,
                                        borderRadius:
                                            BorderRadius.circular(50.r),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Collection',
                                          style: TextStyles.medium(
                                            16.sp,
                                            fontColor:
                                                controller.isProductSelected ==
                                                        'Collection'
                                                    ? AppColors.white
                                                    : null,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )),
                              Gap(16.sp),
                              if (controller.data == 'Inventory')
                                Obx(() => GestureDetector(
                                      onTap: () {
                                        controller.isProductSelected = 'Batch';
                                        controller.searchController.clear();
                                        appController.closeKeyboard();
                                        controller.searchProductList('');
                                        controller.update();
                                      },
                                      child: AnimatedContainer(
                                        duration: 200.milliseconds,
                                        height: 35.h,
                                        width: 130.w,
                                        decoration: BoxDecoration(
                                          color: controller.isProductSelected ==
                                                  'Batch'
                                              ? AppColors().dynamicThemeColor
                                              : AppColors.white,
                                          borderRadius:
                                              BorderRadius.circular(50.r),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Batch',
                                            style: TextStyles.medium(
                                              16.sp,
                                              fontColor: controller
                                                          .isProductSelected ==
                                                      'Batch'
                                                  ? AppColors.white
                                                  : null,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )),
                              Gap(20.w),
                            ],
                          ),
                        ),
                      ),
                      Gap(10.h),
                      Row(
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
                              width: 35.h,
                              decoration: const BoxDecoration(
                                color: AppColors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Center(child: Obx(() {
                                if (controller.tileTypeMenuSelected == false) {
                                  return Assets.icons.cardMenu.svg();
                                } else {
                                  return Assets.icons.tileMenu.svg();
                                }
                              })),
                            ),
                          ),
                        ],
                      ).paddingSymmetric(horizontal: 20),
                      Gap(12.sp),
                      CommonTextField(
                        hintText: 'Search...',
                        fillColor: AppColors.white,
                        controller: controller.searchController,
                        prefixIcon: SizedBox(
                          height: 18.sp,
                          width: 18.sp,
                          child: Center(child: Assets.icons.search.svg()),
                        ),
                        onChanged: (newVal) async {
                          if (controller.isProductSelected == 'Product' ||
                              controller.isProductSelected == 'Batch') {
                            controller.searchProductList(newVal);
                          } else {
                            controller.searchCollectionList(newVal);
                          }
                        },
                      ).paddingSymmetric(horizontal: 20),
                      Gap(15.sp),
                      Obx(() {
                        if (controller.isProductSelected == 'Product') {
                          return const ProductView();
                        } else if (controller.isProductSelected ==
                            'Collection') {
                          return const CollectionView();
                        } else /*if (controller.isProductSelected == 'Batch')*/ {
                          return const ProductView();
                        } /*else {
                      return const HistoryBatchTileView();
                    }*/
                      }).paddingSymmetric(horizontal: 20),
                    ],
                  ),
                  if (controller.isLoading)
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 5.h),
                        child: const LinearProgressIndicator(),
                      ),
                    )
                ],
              ),
              bottomNavigationBar: (controller.data == 'Inventory')
                  ? const SizedBox.shrink()
                  : ((controller.data == 'Invoice' &&
                              controller.createInvoicePageController
                                  .selectedProducts.isNotEmpty) ||
                          (controller.data == 'Estimate' &&
                              controller.createEstimatePageController
                                  .selectedProducts.isNotEmpty) ||
                          (controller.data == 'Delivery' &&
                              controller.createDeliveryPageController
                                  .selectedProducts.isNotEmpty) ||
                          (controller.data == 'Purchase' &&
                              controller.createPurchaseRecordPageController
                                  .selectedProducts.isNotEmpty) ||
                          (controller.data == 'Purchase List' &&
                              controller.createPurchaseListPageController
                                  .selectedProducts.isNotEmpty))
                      ? Padding(
                          padding: EdgeInsets.only(
                              bottom: Platform.isIOS ? 25.h : 0.h),
                          child: Row(
                            children: [
                              Expanded(
                                  child: InkWell(
                                onTap: () async {
                                  if (controller.data == 'Invoice') {
                                    controller.createInvoicePageController
                                        .selectedProducts
                                        .clear();
                                    controller.createInvoicePageController
                                        .update();
                                  } else if (controller.data == 'Estimate') {
                                    controller.createEstimatePageController
                                        .selectedProducts
                                        .clear();
                                    controller.createEstimatePageController
                                        .update();
                                  } else if (controller.data == 'Delivery') {
                                    controller.createDeliveryPageController
                                        .selectedProducts
                                        .clear();
                                    controller.createDeliveryPageController
                                        .update();
                                  } else if (controller.data == 'Purchase') {
                                    controller
                                        .createPurchaseRecordPageController
                                        .selectedProducts
                                        .clear();
                                    controller
                                        .createPurchaseRecordPageController
                                        .update();
                                  } else if (controller.data ==
                                      'Purchase List') {
                                    controller.createPurchaseListPageController
                                        .selectedProducts
                                        .clear();
                                    controller.createPurchaseListPageController
                                        .update();
                                  }

                                  controller.update();
                                  await appController
                                      .getAllProductsOfCurrentBusiness('');
                                },
                                child: Container(
                                  height: 65.h,
                                  color: AppColors.blueShade2nd,
                                  child: Center(
                                    child: Text(
                                      'Clear Selection',
                                      style: TextStyles.semiBold(20.sp,
                                          fontColor: AppColors.white),
                                    ),
                                  ),
                                ),
                              )),
                              Expanded(
                                  child: InkWell(
                                onTap: () {
                                  Get.back();
                                },
                                child: Container(
                                  height: 65.h,
                                  color: AppColors().dynamicThemeColor,
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          (controller.data == 'Invoice')
                                              ? controller
                                                          .createInvoicePageController
                                                          .selectedProducts
                                                          .length <=
                                                      1
                                                  ? '${controller.createInvoicePageController.selectedProducts.length} item added'
                                                  : '${controller.createInvoicePageController.selectedProducts.length} items added'
                                              : (controller.data == 'Estimate')
                                                  ? controller
                                                              .createEstimatePageController
                                                              .selectedProducts
                                                              .length <=
                                                          1
                                                      ? '${controller.createEstimatePageController.selectedProducts.length} item added'
                                                      : '${controller.createEstimatePageController.selectedProducts.length} items added'
                                                  : (controller.data ==
                                                          'Delivery')
                                                      ? controller
                                                                  .createDeliveryPageController
                                                                  .selectedProducts
                                                                  .length <=
                                                              1
                                                          ? '${controller.createDeliveryPageController.selectedProducts.length} item added'
                                                          : '${controller.createDeliveryPageController.selectedProducts.length} items added'
                                                      : (controller.data ==
                                                              'Purchase')
                                                          ? controller
                                                                      .createPurchaseRecordPageController
                                                                      .selectedProducts
                                                                      .length <=
                                                                  1
                                                              ? '${controller.createPurchaseRecordPageController.selectedProducts.length} item added'
                                                              : '${controller.createPurchaseRecordPageController.selectedProducts.length} items added'
                                                          : (controller.data ==
                                                                  'Purchase List')
                                                              ? controller
                                                                          .createPurchaseListPageController
                                                                          .selectedProducts
                                                                          .length <=
                                                                      1
                                                                  ? '${controller.createPurchaseListPageController.selectedProducts.length} item added'
                                                                  : '${controller.createPurchaseListPageController.selectedProducts.length} items added'
                                                              : controller
                                                                          .createInvoicePageController
                                                                          .selectedProducts
                                                                          .length <=
                                                                      1
                                                                  ? '${controller.createInvoicePageController.selectedProducts.length} item added'
                                                                  : '${controller.createInvoicePageController.selectedProducts.length} items added',
                                          style: TextStyles.semiBold(20.sp,
                                              fontColor: AppColors.white),
                                        ),
                                        Gap(20.sp),
                                        Assets.icons.nextArrow.svg()
                                      ],
                                    ),
                                  ),
                                ),
                              )),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
            );
          }),
    );
  }
}
