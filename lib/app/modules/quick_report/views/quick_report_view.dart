import '../../../theme/common_widget/common_snack_bar.dart';
import 'add_collection_and_product_view.dart';

import '../../../../exports.dart';
import '../../create_collection_page/controllers/create_collection_page_controller.dart';
import '../../create_collection_page/views/create_collection_page_view.dart';
import '../../product_list_page/views/quick_product_card.dart';
import '../controllers/quick_report_controller.dart';
import 'cart_page_view.dart';
import 'widget/vertical_tab_bar_view.dart';

class QuickReportView extends GetView<QuickReportController> {
  final String? billId;

  const QuickReportView({super.key, this.billId});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<QuickReportController>(initState: (ctrlState) {
      controller.initPlatformState();
    }, builder: (ctrl) {
      return WillPopScope(
        onWillPop: () async {
          controller.onPressedQuickBillBack();
          return true;
        },
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: Scaffold(
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                onTap: controller.onPressedQuickBillBack,
                child: Center(child: Assets.icons.backArrow.svg()),
              ),
              title: Text(
                'Rapid Bills',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              ),
              actions: [
                // Padding(
                //     padding: EdgeInsets.symmetric(horizontal: 20.w),
                //     child: ElevatedButton(
                //       onPressed: () async {
                //         appController.getAllProductsOfCurrentBusiness('');
                //         Get.put(CreateCollectionPageController());
                //         await Get.to(() => const CreateCollectionPageView(
                //               page: 'RapidBill',
                //             ));
                //         await controller.getAllCollectionOfProduct();
                //       },
                //       style: ElevatedButton.styleFrom(
                //           padding: EdgeInsets.zero,
                //           elevation: 0,
                //           backgroundColor: AppColors().dynamicThemeColor,
                //           fixedSize: Size(150.w, 20.h)),
                //       child: Text(
                //         'Add Collection +',
                //         textAlign: TextAlign.center,
                //         style: TextStyles.semiBold(
                //           18.sp,
                //           fontColor: AppColors.white,
                //         ),
                //       ),
                //     )),
                IconButton(
                  onPressed: () async {
                    Get.to(() => const AddCollectionAndProductView());
                  },
                  icon: Tooltip(
                      message: 'Add Collection', child: Assets.icons.add.svg()),
                ),
                (controller.isSearchEnable)
                    ? IconButton(
                        onPressed: () async {
                          controller.isSearchEnable =
                              !controller.isSearchEnable;
                          controller.update();
                        },
                        icon: Assets.icons.close.svg(),
                      )
                    : IconButton(
                        onPressed: () async {
                          controller.isSearchEnable =
                              !controller.isSearchEnable;
                          controller.update();
                        },
                        icon: Assets.icons.search.svg(),
                      ),
                Gap(20.w)
              ],
            ),
            backgroundColor:
                controller.isSearchEnable ? AppColors.webBg : AppColors.white,
            body: (controller.isSearchEnable)
                ? ListView(
                    controller: controller.scrollController,
                    shrinkWrap: true,
                    children: [
                      Gap(10.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: CommonTextField(
                          fillColor: AppColors.white,
                          hintText: 'Search...',
                          controller: controller.searchController,
                          prefixIcon: SizedBox(
                            height: 18.sp,
                            width: 18.sp,
                            child: Center(child: Assets.icons.search.svg()),
                          ),
                          onChanged: (newVal) async {
                            controller.searchProduct(
                                newVal, controller.collectionData!);
                          },
                        ),
                      ),
                      Gap(10.h),
                      (controller.searchProductList.isEmpty)
                          ? Center(
                              heightFactor: 3.sp,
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
                          : GridView.builder(
                              shrinkWrap: true,
                              padding: const EdgeInsets.only(
                                  top: 10, left: 10, right: 10),
                              itemCount: controller.searchProductList.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: 0.90,
                                      mainAxisSpacing: 10,
                                      crossAxisSpacing: 10),
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return QuickProductCard(
                                  product: controller.searchProductList[index],
                                  index: index,
                                );
                              },
                            )
                    ],
                  )
                : (ctrl.isLoadCollection)
                    ? const Center(
                        child: SizedBox(
                            height: 50,
                            width: 50,
                            child: CircularProgressIndicator()))
                    : ctrl.collectionList.isNotEmpty
                        ? VerticalTabView(
                            tabsWidth: 130.w,
                            selectedTabBackgroundColor:
                                AppColors().dynamicThemeColor,
                            unSelectedTabBackgroundColor: AppColors.webBg,
                            tabBackgroundColor: Colors.white,
                            disabledChangePageFromContentView: false,
                            selectedTabTextStyle: TextStyles.regular(
                              16.sp,
                              fontColor: AppColors.white,
                            ),
                            tabTextStyle: TextStyles.regular(
                              16.sp,
                              fontColor: AppColors.black,
                            ),
                            onSelect: (tabIndex) {
                              controller.selectedTab = tabIndex;
                              controller.update();
                            },
                            tabsElevation: 0,
                            backgroundColor: AppColors.webBg,
                            tabs:
                                // ctrl.collectionList
                                //     .map(
                                //       (value) => Tab(
                                //         child: Text(
                                //           value.name ?? 'Collection',
                                //           textAlign: TextAlign.center,
                                //           style: TextStyles.semiBold(
                                //             18.sp,
                                //             fontColor: AppColors.white,
                                //           ),
                                //         ),
                                //       ),
                                //     )
                                //     .toList()
                                List.generate(
                                    ctrl.collectionList.length,
                                    (int index) => Tab(
                                          child: Text(
                                            ctrl.collectionList[index].name ??
                                                'Collection',
                                            textAlign: TextAlign.center,
                                            style: TextStyles.semiBold(18.sp,
                                                fontColor: (controller
                                                            .selectedTab ==
                                                        index)
                                                    ? AppColors.white
                                                    : AppColors.blueShade2nd),
                                          ),
                                        )),
                            contents: ctrl.collectionList
                                .map((value) => (value.products != null &&
                                        value.products!.isNotEmpty)
                                    ? GridView.builder(
                                        controller: controller.scrollController,
                                        padding: const EdgeInsets.only(
                                            top: 10,
                                            left: 10,
                                            right: 10,
                                            bottom: 10),
                                        itemCount: value.products?.length ?? 0,
                                        gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 2,
                                                childAspectRatio: 0.6,
                                                mainAxisSpacing: 10,
                                                crossAxisSpacing: 10),
                                        itemBuilder: (context, index) {
                                          return QuickProductCard(
                                            product: value.products![index],
                                            index: index,
                                          );
                                        },
                                      )
                                    : Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'No product found',
                                              style: TextStyles.regular(
                                                20.sp,
                                                fontColor: Colors.black,
                                              ),
                                            ),
                                            CommonButton(
                                              widget: Text(
                                                'Add Product',
                                                style: TextStyles.regular(
                                                  16.sp,
                                                  fontColor: Colors.white,
                                                ),
                                              ),
                                              onPressed: () {
                                                Get.to(() =>
                                                    const AddCollectionAndProductView());
                                              },
                                            ).paddingSymmetric(
                                                horizontal: 80.w,
                                                vertical: 10.h)
                                          ],
                                        ),
                                      ))
                                .toList(),
                          )
                        : Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text('No Product Found'),
                                const Gap(10),
                                SizedBox(
                                  width: 150,
                                  child: CommonButton(
                                    widget: Text(
                                      'Add Product',
                                      style: TextStyles.semiBold(18.sp,
                                          fontColor: AppColors.white),
                                    ),
                                    color: AppColors().dynamicThemeColor,
                                    onPressed: () async {
                                      appController
                                          .getAllProductsOfCurrentBusiness('');
                                      Get.put(CreateCollectionPageController());
                                      await Get.to(
                                          () => const CreateCollectionPageView(
                                                page: 'RapidBill',
                                              ));
                                      await controller
                                          .getAllCollectionOfProduct();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                        child: InkWell(
                      onTap: () {
                        controller.showDraftBottomsheet(pl, context);
                      },
                      child: Container(
                        height: 55,
                        color: AppColors.grey929da9,
                        child: Center(
                          child: Text(
                            'Draft Order',
                            style: TextStyles.semiBold(18.sp,
                                fontColor: AppColors.white),
                          ),
                        ),
                      ),
                    )),
                    Expanded(
                        child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: ctrl.isParcelTypeSelected
                                        ? AppColors().dynamicThemeColor
                                        : AppColors.webBg),
                                onPressed: () {
                                  ctrl.isParcelTypeSelected = true;
                                  ctrl.isDineInTypeSelected = false;
                                  ctrl.update();
                                },
                                child: Text(
                                  'Parcel Items',
                                  style: TextStyles.semiBold(14.sp,
                                      fontColor: ctrl.isParcelTypeSelected
                                          ? AppColors.white
                                          : AppColors.grey929da9),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ))
                            .paddingOnly(left: 8, right: 4, top: 5, bottom: 5)),
                    Expanded(
                        child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: ctrl.isDineInTypeSelected
                                        ? AppColors().dynamicThemeColor
                                        : AppColors.webBg),
                                onPressed: () {
                                  ctrl.isParcelTypeSelected = false;
                                  ctrl.isDineInTypeSelected = true;
                                  ctrl.update();
                                },
                                child: Text(
                                  'Dine-In',
                                  style: TextStyles.semiBold(14.sp,
                                      fontColor: ctrl.isDineInTypeSelected
                                          ? AppColors.white
                                          : AppColors.grey929da9),
                                ))
                            .paddingOnly(right: 8, left: 4, top: 5, bottom: 5)),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                        child: InkWell(
                      onTap: () {
                        controller.showDiscardWarningDialog(context);
                      },
                      child: Container(
                        height: 65.h,
                        color: AppColors.blueShade2nd,
                        child: Center(
                          child: Text(
                            'Discard Order',
                            style: TextStyles.semiBold(20.sp,
                                fontColor: AppColors.white),
                          ),
                        ),
                      ),
                    )),
                    Expanded(
                        child: InkWell(
                      onTap: () {
                        if (controller.cartProductList.isEmpty) {
                          showSnackBar(
                              title: 'Rapid Bill',
                              message: 'Please select Item',
                              bgColor: AppColors.red);
                        } else {
                          Get.to(() => const CartPageView());
                        }
                      },
                      child: Container(
                        height: 65.h,
                        color: AppColors().dynamicThemeColor,
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                (ctrl.cartProductList.length <= 1)
                                    ? '${ctrl.cartProductList.length} item added'
                                    : '${ctrl.cartProductList.length} items added',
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
              ],
            ),
          ),
        ),
      );

      // );
    });
  }
}
