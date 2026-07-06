import 'package:dotted_line/dotted_line.dart';

import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/purchase_list_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/status_label.dart';
import '../controllers/purchase_list_page_controller.dart';
import 'view_all_purchase_list.dart';

part 'purchase_list_action_sheet.dart';

class PurchaseListPageView extends GetView<PurchaseListPageController> {
  const PurchaseListPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PurchaseListPageController>(builder: (ctrl) {
      return Scaffold(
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
              'Purchase List',
              style: TextStyles.semiBold(
                20.sp,
                fontColor: AppColors.blueShade2nd,
              ),
            ),
          ),
          floatingActionButton: InkWell(
            borderRadius: BorderRadius.circular(35.r),
            onTap: () {
              HapticFeedback.selectionClick();
              Get.toNamed(Routes.CREATE_PURCHASE_LIST_PAGE);
            },
            child: Assets.images.createNewDarkBtn.svg(),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          body: StreamBuilder<PurchaseListModel>(
              stream: ctrl.purchaseListDataStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text(snapshot.error.toString()),
                  );
                } else if (snapshot.hasData) {
                  List<PurchaseListData> purchaseList =
                      snapshot.data?.data?.purchaseData ?? [];
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 135.h,
                          color: AppColors.blueShade2nd,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ListTile(
                                leading: Container(
                                  height: 50.sp,
                                  width: 50.sp,
                                  decoration: BoxDecoration(
                                    color: AppColors().dynamicThemeColor,
                                    shape: BoxShape.circle,
                                  ),
                                  padding: EdgeInsets.all(13.sp),
                                  child: Assets.icons.purchaseList
                                      .svg(color: AppColors.white),
                                ),
                                title: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Total Purchase List',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      // moneyFormatter(
                                      //     snapshot.data?.data?.totalamount ??
                                      //         0),
                                      '${appController.currencySymbol} ${moneyFormatter(snapshot.data?.data?.totalamount ?? 0)}',
                                      // '${appController.currencySymbol} ${double.parse('${snapshot.data?.data?.totalamount ?? 0.0}').toStringAsFixed(2)}',
                                      style: TextStyles.semiBold(
                                        18.sp,
                                        fontColor:
                                            AppColors().dynamicThemeColor,
                                      ),
                                    ),
                                  ],
                                ),
                                titleTextStyle: TextStyles.semiBold(
                                  18.sp,
                                  fontColor: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Gap(15.h),
                        Text(
                          'Overview',
                          style: TextStyles.semiBold(16.sp),
                        ).paddingSymmetric(horizontal: 20.w),
                        Gap(15.h),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                // height: 72.h,
                                decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                    boxShadow: const [
                                      BoxShadow(
                                          color: AppColors.tileBoxShadow,
                                          spreadRadius: 0,
                                          blurRadius: 0,
                                          offset: Offset(0, 3)),
                                    ]),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 20.r,
                                      backgroundColor:
                                          AppColors().dynamicThemeColor,
                                      child:
                                          Assets.icons.purchaseOrderOpen.svg(),
                                    ),
                                    Gap(10.w),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${appController.currencySymbolOnly} ${moneyFormatter(snapshot.data?.data?.unClearAmount?.toDouble() ?? 0.0)}',
                                            // '${appController.currencySymbolOnly} ${snapshot.data!.data!.unClearAmount?.toDouble() ?? 0.0}',
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyles.semiBold(17.sp),
                                          ),
                                          Text(
                                            'Open',
                                            style: TextStyles.medium(15.sp,
                                                fontColor:
                                                    AppColors.grey929da9),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ).paddingSymmetric(
                                    horizontal: 15.w, vertical: 10.h),
                              ),
                            ),
                            Gap(20.w),
                            Expanded(
                              child: Container(
                                // height: 72.h,
                                decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                    boxShadow: const [
                                      BoxShadow(
                                          color: AppColors.tileBoxShadow,
                                          spreadRadius: 0,
                                          blurRadius: 0,
                                          offset: Offset(0, 3)),
                                    ]),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 20.r,
                                      backgroundColor:
                                          AppColors().dynamicThemeColor,
                                      child:
                                          Assets.icons.purchaseOrderClose.svg(),
                                    ),
                                    Gap(10.w),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${appController.currencySymbolOnly} ${moneyFormatter(snapshot.data?.data?.clearAmount?.toDouble() ?? 0.0)}',
                                            // '${appController.currencySymbolOnly} ${snapshot.data?.data?.clearAmount?.toDouble().toStringAsFixed(2) ?? 0.0}',
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyles.semiBold(17.sp),
                                          ),
                                          Text(
                                            'Close',
                                            style: TextStyles.medium(15.sp,
                                                fontColor:
                                                    AppColors.grey929da9),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ).paddingSymmetric(
                                    horizontal: 15.w, vertical: 10.h),
                              ),
                            ),
                          ],
                        ).paddingSymmetric(horizontal: 20.w),
                        Gap(25.h),
                        (purchaseList.isNotEmpty)
                            ? Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 20.sp),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        text: 'RECENT',
                                        children: [
                                          TextSpan(
                                            text: ' & CREATE',
                                            style: TextStyles.semiBold(16.sp),
                                          ),
                                        ],
                                        style: TextStyles.semiBold(16.sp,
                                            fontColor:
                                                AppColors().dynamicThemeColor),
                                      ),
                                    ),
                                    if (purchaseList.length >= 3)
                                      InkWell(
                                        onTap: () {
                                          Get.to(
                                              () => const ViewAllPurchaseList(
                                                  // purchaseList: purchaseList,
                                                  ));
                                        },
                                        child: Text(
                                          'View All',
                                          style: TextStyles.semiBold(18.sp,
                                              fontColor: AppColors()
                                                  .dynamicThemeColor),
                                        ),
                                      )
                                  ],
                                ),
                              )
                            : const SizedBox.shrink(),
                        Gap(10.h),
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            child: (purchaseList.isEmpty)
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
                                : ListView.separated(
                                    shrinkWrap: true,
                                    itemCount: purchaseList.length > 3
                                        ? 3
                                        : purchaseList.length,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    separatorBuilder: (context, index) =>
                                        Gap(10.h),
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      PurchaseListData data =
                                          purchaseList[index];

                                      return GestureDetector(
                                        onTap: () async {
                                          await adService.showInterAds(
                                              () async {
                                            await Get.toNamed(
                                              Routes.CREATE_PURCHASE_LIST_PAGE,
                                              arguments: data,
                                            );
                                          }, AdsLabel.purchaseListIntrestitial);
                                        },
                                        onLongPress: () {
                                          controller
                                              .onLongPressPurchaseList(data);
                                        },
                                        child: Container(
                                          width: Get.width,
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                            borderRadius:
                                                BorderRadius.circular(5.r),
                                            boxShadow: const [
                                              BoxShadow(
                                                  color:
                                                      AppColors.tileBoxShadow,
                                                  spreadRadius: 0,
                                                  blurRadius: 0,
                                                  offset: Offset(0, 3)),
                                            ],
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                  top: 16.h,
                                                  left: 18.w,
                                                  right: 18.w,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        data.supplier?.name ??
                                                            '',
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .blueShade2nd,
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Align(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        child: Text(
                                                          '${appController.currencySymbol} ${moneyFormatter(data.total ?? 0)}',
                                                          // '${appController.currencySymbol} : ${data.total?.toStringAsFixed(2) ?? 0}',
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          textAlign:
                                                              TextAlign.end,
                                                          style: TextStyles
                                                              .semiBold(
                                                            16.sp,
                                                            fontColor: AppColors()
                                                                .dynamicThemeColor,
                                                          ),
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
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        data.purchaseListNumber ??
                                                            '',
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            TextStyles.medium(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9,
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
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyles.medium(
                                                        16.sp,
                                                        fontColor: AppColors
                                                            .grey929da9,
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
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        (data.status == 'Close')
                                                            ? greenLabel(
                                                                label: 'Close')
                                                            : (data.status ==
                                                                    'Open')
                                                                ? yellowLabel(
                                                                    label:
                                                                        'Open')
                                                                : draftLabel(),
                                                        Gap(8.w),
                                                        Text(
                                                          DateFormat('d MMMM y')
                                                              .format(
                                                            data.createdAt ??
                                                                DateTime.now(),
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style:
                                                              TextStyles.medium(
                                                            14.sp,
                                                            fontColor: AppColors
                                                                .c545454,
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

                                      /// ORIGINAL
                                      // return GestureDetector(
                                      //   onTap: () {
                                      //     Get.toNamed(
                                      //       Routes.CREATE_PURCHASE_LIST_PAGE,
                                      //       arguments: purchaseList[index],
                                      //     );
                                      //   },
                                      //   onLongPress: () {
                                      //     ctrl.onLongPressPurchaseList(data);
                                      //   },
                                      //   child: Container(
                                      //     // height: 120.h,
                                      //     width: Get.width,
                                      //     margin: EdgeInsets.symmetric(
                                      //         vertical: 5.h),
                                      //     decoration: BoxDecoration(
                                      //       color: AppColors.white,
                                      //       borderRadius:
                                      //           BorderRadius.circular(10),
                                      //       boxShadow: const [
                                      //         BoxShadow(
                                      //             color:
                                      //                 AppColors.tileBoxShadow,
                                      //             spreadRadius: 0,
                                      //             blurRadius: 0,
                                      //             offset: Offset(0, 3)),
                                      //       ],
                                      //     ),
                                      //     child: Column(
                                      //       crossAxisAlignment:
                                      //           CrossAxisAlignment.start,
                                      //       children: [
                                      //         Padding(
                                      //           padding: EdgeInsets.only(
                                      //             top: 16.h,
                                      //             left: 18.w,
                                      //             right: 18.w,
                                      //           ),
                                      //           child: Row(
                                      //             mainAxisAlignment:
                                      //                 MainAxisAlignment
                                      //                     .spaceBetween,
                                      //             crossAxisAlignment:
                                      //                 CrossAxisAlignment.center,
                                      //             children: [
                                      //               Expanded(
                                      //                 child: Text(
                                      //                   data.supplier?.name ??
                                      //                       '',
                                      //                   maxLines: 2,
                                      //                   overflow: TextOverflow
                                      //                       .ellipsis,
                                      //                   style:
                                      //                       TextStyles.semiBold(
                                      //                     16.sp,
                                      //                     fontColor: AppColors
                                      //                         .blueShade2nd,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               Expanded(
                                      //                 child: Text(
                                      //                   '${appController.currencySymbol} : ${data.total ?? 0}',
                                      //                   maxLines: 2,
                                      //                   overflow: TextOverflow
                                      //                       .ellipsis,
                                      //                   textAlign:
                                      //                       TextAlign.end,
                                      //                   style:
                                      //                       TextStyles.semiBold(
                                      //                     16.sp,
                                      //                     fontColor:
                                      //                         AppColors().dynamicThemeColor,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //             ],
                                      //           ),
                                      //         ),
                                      //         Gap(3.h),
                                      //         Padding(
                                      //           padding: EdgeInsets.symmetric(
                                      //               horizontal: 18.w),
                                      //           child: Text(
                                      //             data.purchaseListNumber ?? '',
                                      //             maxLines: 2,
                                      //             overflow:
                                      //                 TextOverflow.ellipsis,
                                      //             style: TextStyles.medium(
                                      //               12.sp,
                                      //               fontColor:
                                      //                   AppColors.grey616161,
                                      //             ),
                                      //           ),
                                      //         ),
                                      //         Gap(15.h),
                                      //         const DottedLine(
                                      //             dashColor: AppColors.efefef),
                                      //         Gap(12.h),
                                      //         Padding(
                                      //           padding: EdgeInsets.only(
                                      //             left: 18.w,
                                      //             right: 18.w,
                                      //             bottom: 16.h,
                                      //           ),
                                      //           child: Row(
                                      //             mainAxisAlignment:
                                      //                 MainAxisAlignment
                                      //                     .spaceBetween,
                                      //             children: [
                                      //               Text(
                                      //                 DateFormat('d MMMM y')
                                      //                     .format(
                                      //                   data.createdAt ??
                                      //                       DateTime.now(),
                                      //                 ),
                                      //                 style: TextStyles.medium(
                                      //                   12.sp,
                                      //                   fontColor: AppColors
                                      //                       .grey616161,
                                      //                 ),
                                      //               ),
                                      //               (data.status == 'Close')
                                      //                   ? greenLabel(
                                      //                       label: 'Close')
                                      //                   : (data.status ==
                                      //                           'Open')
                                      //                       ? yellowLabel(
                                      //                           label: 'Open')
                                      //                       : draftLabel(),
                                      //             ],
                                      //           ),
                                      //         ),
                                      //       ],
                                      //     ),
                                      //   ),
                                      // );
                                    },
                                  )),
                      ],
                    ),
                  );
                } else {
                  ctrl.getAllPurchaseList();
                  return const Center(
                      child: SizedBox(
                          height: 50,
                          width: 50,
                          child: CircularProgressIndicator()));
                }
              }));
    });
  }
}
