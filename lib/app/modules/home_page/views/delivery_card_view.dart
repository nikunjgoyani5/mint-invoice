import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/status_label.dart';
import 'home_loading_widget.dart';

import '../../../../exports.dart';
import '../../../data/models/delivery_note_model.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../controllers/home_page_controller.dart';
import 'action_sheet.dart';

class DeliveryCardView extends GetView<HomePageController> {
  final Types type;
  final List<DeliveryNoteData> deliveryNoteData;

  const DeliveryCardView({
    super.key,
    required this.type,
    required this.deliveryNoteData,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageController>(builder: (controller) {
      return (controller.isDeliveryListLoading)
          ? const HomeLoadingWidget()
          : (deliveryNoteData.isEmpty)
              ? SizedBox(
                  height: MediaQuery.of(context).size.height * 0.45,
                  child: Center(
                    child: Text(
                      'No Data Found',
                      style: TextStyles.semiBold(16.sp),
                    ),
                  ),
                )
              : SizedBox(
                  height: 260.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    separatorBuilder: (context, index) => Gap(16.sp),
                    itemCount: deliveryNoteData.length < 8
                        ? deliveryNoteData.length + 1
                        : 9,
                    itemBuilder: (context, index) {
                      if (index == 8 &&
                          deliveryNoteData.length > 8 &&
                          type == Types.deliveryNote) {
                        return Container(
                            height: 245.h,
                            width: 150.w,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              // color: AppColors.white,
                              borderRadius: BorderRadius.circular(5.r),
                            ),
                            child: GestureDetector(
                                onTap: () {
                                  controller.clickViewAllBtn('Delivery Note');
                                },
                                child: Lottie.asset(
                                    'assets/animation/view_all.zip')));
                      }

                      if (index == deliveryNoteData.length &&
                          deliveryNoteData.length <= 8 &&
                          type == Types.deliveryNote) {
                        return const SizedBox.shrink();
                      }
                      // if (index == 0) {
                      //   // return InkWell(
                      //   //   onTap: controller.onCreateInvoicePressed,
                      //   //   child: SizedBox(
                      //   //     height: 192,
                      //   //     width: 146,
                      //   //     child: Align(
                      //   //       alignment: Alignment.bottomCenter,
                      //   //       child: Assets.images.createNewCard
                      //   //           .svg(height: 192, width: 146, fit: BoxFit.fill),
                      //   //     ),
                      //   //   ),
                      //   // );
                      //   return const SizedBox.shrink();
                      // }
                      int dataIndex = index;
                      return Obx(() {
                        var deliveryData = deliveryNoteData[dataIndex];
                        // var deliveryData = appController.businessDeliveryList[dataIndex];
                        // log('Invoice Data === ${invoice.allReceivedPaymentList}');
                        return GestureDetector(
                          onTap: () async {
                            await adService.showInterAds(() async {
                              await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          CommonPreviewUpdateDeleteView(
                                            invoiceUrl: appController
                                                .businessDeliveryList[index]
                                                .deliveryNoteUrl,
                                            templateUrl: appController
                                                .businessDeliveryList[index]
                                                .templateUrl,
                                            pageType: 'Delivery',
                                            issuedate: appController
                                                    .businessDeliveryList[
                                                        dataIndex]
                                                    .issueDate ??
                                                DateTime.now(),
                                            dueDate: appController
                                                    .businessDeliveryList[
                                                        dataIndex]
                                                    .deliveryDate ??
                                                DateTime.now(),
                                            typeNumber: appController
                                                    .businessDeliveryList[
                                                        dataIndex]
                                                    .deliveryNumber ??
                                                '',
                                            status: appController
                                                    .businessDeliveryList[
                                                        dataIndex]
                                                    .deliveryStatus ??
                                                '',
                                            clientName: appController
                                                        .businessDeliveryList[
                                                            dataIndex]
                                                        .client ==
                                                    null
                                                ? ''
                                                : appController
                                                        .businessDeliveryList[
                                                            dataIndex]
                                                        .client
                                                        ?.name ??
                                                    '',
                                            totalAmount: appController
                                                    .businessDeliveryList[
                                                        dataIndex]
                                                    .total
                                                    ?.toString() ??
                                                '',
                                            typesData: appController
                                                    .businessDeliveryList[
                                                dataIndex],
                                            fromCreate: false,
                                          )));
                            }, AdsLabel.homeIntrestitial);
                          },
                          onLongPress: () {
                            Get.bottomSheet(
                              ActionSheet(
                                type: Types.deliveryNote,
                                id: deliveryData.id ?? '',
                                status: deliveryData.deliveryStatus ??
                                    'Undelivered',
                                data: deliveryData,
                                deliveryNoteData: deliveryData,
                              ),
                              isScrollControlled: true,
                            );
                          },
                          child: SizedBox(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Assets.images.invoiceCardTop.svg(),
                                Container(
                                  width: 150.w,
                                  padding: EdgeInsets.symmetric(vertical: 10.h),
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
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          (deliveryData.deliveryStatus ==
                                                  'Delivered')
                                              ? greenLabel(label: 'Delivered')
                                              : (deliveryData.deliveryStatus ==
                                                          'Not Delivered' ||
                                                      deliveryData
                                                              .deliveryStatus ==
                                                          null)
                                                  ? yellowLabel(
                                                      label: 'Undelivered')
                                                  : draftLabel(),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.w),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                                deliveryData.client?.name ?? '',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.black)),
                                            Gap(5.h),
                                            Text(
                                              deliveryData.deliveryNumber ?? '',
                                              style: TextStyles.medium(14.sp,
                                                  fontColor:
                                                      AppColors.grey929da9),
                                              maxLines: 2,
                                            ),
                                            // Gap(10.77.h),
                                            Gap(3.h),
                                            Text(
                                              deliveryData.note ?? '',
                                              style: TextStyles.medium(14.sp),
                                              maxLines: 3,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Gap(10.h),
                                      const Separator(color: AppColors.d9d9d9),
                                      Gap(10.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.w),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${appController.currencySymbolOnly}${moneyFormatter(double.parse((deliveryData.total != null && deliveryData.total!.isNotEmpty ? '${deliveryData.total}' : '0')))}',
                                              // '${appController.currencySymbolOnly}${deliveryData.total ?? ''}',
                                              style: TextStyles.semiBold(16.sp,
                                                  fontColor: AppColors
                                                      .invoiceThemeGreen),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Gap(5.h),
                                            Text(
                                              DateFormat('MMM dd, yyyy').format(
                                                  deliveryData.deliveryDate ??
                                                      DateTime.now()),
                                              style: TextStyles.medium(
                                                14.sp,
                                                fontColor: AppColors.c545454,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                        // return Column(
                        //   mainAxisAlignment: MainAxisAlignment.end,
                        //   mainAxisSize: MainAxisSize.min,
                        //   children: [
                        //     Assets.images.invoiceCardTop.svg(),
                        //     GestureDetector(
                        //       onTap: () {
                        //         Get.toNamed(Routes.CREATE_DELIVERY_NOTE_PAGE,
                        //             arguments: invoice);
                        //       },
                        //       child: Container(
                        //         height: 192,
                        //         width: 146,
                        //         padding: const EdgeInsets.symmetric(vertical: 8),
                        //         decoration: BoxDecoration(
                        //           color: AppColors.white,
                        //           borderRadius: BorderRadius.circular(10.r),
                        //           boxShadow: [
                        //            BoxShadow(
                        // color: AppColors.tileBoxShadow,
                        // spreadRadius: 0,
                        // blurRadius: 0,
                        // offset: Offset(0, 3)),
                        //           ],
                        //         ),
                        //         child: Column(
                        //           children: [
                        //             Padding(
                        //               padding: const EdgeInsets.symmetric(horizontal: 8),
                        //               child: Column(
                        //                 crossAxisAlignment: CrossAxisAlignment.start,
                        //                 children: [
                        //                   invoice.isPaid == null
                        //                       ? SizedBox(height: 15.h, width: 35.w)
                        //                       : Row(
                        //                           mainAxisAlignment:
                        //                               MainAxisAlignment.end,
                        //                           children: [
                        //                             (invoice.isPaid!)
                        //                                 ? Container(
                        //                                     height: 15,
                        //                                     width: 35,
                        //                                     decoration: BoxDecoration(
                        //                                         borderRadius:
                        //                                             BorderRadius.circular(
                        //                                                 3.59.r),
                        //                                         color:
                        //                                             Colors.transparent),
                        //                                     child: Center(
                        //                                       child: Text(
                        //                                         'Paid',
                        //                                         style:
                        //                                             TextStyles.semiBold(
                        //                                                 13.sp,
                        //                                                 fontColor: Colors
                        //                                                     .transparent),
                        //                                       ),
                        //                                     ),
                        //                                   )
                        //                                 : Container(
                        //                                     height: 20,
                        //                                     width: 40,
                        //                                     decoration: BoxDecoration(
                        //                                         borderRadius:
                        //                                             BorderRadius.circular(
                        //                                                 3.59.r),
                        //                                         color:
                        //                                             Colors.transparent),
                        //                                     child: Center(
                        //                                       child: Text(
                        //                                         'Unpaid',
                        //                                         style:
                        //                                             TextStyles.semiBold(
                        //                                                 12.sp,
                        //                                                 fontColor: Colors
                        //                                                     .transparent),
                        //                                       ),
                        //                                     ),
                        //                                   ),
                        //                           ],
                        //                         ),
                        //                   Text(invoice.clientName!,
                        //                       style: TextStyles.bold(13.sp)),
                        //                   Gap(2.h),
                        //                   Text(
                        //                       'Delivery Number : ${invoice.invoiceId ?? "ABC"}',
                        //                       style: TextStyles.medium(12.sp)),
                        //                   Gap(10.h),
                        //                   Text(
                        //                       '${appController.currencySymbol} ${invoice.discountAndCharges!['grandTotalAmount'].toStringAsFixed(2)}',
                        //                       style: TextStyles.semiBold(12.sp,
                        //                           fontColor: AppColors().dynamicThemeColor)),
                        //                   Text('${invoice.invoiceDate}',
                        //                       style: TextStyles.medium(
                        //                         12.sp,
                        //                         fontColor: AppColors.c545454,
                        //                       )),
                        //                 ],
                        //               ),
                        //             ),
                        //             const Spacer(),
                        //             const Separator(
                        //               color: AppColors.d9d9d9,
                        //             ),
                        //             Gap(10.sp),
                        //             Padding(
                        //               padding: const EdgeInsets.symmetric(horizontal: 8),
                        //               child: Column(
                        //                 crossAxisAlignment: CrossAxisAlignment.start,
                        //                 children: [
                        //                   Row(
                        //                     children: [
                        //                       Expanded(
                        //                         flex: 2,
                        //                         child: Text(
                        //                           DateFormat('yMMMMd')
                        //                               .format(invoice.dueDate!),
                        //                           style: TextStyles.medium(12.sp,
                        //                               fontColor: AppColors.c545454),
                        //                         ),
                        //                       ),
                        //                       Gap(10.sp),
                        //                       Expanded(
                        //                         flex: 2,
                        //                         child: Text(
                        //                           'Due in ${invoice.dueDate!.difference(DateTime.now()).inDays} Days',
                        //                           style: TextStyles.medium(12.sp,
                        //                               fontColor: AppColors().dynamicThemeColor),
                        //                         ),
                        //                       ),
                        //                     ],
                        //                   ),
                        //                   Gap(5.h),
                        //                   Text(
                        //                     'Due Amount ${appController.currencySymbol} : ${invoice.discountAndCharges!['totalBalanceAmount'].toStringAsFixed(2)}',
                        //                     style: TextStyles.medium(12.sp,
                        //                         fontColor: AppColors.blueShade2nd),
                        //                   ),
                        //                 ],
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // );
                      });
                    },
                  ),
                );
    });
  }
}
