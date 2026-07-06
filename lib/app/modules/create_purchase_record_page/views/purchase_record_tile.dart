part of 'create_purchase_record_page_view.dart';

class PurchaseRecordTileView extends StatelessWidget {
  const PurchaseRecordTileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreatePurchaseRecordPageController>(builder: (ctrl) {
      if (ctrl.purchaseRecord != null) {
        if (ctrl.purchaseRecord?.data?.purchaseData?.isNotEmpty ?? false) {
          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => Gap(10.sp),
            itemCount:
                ((ctrl.purchaseRecord?.data?.purchaseData?.length ?? 0) < 3)
                    ? (ctrl.purchaseRecord?.data?.purchaseData?.length ?? 0)
                    : 3,
            itemBuilder: (context, index) {
              PurchaseData data =
                  ctrl.purchaseRecord?.data?.purchaseData?[index] ??
                      PurchaseData();
              return GestureDetector(
                onLongPress: () {
                  ctrl.onLongPressPurchaseOrder(data);
                },
                onTap: () async {
                  log(jsonEncode(data.productItems));
                  await adService.showInterAds(() async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CommonPreviewUpdateDeleteView(
                          templateUrl: data.templateUrl ?? '',
                          pageType: 'Purchase',
                          issuedate: data.createdAt,
                          dueDate: data.dueDate ?? DateTime.now(),
                          typeNumber: data.purchaseName ?? '',
                          status: data.status ?? 'Not Clear',
                          clientName: data.supplier?.name ?? '',
                          totalAmount: '${data.total ?? '0'}',
                          typesData: data,
                          fromCreate: false,
                          invoiceUrl: data.purchaseOrderUrl ?? '',
                        ),
                      ),
                    );
                  }, AdsLabel.purchaseOrderIntrestitial);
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
                        padding:
                            EdgeInsets.only(top: 16.h, left: 18.w, right: 18.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                data.supplier?.name ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyles.semiBold(
                                  16.sp,
                                  fontColor: AppColors.blueShade2nd,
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
                                  16.sp,
                                  fontColor: AppColors().dynamicThemeColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Gap(3.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 18.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  (data.status == 'Clear')
                                      ? greenLabel(label: 'Clear')
                                      : (data.status == 'Not Clear')
                                          ? yellowLabel(label: 'Unclear')
                                          : draftLabel(),
                                  Gap(8.w),
                                  Expanded(
                                    child: Text(
                                      DateFormat('d MMM y').format(
                                          data.purchaseDate ?? DateTime.now()),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyles.medium(
                                        14.sp,
                                        fontColor: AppColors.blueShade2nd,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            (data.status != null &&
                                    data.status?.toLowerCase() != 'draft' &&
                                    data.status?.toLowerCase() != 'clear')
                                ? GestureDetector(
                                    onTap: () {
                                      Get.toNamed(Routes.PAYMENT_OUT,
                                          arguments: data.id);
                                      Future.delayed(
                                        const Duration(seconds: 1),
                                        () {
                                          Get.to(
                                            () => CreatePaymentOutView(
                                              purchaseName:
                                                  data.purchaseName ?? '',
                                              paymentOutData: PaymentOutData(
                                                paymentOutNumber: data
                                                    .purchaseName
                                                    .toString(),
                                                supplier: data.supplier,
                                                amount: data.total.toString(),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: 30.h,
                                      decoration: BoxDecoration(
                                        color: AppColors.grey929da9,
                                        borderRadius:
                                            BorderRadius.circular(5.r),
                                      ),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 5.w),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Assets.icons.emptyWalletTime
                                              .svg(height: 18.h, width: 18.w),
                                          Gap(3.w),
                                          Text(
                                            'Payment Out',
                                            style: TextStyles.semiBold(12.sp,
                                                fontColor: AppColors.white),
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
                //           padding: const EdgeInsets.symmetric(horizontal: 18) +
                //               const EdgeInsets.only(top: 8),
                //           child: Row(
                //             children: [
                //               Expanded(
                //                 flex: 5,
                //                 child: Column(
                //                   crossAxisAlignment: CrossAxisAlignment.start,
                //                   children: [
                //                     Text(
                //                       data.supplier?.name ?? '',
                //                       style: TextStyles.semiBold(16.sp),
                //                     ),
                //                     Text(
                //                       data.purchaseName ?? '',
                //                       style: TextStyles.medium(
                //                         12.sp,
                //                         fontColor: AppColors.t616161,
                //                       ),
                //                       maxLines: 2,
                //                       overflow: TextOverflow.ellipsis,
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //               Expanded(
                //                 flex: 7,
                //                 child: Align(
                //                   alignment: Alignment.centerRight,
                //                   child: Column(
                //                     crossAxisAlignment: CrossAxisAlignment.end,
                //                     children: [
                //                       Text(
                //                         '$ : ${data.total?.toStringAsFixed(2) ?? 0}',
                //                         style: TextStyles.semiBold(16.sp,
                //                             fontColor: AppColors().dynamicThemeColor),
                //                       ),
                //                       Text(
                //                         data.dueDate != null
                //                             ? '${DateFormat('d MMMM y').format(data.purchaseDate!)} · Due Date: ${DateFormat('d MMMM y').format(data.dueDate!)}'
                //                             : DateFormat('d MMMM y').format(
                //                                 data.purchaseDate ??
                //                                     DateTime.now()),
                //                         style: TextStyles.medium(12.sp,
                //                             fontColor: AppColors.t616161),
                //                         textAlign: TextAlign.end,
                //                         maxLines: 2,
                //                         overflow: TextOverflow.ellipsis,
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
                //           padding: const EdgeInsets.symmetric(horizontal: 18) +
                //               const EdgeInsets.only(bottom: 5, top: 5),
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             children: [
                //               (data.status != 'draft' && data.status != 'Clear')
                //                   ? GestureDetector(
                //                       onTap: () async {
                //                         Get.toNamed(
                //                           Routes.PAYMENT_OUT,
                //                           arguments: data.id,
                //                         );
                //                         Future.delayed(
                //                             const Duration(seconds: 1), () {
                //                           Get.to(
                //                             () => CreatePaymentOutView(
                //                               paymentOutData: PaymentOutData(
                //                                 paymentOutNumber: data
                //                                     .purchaseName
                //                                     .toString(),
                //                                 // business:
                //                                 //     data.business.toString(),
                //                                 supplier: data.supplier,
                //                                 amount: data.total.toString(),
                //                               ),
                //                             ),
                //                           );
                //                         });
                //                       },
                //                       child: Container(
                //                         height: 30.h,
                //                         decoration: BoxDecoration(
                //                             color: AppColors.grey929da9,
                //                             borderRadius:
                //                                 BorderRadius.circular(5.r)),
                //                         child: Row(
                //                           children: [
                //                             Gap(5.w),
                //                             Assets.icons.emptyWalletTime
                //                                 .svg(height: 20.h, width: 20.w),
                //                             Gap(5.w),
                //                             Text(
                //                               'Payment Out',
                //                               style: TextStyles.semiBold(14.sp,
                //                                   fontColor: AppColors.white),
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
          );
        } else {
          return Center(
            heightFactor: 2.5.sp,
            child: Padding(
              padding: EdgeInsets.only(right: 5.w),
              child: SizedBox(
                height: 200.h,
                child: Lottie.asset('assets/animation/No_Data_Found.zip',
                    fit: BoxFit.cover),
              ),
            ),
          );
        }
      } else {
        return const Center(
            child: SizedBox(
                height: 40, width: 40, child: CircularProgressIndicator()));
      }
    });
  }
}
