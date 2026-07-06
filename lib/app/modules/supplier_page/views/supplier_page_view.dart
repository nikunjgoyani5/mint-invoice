import '../../../../main.dart';

import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/supplier_model.dart';
import '../controllers/supplier_page_controller.dart';
import 'create_supplier_page.dart';
import 'supplier_detail_page.dart';

class SupplierPageView extends GetView<SupplierPageController> {
  const SupplierPageView({super.key});
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<SupplierPageController>(builder: (ctrl) {
      return GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: Scaffold(
            backgroundColor: AppColors.webBg,
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                onTap: () {
                  Get.back();
                },
                child: Center(child: Assets.icons.backArrow.svg()),
              ),
              title: Text(
                'Supplier',
                style: TextStyles.semiBold(
                  20.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              actions: [
                if (controller.searchedSupplier.isNotEmpty)
                  if (!controller.isSearchOpen)
                    IconButton(
                      onPressed: controller.openSearchField,
                      icon: Assets.icons.search.svg(),
                    ),
              ],
            ),
            floatingActionButton: Padding(
              padding: EdgeInsets.all(10.sp),
              child: InkWell(
                onTap: () {
                  HapticFeedback.selectionClick();
                  Get.to(() => const CreateSupplierPageView(fromAdd: false));
                },
                child: Assets.images.createNewDarkBtn.svg(),
              ),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            body:
                // return Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 10.sp),
                //   child: SingleChildScrollView(
                //     child: Column(
                //       children: [
                //         Visibility(
                //           visible: controller.isSearchOpen,
                //           child: Padding(
                //             padding: EdgeInsets.only(top: 10.h),
                //             child: CommonTextField(
                //               hintText: 'Search...',
                //               fillColor: AppColors.white,
                //               controller: controller.searchController,
                //               prefixIcon: SizedBox(
                //                 height: 18.sp,
                //                 width: 18.sp,
                //                 child: Center(child: Assets.icons.search.svg()),
                //               ),
                //               onChanged: (newVal) async {
                //                 controller.searchSupplier(newVal);
                //               },
                //             ),
                //           ),
                //         ),
                //         Gap(10.h),
                //         ListView.separated(
                //           shrinkWrap: true,
                //           separatorBuilder: (BuildContext context, int index) =>
                //               Gap(20.h),
                //           physics: const NeverScrollableScrollPhysics(),
                //           itemCount: 3,
                //           itemBuilder: (BuildContext context, int index) {
                //             return GestureDetector(
                //               onTap: () {
                //                 Get.to(() => SupplierDetailPage());
                //               },
                //               onLongPress: () {
                //                 controller.openActionSheet(
                //                     /*
                //                     controller.searchedSupplier[index], pl*/
                //                     );
                //               },
                //               child: Container(
                //                 height: 78.h,
                //                 // margin: (controller.searchedSupplier[index].id ==
                //                 //         controller.searchedSupplier.last.id)
                //                 //     ? const EdgeInsets.only(bottom: 70)
                //                 //     : null,
                //                 width: Get.width,
                //                 decoration: BoxDecoration(
                //                   color: AppColors.white,
                //                   borderRadius: BorderRadius.circular(10),
                //                   boxShadow: [
                //                     BoxShadow(
                //                       color: AppColors.boxShadow.withOpacity(.05),
                //                       blurRadius: 1,
                //                       spreadRadius: 1,
                //                       offset: const Offset(0.0, 2),
                //                     ),
                //                   ],
                //                 ),
                //                 child: Padding(
                //                   padding: EdgeInsets.symmetric(horizontal: 22.sp),
                //                   child: Row(
                //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //                     children: [
                //                       Row(
                //                         children: [
                //                           Container(
                //                             height: 40.sp,
                //                             width: 40.sp,
                //                             decoration: const BoxDecoration(
                //                               color: AppColors().dynamicThemeColor,
                //                               shape: BoxShape.circle,
                //                             ),
                //                             child: Center(
                //                               child: Text(
                //                                 'T',
                //                                 style: TextStyles.semiBold(
                //                                   16.sp,
                //                                   fontColor: AppColors.white,
                //                                 ),
                //                               ),
                //                             ),
                //                           ),
                //                           Gap(13.w),
                //                           Text(
                //                             'Test Name',
                //                             overflow: TextOverflow.ellipsis,
                //                             style: TextStyles.semiBold(
                //                               16.sp,
                //                               fontColor: AppColors.blueShade2nd,
                //                             ),
                //                           ),
                //                         ],
                //                       ),
                //                       Icon(
                //                         Icons.navigate_next,
                //                         color: AppColors.grey929da9,
                //                         size: 20.sp,
                //                       ),
                //                     ],
                //                   ),
                //                 ),
                //               ),
                //             );
                //           },
                //         ),
                //       ],
                //     ),
                //   ),
                // );
                StreamBuilder<SupplierModel>(
              stream: controller.supplierDataStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                } else if (snapshot.hasData) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.sp),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Visibility(
                            visible: controller.isSearchOpen,
                            child: Padding(
                              padding: EdgeInsets.only(top: 10.h),
                              child: CommonTextField(
                                hintText: 'Search...',
                                fillColor: AppColors.white,
                                controller: controller.searchController,
                                focusNode: controller.searchFocusNode,
                                prefixIcon: SizedBox(
                                  height: 18.sp,
                                  width: 18.sp,
                                  child:
                                      Center(child: Assets.icons.search.svg()),
                                ),
                                onChanged: (newVal) async {
                                  controller.searchSupplier(newVal);
                                  if (newVal.isEmpty) {
                                    controller.isSearchOpen = false;
                                    controller.update();
                                  }
                                },
                              ),
                            ),
                          ),
                          Gap(10.h),
                          controller.searchedSupplier.isEmpty
                              ? Center(
                                  heightFactor: 4.5.sp,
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
                              : ListView.separated(
                                  controller: controller.scrollController,
                                  shrinkWrap: true,
                                  separatorBuilder:
                                      (BuildContext context, int index) =>
                                          Gap(20.h),
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: controller.searchedSupplier.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return GestureDetector(
                                      onTap: () async {
                                        await adService.showInterAds(() async {
                                          await Get.to(
                                            () => SupplierDetailPage(
                                              supplierId: controller
                                                  .searchedSupplier[index].id!,
                                              clearAmount: controller
                                                  .searchedSupplier[index]
                                                  .clear!
                                                  .toDouble(),
                                              unClearAmount: controller
                                                  .searchedSupplier[index]
                                                  .unclear!
                                                  .toDouble(),
                                              totalAmount: controller
                                                  .searchedSupplier[index]
                                                  .totalAmount!
                                                  .toDouble(),
                                              purchases: controller
                                                  .searchedSupplier[index]
                                                  .purchases,
                                            ),
                                          );
                                        }, AdsLabel.supplierIntrestitial);
                                      },
                                      onLongPress: () {
                                        controller.openActionSheet(
                                            controller.searchedSupplier[index],
                                            pl);
                                      },
                                      child: Container(
                                        height: 85.h,
                                        margin: (controller
                                                    .searchedSupplier[index]
                                                    .id ==
                                                controller
                                                    .searchedSupplier.last.id)
                                            ? const EdgeInsets.only(bottom: 70)
                                            : null,
                                        width: Get.width,
                                        decoration: BoxDecoration(
                                            color: AppColors.white,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            boxShadow: const [
                                              BoxShadow(
                                                color: AppColors.tileBoxShadow,
                                                spreadRadius: 0,
                                                blurRadius: 0,
                                                offset: Offset(0, 3),
                                              ),
                                            ]),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 22.sp),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    CircleAvatar(
                                                      radius: 25.r,
                                                      backgroundColor:
                                                          getRandomColor(),
                                                      child: Text(
                                                        appController
                                                            .getFirstLetter(
                                                          ctrl
                                                                  .searchedSupplier[
                                                                      index]
                                                                  .name ??
                                                              '',
                                                        ),
                                                        style: TextStyles.bold(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.white,
                                                        ),
                                                      ),
                                                    ),
                                                    Gap(13.w),
                                                    Expanded(
                                                      child: Text(
                                                          controller
                                                              .searchedSupplier[
                                                                  index]
                                                              .name!,
                                                          style: TextStyles
                                                              .semiBold(
                                                            16.sp,
                                                            fontColor: AppColors
                                                                .blueShade2nd,
                                                          ),
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Gap(10.w),
                                              Icon(
                                                Icons.navigate_next,
                                                color: AppColors.grey929da9,
                                                size: 20.sp,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ],
                      ),
                    ),
                  );
                } else if (ConnectionState.waiting ==
                    snapshot.connectionState) {
                  controller.getAllSupplier();
                  return const Center(
                      child: SizedBox(
                          height: 50,
                          width: 50,
                          child: CircularProgressIndicator()));
                } else {
                  return Center(
                      child: SizedBox(
                          height: 150,
                          width: 150,
                          child: Lottie.asset(
                              'assets/animation/No_Data_Found.zip',
                              fit: BoxFit.cover)));
                }
              },
            )),
      );
    });
  }
}
