import 'package:dotted_line/dotted_line.dart';
import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/purchase_list_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/status_label.dart';
import '../controllers/purchase_list_page_controller.dart';

class ViewAllPurchaseList extends StatefulWidget {
  const ViewAllPurchaseList({super.key});

  @override
  State<ViewAllPurchaseList> createState() => _ViewAllPurchaseListState();
}

class _ViewAllPurchaseListState extends State<ViewAllPurchaseList> {
  FocusNode purchaseListSearchNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<PurchaseListPageController>(builder: (controller) {
      return WillPopScope(
        onWillPop: () async {
          controller.searchController.clear();
          controller.searchPurchaseList('');
          return true;
        },
        child: Scaffold(
          backgroundColor: AppColors.webBg,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: () {
                controller.searchController.clear();
                controller.searchPurchaseList('');
                Get.back();
              },
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Purchase List',
              style: TextStyles.semiBold(
                20.sp,
                fontColor: AppColors.blueShade2nd,
              ),
            ),
            actions: [
              if (!controller.isSearchEnable)
                IconButton(
                  onPressed: () {
                    purchaseListSearchNode.requestFocus();
                    controller.isSearchEnable = !controller.isSearchEnable;
                    if (controller.isSearchEnable == false) {
                      controller.searchedPurchaseList =
                          controller.purchaseListData;
                    }
                    controller.update();
                  },
                  icon: Assets.icons.search.svg(),
                ),
            ],
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                Visibility(
                  visible: controller.isSearchEnable,
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: CommonTextField(
                      hintText: 'Search...',
                      fillColor: AppColors.white,
                      controller: controller.searchController,
                      focusNode: purchaseListSearchNode,
                      prefixIcon: SizedBox(
                        height: 18.sp,
                        width: 18.sp,
                        child: Center(child: Assets.icons.search.svg()),
                      ),
                      onChanged: (newVal) async {
                        await controller.searchPurchaseList(newVal);
                        if (newVal.isEmpty) {
                          controller.isSearchEnable = false;
                          controller.update();
                        }
                      },
                    ),
                  ),
                ),
                Gap(10.h),
                (controller.searchedPurchaseList.isEmpty)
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
                    : Expanded(
                        child: ListView.separated(
                          controller: controller.scrollController,
                          shrinkWrap: true,
                          separatorBuilder: (context, index) => Gap(10.h),
                          itemCount: controller.searchedPurchaseList.length,
                          itemBuilder: (context, index) {
                            PurchaseListData data =
                                controller.searchedPurchaseList[index];

                            /// == == == NEEL == == == ==
                            return GestureDetector(
                              onTap: () async {
                                await adService.showInterAds(() async {
                                  await Get.toNamed(
                                    Routes.CREATE_PURCHASE_LIST_PAGE,
                                    arguments:
                                        controller.searchedPurchaseList[index],
                                  );
                                }, AdsLabel.purchaseListIntrestitial);
                              },
                              onLongPress: () {
                                controller.onLongPressPurchaseList(
                                    controller.searchedPurchaseList[index]);
                              },
                              child: Container(
                                width: Get.width,
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(5.r),
                                  boxShadow: const [
                                    BoxShadow(
                                        color: AppColors.tileBoxShadow,
                                        spreadRadius: 0,
                                        blurRadius: 0,
                                        offset: Offset(0, 3)),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 16.h,
                                        left: 18.w,
                                        right: 18.w,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              data.supplier?.name ?? '',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyles.semiBold(
                                                18.sp,
                                                fontColor:
                                                    AppColors.blueShade2nd,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              '${appController.currencySymbolOnly}${moneyFormatter(data.total ?? 0)}',
                                              // '${appController.currencySymbolOnly}${data.total?.toStringAsFixed(2) ?? 0}',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.end,
                                              style: TextStyles.semiBold(
                                                20.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Gap(3.h),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 18.w),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              data.purchaseListNumber ?? '',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyles.medium(
                                                16.sp,
                                                fontColor: AppColors.grey929da9,
                                              ),
                                            ),
                                          ),
                                          Gap(3.w),
                                          Text(
                                            'Due Date: ${DateFormat('d MMMM y').format(
                                              data.purchaseOrderDate ??
                                                  DateTime.now(),
                                            )}',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyles.medium(
                                              16.sp,
                                              fontColor: AppColors.grey929da9,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Gap(13.h),
                                    const DottedLine(
                                        dashColor: AppColors.efefef),
                                    Gap(13.h),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        left: 18.w,
                                        right: 18.w,
                                        bottom: 16.h,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              (data.status == 'Close')
                                                  ? greenLabel(label: 'Close')
                                                  : (data.status == 'Open')
                                                      ? yellowLabel(
                                                          label: 'Open')
                                                      : draftLabel(),
                                              Gap(8.w),
                                              Text(
                                                DateFormat('d MMMM y').format(
                                                  data.createdAt ??
                                                      DateTime.now(),
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyles.medium(
                                                  14.sp,
                                                  fontColor: AppColors.c545454,
                                                ),
                                              ),
                                            ],
                                          ),
                                          // Row(
                                          //   children: [
                                          //     InkWell(
                                          //       onTap: () {
                                          //         FileStoreLocalStorageUtils
                                          //             .shareByWhatsapp(
                                          //           context,
                                          //           data.templateUrl ?? '',
                                          //           pl,
                                          //         );
                                          //       },
                                          //       child: Assets.icons.icWhatsappGray
                                          //           .svg(height: 18, width: 18),
                                          //     ),
                                          //     Gap(18.w),
                                          //     InkWell(
                                          //       onTap: () {
                                          //         FileStoreLocalStorageUtils
                                          //             .shareReport(
                                          //                 context,
                                          //                 data.templateUrl ?? '',
                                          //                 pl,
                                          //                 'Share');
                                          //       },
                                          //       child: Assets.icons.icShareGray
                                          //           .svg(height: 18, width: 18),
                                          //     ),
                                          //     Gap(18.w),
                                          //     InkWell(
                                          //       onTap: () {
                                          //         log(data.templateUrl
                                          //             .toString());
                                          //         FileStoreLocalStorageUtils
                                          //             .printPdf(
                                          //           context: context,
                                          //           reportURL:
                                          //               data.templateUrl ?? '',
                                          //           btnType: 'Share',
                                          //           pl: pl,
                                          //         );
                                          //       },
                                          //       child: Assets.icons.icPrinterGray
                                          //           .svg(height: 18, width: 18),
                                          //     ),
                                          //     Gap(18.w),
                                          //     InkWell(
                                          //       onTap: () {},
                                          //       child: Assets.icons.icPreviewGray
                                          //           .svg(height: 18, width: 18),
                                          //     ),
                                          //   ],
                                          // ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );

                            /// == == == ORIGINAL == == ==
                            // return GestureDetector(
                            //   onTap: () {
                            //     Get.toNamed(
                            //       Routes.CREATE_PURCHASE_LIST_PAGE,
                            //       arguments:
                            //           controller.searchedPurchaseList[index],
                            //     );
                            //     // Navigator.push(
                            //     //     context,
                            //     //     MaterialPageRoute(
                            //     //         builder: (context) =>
                            //     //             CommonPreviewUpdateDeleteView(
                            //     //               pageType: 'Purchase List',
                            //     //               issuedate: DateTime.now(),
                            //     //               // purchaseList[index]
                            //     //               //     .issueDate!,
                            //     //               dueDate: DateTime.now()
                            //     //                   .add(const Duration(days: 6)),
                            //     //               // purchaseList[index]
                            //     //               //     .dueDate!,
                            //     //               typeNumber: controller
                            //     //                   .purchaseListData[index]
                            //     //                   .purchaseListNumber!,
                            //     //               status: '',
                            //     //               //  purchaseList[
                            //     //               //         index]
                            //     //               //     .estimateStatus!,
                            //     //               clientName: controller
                            //     //                   .purchaseListData[index]
                            //     //                   .supplier!
                            //     //                   .name!,
                            //     //               totalAmount: controller
                            //     //                   .purchaseListData[index].total
                            //     //                   .toString(),
                            //     //               typesData: controller
                            //     //                   .purchaseListData[index],
                            //     //             )));
                            //   },
                            //   onLongPress: () {
                            //     controller.onLongPressPurchaseList(
                            //         controller.searchedPurchaseList[index]);
                            //   },
                            //   child: Container(
                            //     // height: 120.h,
                            //     width: Get.width,
                            //     margin: EdgeInsets.symmetric(vertical: 5.h),
                            //     decoration: BoxDecoration(
                            //       color: AppColors.white,
                            //       borderRadius: BorderRadius.circular(10),
                            //       boxShadow: const [
                            //         BoxShadow(
                            //             color: AppColors.tileBoxShadow,
                            //             spreadRadius: 0,
                            //             blurRadius: 0,
                            //             offset: Offset(0, 3)),
                            //       ],
                            //     ),
                            //     child: Column(
                            //       crossAxisAlignment: CrossAxisAlignment.start,
                            //       children: [
                            //         Padding(
                            //           padding: EdgeInsets.only(
                            //             top: 16.h,
                            //             left: 18.w,
                            //             right: 18.w,
                            //           ),
                            //           child: Row(
                            //             mainAxisAlignment:
                            //                 MainAxisAlignment.spaceBetween,
                            //             crossAxisAlignment:
                            //                 CrossAxisAlignment.center,
                            //             children: [
                            //               Expanded(
                            //                 child: Text(
                            //                   data.supplier?.name ?? '',
                            //                   maxLines: 2,
                            //                   overflow: TextOverflow.ellipsis,
                            //                   style: TextStyles.semiBold(
                            //                     16.sp,
                            //                     fontColor: AppColors.blueShade2nd,
                            //                   ),
                            //                 ),
                            //               ),
                            //               Expanded(
                            //                 child: Text(
                            //                   '${appController.currencySymbol} : ${data.total ?? 0}',
                            //                   maxLines: 2,
                            //                   overflow: TextOverflow.ellipsis,
                            //                   textAlign: TextAlign.end,
                            //                   style: TextStyles.semiBold(
                            //                     16.sp,
                            //                     fontColor: AppColors().dynamicThemeColor,
                            //                   ),
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //         ),
                            //         Gap(3.h),
                            //         Padding(
                            //           padding:
                            //               EdgeInsets.symmetric(horizontal: 18.w),
                            //           child: Text(
                            //             data.purchaseListNumber ?? '',
                            //             maxLines: 2,
                            //             overflow: TextOverflow.ellipsis,
                            //             style: TextStyles.medium(
                            //               12.sp,
                            //               fontColor: AppColors.grey616161,
                            //             ),
                            //           ),
                            //         ),
                            //         Gap(15.h),
                            //         const DottedLine(dashColor: AppColors.efefef),
                            //         Gap(12.h),
                            //         Padding(
                            //           padding: EdgeInsets.only(
                            //             left: 18.w,
                            //             right: 18.w,
                            //             bottom: 16.h,
                            //           ),
                            //           child: Row(
                            //             mainAxisAlignment:
                            //                 MainAxisAlignment.spaceBetween,
                            //             children: [
                            //               Text(
                            //                 DateFormat('d MMMM y').format(
                            //                   data.createdAt ?? DateTime.now(),
                            //                 ),
                            //                 style: TextStyles.medium(
                            //                   12.sp,
                            //                   fontColor: AppColors.grey616161,
                            //                 ),
                            //               ),
                            //               (data.status == 'Close')
                            //                   ? greenLabel(label: 'Close')
                            //                   : (data.status == 'Open')
                            //                       ? yellowLabel(label: 'Open')
                            //                       : draftLabel(),
                            //             ],
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            // );
                          },
                        ),
                      ),
                Gap(10.h),
              ],
            ),
          ),
        ),
      );
    });
  }
}
