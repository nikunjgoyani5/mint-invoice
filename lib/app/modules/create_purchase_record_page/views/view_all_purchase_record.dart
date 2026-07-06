import 'package:dotted_line/dotted_line.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/payment_out_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/status_label.dart';
import '../../payment_out/views/create_payment_out/create_payment_out.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../../data/models/all_purchase_record_model.dart';
import '../../../../exports.dart';
import '../controllers/create_purchase_record_page_controller.dart';

class ViewAllPurchaseRecord extends StatefulWidget {
  const ViewAllPurchaseRecord({super.key});

  @override
  State<ViewAllPurchaseRecord> createState() => _ViewAllPurchaseRecordState();
}

class _ViewAllPurchaseRecordState extends State<ViewAllPurchaseRecord> {
  FocusNode purchaseOrderSearchNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreatePurchaseRecordPageController>(
        builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              controller.isSearchEnable = false;
              controller.searchController.clear();
              controller.purchaseData =
                  controller.purchaseRecord?.data?.purchaseData ?? [];
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Purchase Order',
            style: TextStyles.semiBold(
              20.sp,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
          actions: [
            if (!controller.isSearchEnable)
              IconButton(
                onPressed: () {
                  purchaseOrderSearchNode.requestFocus();
                  controller.isSearchEnable = !controller.isSearchEnable;
                  if (controller.isSearchEnable == false) {
                    controller.purchaseData =
                        controller.purchaseRecord?.data?.purchaseData ?? [];
                    controller.searchController.clear();
                  }
                  controller.update();
                },
                icon: Assets.icons.search.svg(),
              ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              children: [
                Visibility(
                  visible: controller.isSearchEnable,
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: CommonTextField(
                      hintText: 'Search...',
                      fillColor: AppColors.white,
                      focusNode: purchaseOrderSearchNode,
                      controller: controller.searchController,
                      prefixIcon: SizedBox(
                        height: 18.sp,
                        width: 18.sp,
                        child: Center(child: Assets.icons.search.svg()),
                      ),
                      onChanged: (newVal) async {
                        await controller.searchPurcaseRecordList(
                          newVal,
                          controller.purchaseRecord?.data?.purchaseData ?? [],
                        );
                        if (newVal.isEmpty) {
                          controller.isSearchEnable = false;
                          controller.update();
                        }
                      },
                    ),
                  ),
                ),
                Gap(10.h),
                (controller.purchaseData.isEmpty)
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
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.purchaseData.length,
                        separatorBuilder: (context, index) => Gap(10.h),
                        itemBuilder: (context, index) {
                          PurchaseData data = controller.purchaseData[index];
                          return GestureDetector(
                            onTap: () async {
                              await adService.showInterAds(() async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CommonPreviewUpdateDeleteView(
                                      invoiceUrl: data.purchaseOrderUrl ?? '',
                                      templateUrl: data.templateUrl ?? '',
                                      pageType: 'Purchase',
                                      issuedate: data.createdAt,
                                      dueDate: data.dueDate ?? DateTime.now(),
                                      typeNumber: data.purchaseName ?? '',
                                      status: data.status ?? '',
                                      clientName: data.supplier?.name ?? '',
                                      totalAmount: '${data.total ?? 0}',
                                      typesData: data,
                                      fromCreate: false,
                                    ),
                                  ),
                                );
                              }, AdsLabel.purchaseOrderIntrestitial);
                            },
                            onLongPress: () {
                              controller.onLongPressPurchaseOrder(data);
                            },

                            /// == == == NEEL * NEW DESIGN AS FIGMA == == ==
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
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                        top: 16.h, left: 18.w, right: 18.w),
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
                                              fontColor: AppColors.blueShade2nd,
                                            ),
                                          ),
                                        ),
                                        Gap(10.w),
                                        Expanded(
                                          child: Text(
                                            '${appController.currencySymbolOnly}${moneyFormatter(data.total ?? 0)}',
                                            // '${appController.currencySymbolOnly}${data.total ?? 0}',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.end,
                                            style: TextStyles.semiBold(
                                              18.sp,
                                              fontColor:
                                                  AppColors().dynamicThemeColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Gap(3.h),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 18.w),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            data.purchaseName ?? '',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyles.medium(
                                              16.sp,
                                              fontColor: AppColors.grey929da9,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Due Date: ${DateFormat('d MMM y').format(data.dueDate ?? DateTime.now())}',
                                          maxLines: 1,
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
                                  const DottedLine(dashColor: AppColors.efefef),
                                  Gap(13.h),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: 18.w, right: 18.w, bottom: 16.h),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            (data.status == 'Clear')
                                                ? greenLabel(label: 'Clear')
                                                : (data.status == 'Not Clear')
                                                    ? yellowLabel(
                                                        label: 'Unclear')
                                                    : draftLabel(),
                                            Gap(8.w),
                                            Text(
                                              DateFormat('d MMM y').format(
                                                  data.purchaseDate ??
                                                      DateTime.now()),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyles.medium(
                                                14.sp,
                                                fontColor:
                                                    AppColors.blueShade2nd,
                                              ),
                                            ),
                                          ],
                                        ),
                                        (data.status?.toLowerCase() !=
                                                    'draft' &&
                                                data.status?.toLowerCase() !=
                                                    'clear')
                                            ? GestureDetector(
                                                onTap: () {
                                                  Get.toNamed(
                                                      Routes.PAYMENT_OUT,
                                                      arguments: data.id);
                                                  Future.delayed(
                                                    const Duration(seconds: 1),
                                                    () {
                                                      Get.to(
                                                        () =>
                                                            CreatePaymentOutView(
                                                          purchaseName:
                                                              data.purchaseName ??
                                                                  '',
                                                          paymentOutData:
                                                              PaymentOutData(
                                                            paymentOutNumber:
                                                                data.purchaseName
                                                                    .toString(),
                                                            supplier:
                                                                data.supplier,
                                                            amount: data.total
                                                                .toString(),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  height: 30.h,
                                                  decoration: BoxDecoration(
                                                      color:
                                                          AppColors.grey929da9,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5.r)),
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 5.w),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Assets
                                                          .icons.emptyWalletTime
                                                          .svg(
                                                              height: 18.h,
                                                              width: 18.w),
                                                      Gap(3.w),
                                                      Text(
                                                        'Payment Out',
                                                        style:
                                                            TextStyles.semiBold(
                                                                12.sp,
                                                                fontColor:
                                                                    AppColors
                                                                        .white),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )
                                            : const SizedBox.shrink(),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            /// == == == ORIGINAL == == ==
                            // child: Container(
                            //   height: 110,
                            //   width: Get.width,
                            //   decoration: BoxDecoration(
                            //     color: AppColors.white,
                            //     borderRadius: BorderRadius.circular(5.r),
                            //     boxShadow: const [
                            //       BoxShadow(
                            //           color: AppColors.tileBoxShadow,
                            //           spreadRadius: 0,
                            //           blurRadius: 0,
                            //           offset: Offset(0, 3)),
                            //     ],
                            //   ),
                            //   child: Column(
                            //     children: [
                            //       Expanded(
                            //         flex: 3,
                            //         child: Container(
                            //           padding: const EdgeInsets.symmetric(
                            //                   horizontal: 18) +
                            //               const EdgeInsets.only(top: 8),
                            //           child: Row(
                            //             children: [
                            //               Expanded(
                            //                 flex: 5,
                            //                 child: Column(
                            //                   crossAxisAlignment:
                            //                       CrossAxisAlignment.start,
                            //                   children: [
                            //                     Text(
                            //                       data.supplier?.name ?? '',
                            //                       style: TextStyles.semiBold(
                            //                           16.sp),
                            //                     ),
                            //                     Text(
                            //                       data.purchaseName ?? '',
                            //                       style: TextStyles.medium(
                            //                         12.sp,
                            //                         fontColor:
                            //                             AppColors.t616161,
                            //                       ),
                            //                       maxLines: 2,
                            //                       overflow:
                            //                           TextOverflow.ellipsis,
                            //                     ),
                            //                   ],
                            //                 ),
                            //               ),
                            //               Expanded(
                            //                 flex: 7,
                            //                 child: Align(
                            //                   alignment: Alignment.centerRight,
                            //                   child: Column(
                            //                     crossAxisAlignment:
                            //                         CrossAxisAlignment.end,
                            //                     children: [
                            //                       Text(
                            //                         '$ : ${data.total?.toStringAsFixed(2) ?? 0}',
                            //                         style: TextStyles.semiBold(
                            //                             16.sp,
                            //                             fontColor:
                            //                                 AppColors().dynamicThemeColor),
                            //                       ),
                            //                       Text(
                            //                         '${DateFormat('d MMMM y').format(data.purchaseDate ?? DateTime.now())} · Due Date: ${DateFormat('d MMMM y').format(data.dueDate ?? DateTime.now())}',
                            //                         style: TextStyles.medium(
                            //                             12.sp,
                            //                             fontColor:
                            //                                 AppColors.t616161),
                            //                         textAlign: TextAlign.end,
                            //                         maxLines: 2,
                            //                         overflow:
                            //                             TextOverflow.ellipsis,
                            //                       ),
                            //                     ],
                            //                   ),
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //         ),
                            //       ),
                            //       const Separator(
                            //         color: AppColors.d9d9d9,
                            //       ),
                            //       Expanded(
                            //         flex: 2,
                            //         child: Padding(
                            //           padding: const EdgeInsets.symmetric(
                            //                   horizontal: 18) +
                            //               const EdgeInsets.only(
                            //                   bottom: 5, top: 5),
                            //           child: Row(
                            //             mainAxisAlignment:
                            //                 MainAxisAlignment.spaceBetween,
                            //             children: [
                            //               (data.status != 'draft')
                            //                   ? GestureDetector(
                            //                       onTap: () {
                            //                         Get.toNamed(
                            //                             Routes.PAYMENT_OUT,
                            //                             arguments: data.id);
                            //                         Future.delayed(
                            //                           const Duration(
                            //                               seconds: 1),
                            //                           () {
                            //                             Get.to(
                            //                               () =>
                            //                                   CreatePaymentOutView(
                            //                                 paymentOutData:
                            //                                     PaymentOutData(
                            //                                   paymentOutNumber: data
                            //                                       .purchaseName
                            //                                       .toString(),
                            //                                   // business: data.business
                            //                                   //     .toString(),
                            //                                   supplier:
                            //                                       data.supplier,
                            //                                   amount: data.total
                            //                                       .toString(),
                            //                                 ),
                            //                               ),
                            //                             );
                            //                           },
                            //                         );
                            //                       },
                            //                       child: Container(
                            //                         height: 30.h,
                            //                         decoration: BoxDecoration(
                            //                             color: AppColors
                            //                                 .grey929da9,
                            //                             borderRadius:
                            //                                 BorderRadius
                            //                                     .circular(5.r)),
                            //                         child: Row(
                            //                           children: [
                            //                             Gap(5.w),
                            //                             Assets.icons
                            //                                 .emptyWalletTime
                            //                                 .svg(
                            //                                     height: 20.h,
                            //                                     width: 20.w),
                            //                             Gap(5.w),
                            //                             Text(
                            //                               'Payment Out',
                            //                               style: TextStyles
                            //                                   .semiBold(14.sp,
                            //                                       fontColor:
                            //                                           AppColors
                            //                                               .white),
                            //                             ),
                            //                             Gap(5.w),
                            //                           ],
                            //                         ),
                            //                       ),
                            //                     )
                            //                   : const SizedBox.shrink(),
                            //               (data.status == 'Clear')
                            //                   ? greenLabel(label: 'Clear')
                            //                   : (data.status == 'Not Clear')
                            //                       ? yellowLabel(
                            //                           label:
                            //                               'Unclear $${data.total?.toStringAsFixed(2) ?? 0}')
                            //                       : draftLabel(),
                            //             ],
                            //           ),
                            //         ),
                            //       ),
                            //     ],
                            //   ),
                            // ),
                          );
                        },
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
