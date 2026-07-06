import '../../../../main.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../theme/common_widget/status_label.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import 'home_loading_widget.dart';

import '../../../../exports.dart';
import '../../../data/models/delivery_note_model.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../controllers/home_page_controller.dart';
import 'action_sheet.dart';

class DeliveryTileView extends StatelessWidget {
  final Types type;
  final List<DeliveryNoteData> deliveryNoteData;

  const DeliveryTileView({
    super.key,
    required this.type,
    required this.deliveryNoteData,
  });

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    return GetBuilder<HomePageController>(
      builder: (controller) => controller.isDeliveryListLoading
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
              : Expanded(
                  child: ListView.separated(
                    shrinkWrap: true,
                    separatorBuilder: (context, index) => Gap(15.sp),
                    padding: EdgeInsets.symmetric(horizontal: 20.sp) +
                        EdgeInsets.only(bottom: 70.sp),
                    itemCount: deliveryNoteData.length,
                    itemBuilder: (context, index) {
                      return Obx(() {
                        return Container(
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
                              InkWell(
                                onTap: () async {
                                  await adService.showInterAds(() async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            CommonPreviewUpdateDeleteView(
                                          invoiceUrl: deliveryNoteData[index]
                                              .deliveryNoteUrl,
                                          templateUrl: deliveryNoteData[index]
                                              .templateUrl,
                                          pageType: 'Delivery',
                                          issuedate: deliveryNoteData[index]
                                                  .issueDate ??
                                              DateTime.now(),
                                          dueDate: deliveryNoteData[index]
                                                  .deliveryDate ??
                                              DateTime.now(),
                                          typeNumber: deliveryNoteData[index]
                                                  .deliveryNumber ??
                                              '',
                                          status: deliveryNoteData[index]
                                                  .deliveryStatus ??
                                              '',
                                          clientName: deliveryNoteData[index]
                                                  .client
                                                  ?.name ??
                                              '',
                                          totalAmount:
                                              deliveryNoteData[index].total !=
                                                      ''
                                                  ? deliveryNoteData[index]
                                                      .total
                                                      .toString()
                                                  : '0.0',
                                          typesData: deliveryNoteData[index],
                                          fromCreate: false,
                                        ),
                                      ),
                                    );
                                  }, AdsLabel.homeIntrestitial);
                                },
                                onLongPress: () {
                                  Get.bottomSheet(
                                    ActionSheet(
                                      type: Types.deliveryNote,
                                      id: deliveryNoteData[index].id ?? '',
                                      status: deliveryNoteData[index]
                                              .deliveryStatus ??
                                          '',
                                      data: deliveryNoteData[index],
                                      deliveryNoteData: deliveryNoteData[index],
                                      // data: deliveryNoteData[index],
                                    ),
                                    isScrollControlled: true,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8) +
                                      const EdgeInsets.only(top: 8),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              deliveryNoteData[index]
                                                      .client
                                                      ?.name ??
                                                  '',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyles.semiBold(
                                                16.sp,
                                                fontColor: AppColors.black,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              '${appController.currencySymbolOnly}${moneyFormatter(double.parse((deliveryNoteData[index].total != null && deliveryNoteData[index].total!.isNotEmpty ? '${deliveryNoteData[index].total}' : '0')))}',
                                              // '${appController.currencySymbolOnly}${(deliveryNoteData[index].total != null && deliveryNoteData[index].total!.isNotEmpty) ? deliveryNoteData[index].total : '0'}',
                                              style: TextStyles.semiBold(
                                                16.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor,
                                              ),
                                              textAlign: TextAlign.end,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Gap(3),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              deliveryNoteData[index]
                                                      .deliveryNumber ??
                                                  '',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyles.medium(16.sp,
                                                  fontColor:
                                                      AppColors.grey929da9),
                                            ),
                                          ),
                                          Text(
                                            "Due Date:${DateFormat('d MMM y').format(deliveryNoteData[index].deliveryDate ?? DateTime.now())}",
                                            style: TextStyles.medium(16.sp),
                                          ),
                                        ],
                                      ),
                                      const Gap(5),
                                    ],
                                  ),
                                ),
                              ),
                              const Separator(color: AppColors.d9d9d9),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    (deliveryNoteData[index]
                                                .deliveryStatus
                                                ?.toLowerCase() ==
                                            'delivered')
                                        ? greenLabel(label: 'Delivered')
                                        : (deliveryNoteData[index]
                                                        .deliveryStatus
                                                        ?.toLowerCase() ==
                                                    'not delivered' ||
                                                deliveryNoteData[index]
                                                        .deliveryStatus ==
                                                    null)
                                            ? yellowLabel(label: 'Undelivered')
                                            : draftLabel(),
                                    Row(
                                      children: [
                                        InkWell(
                                            onTap: () {
                                              if (appController.isUserGuest) {
                                                showGuestAlertDailoge();
                                              } else if (StorageService
                                                      .getWithoutIAPUsingFeatureCount() <
                                                  appController
                                                      .withoutIAPUsingFeatureCount) {
                                                FileStoreLocalStorageUtils
                                                    .shareByWhatsapp(
                                                  context,
                                                  deliveryNoteData[index]
                                                          .deliveryNoteUrl ??
                                                      '',
                                                  pl,
                                                );
                                                appController
                                                    .updateUserWithoutUsingIAPFeatureCount();
                                              } else if (isFree) {
                                                FileStoreLocalStorageUtils
                                                    .shareByWhatsapp(
                                                  context,
                                                  deliveryNoteData[index]
                                                          .deliveryNoteUrl ??
                                                      '',
                                                  pl,
                                                );
                                              } else {
                                                if (subActive ?? false) {
                                                  FileStoreLocalStorageUtils
                                                      .shareByWhatsapp(
                                                    context,
                                                    deliveryNoteData[index]
                                                            .deliveryNoteUrl ??
                                                        '',
                                                    pl,
                                                  );
                                                } else {
                                                  Get.to(() =>
                                                      const SendInvoiceIapScreen(
                                                        page: 'Send',
                                                      ));
                                                }
                                              }
                                            },
                                            child: Assets.icons.icWhatsappGray
                                                .svg(height: 18, width: 18)
                                                .paddingAll(7)),
                                        Gap(5.h),
                                        InkWell(
                                            onTap: () {
                                              if (appController.isUserGuest) {
                                                showGuestAlertDailoge();
                                              } else if (StorageService
                                                      .getWithoutIAPUsingFeatureCount() <
                                                  appController
                                                      .withoutIAPUsingFeatureCount) {
                                                FileStoreLocalStorageUtils
                                                    .shareReport(
                                                        context,
                                                        deliveryNoteData[index]
                                                                .deliveryNoteUrl ??
                                                            '',
                                                        pl,
                                                        'Share');
                                                appController
                                                    .updateUserWithoutUsingIAPFeatureCount();
                                              } else if (isFree) {
                                                FileStoreLocalStorageUtils
                                                    .shareReport(
                                                        context,
                                                        deliveryNoteData[index]
                                                                .deliveryNoteUrl ??
                                                            '',
                                                        pl,
                                                        'Share');
                                              } else {
                                                if (subActive ?? false) {
                                                  FileStoreLocalStorageUtils
                                                      .shareReport(
                                                          context,
                                                          deliveryNoteData[
                                                                      index]
                                                                  .deliveryNoteUrl ??
                                                              '',
                                                          pl,
                                                          'Share');
                                                } else {
                                                  Get.to(() =>
                                                      const SendInvoiceIapScreen(
                                                        page: 'Send',
                                                      ));
                                                }
                                              }
                                            },
                                            child: Assets.icons.icShareGray
                                                .svg(height: 18, width: 18)
                                                .paddingAll(7)),
                                        Gap(5.h),
                                        InkWell(
                                            onTap: () {
                                              if (appController.isUserGuest) {
                                                showGuestAlertDailoge();
                                              } else if (StorageService
                                                      .getWithoutIAPUsingFeatureCount() <
                                                  appController
                                                      .withoutIAPUsingFeatureCount) {
                                                FileStoreLocalStorageUtils.printPdf(
                                                    context: context,
                                                    reportURL: deliveryNoteData[
                                                                index]
                                                            .deliveryNoteUrl ??
                                                        '',
                                                    btnType: 'Share',
                                                    pl: pl);
                                                appController
                                                    .updateUserWithoutUsingIAPFeatureCount();
                                              } else if (isFree) {
                                                FileStoreLocalStorageUtils.printPdf(
                                                    context: context,
                                                    reportURL: deliveryNoteData[
                                                                index]
                                                            .deliveryNoteUrl ??
                                                        '',
                                                    btnType: 'Share',
                                                    pl: pl);
                                              } else {
                                                if (subActive ?? false) {
                                                  FileStoreLocalStorageUtils.printPdf(
                                                      context: context,
                                                      reportURL: deliveryNoteData[
                                                                  index]
                                                              .deliveryNoteUrl ??
                                                          '',
                                                      btnType: 'Share',
                                                      pl: pl);
                                                } else {
                                                  Get.to(() =>
                                                      const SendInvoiceIapScreen(
                                                        page: 'Print',
                                                      ));
                                                }
                                              }
                                            },
                                            child: Assets.icons.icPrinterGray
                                                .svg(height: 18, width: 18)
                                                .paddingAll(7)),
                                        Gap(5.h),
                                        InkWell(
                                            onTap: () {
                                              if (appController.isUserGuest) {
                                                showGuestAlertDailoge();
                                              } else if (StorageService
                                                      .getWithoutIAPUsingFeatureCount() <
                                                  appController
                                                      .withoutIAPUsingFeatureCount) {
                                                FileStoreLocalStorageUtils
                                                    .openDownloadedFile(
                                                  context,
                                                  deliveryNoteData[index]
                                                          .deliveryNoteUrl ??
                                                      '',
                                                  pl,
                                                );
                                                appController
                                                    .updateUserWithoutUsingIAPFeatureCount();
                                              } else if (isFree) {
                                                FileStoreLocalStorageUtils
                                                    .openDownloadedFile(
                                                  context,
                                                  deliveryNoteData[index]
                                                          .deliveryNoteUrl ??
                                                      '',
                                                  pl,
                                                );
                                              } else {
                                                if (subActive ?? false) {
                                                  FileStoreLocalStorageUtils
                                                      .openDownloadedFile(
                                                    context,
                                                    deliveryNoteData[index]
                                                            .deliveryNoteUrl ??
                                                        '',
                                                    pl,
                                                  );
                                                } else {
                                                  Get.to(() =>
                                                      const SendInvoiceIapScreen(
                                                        page: 'Print',
                                                      ));
                                                }
                                              }
                                            },
                                            child: Assets.icons.icPreviewGray
                                                .svg(height: 18, width: 18)
                                                .paddingAll(7)),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              Gap(10.h),
                            ],
                          ),
                        );
                        // return Container(
                        //   height: 125.h,
                        //   width: Get.width,
                        //   decoration: BoxDecoration(
                        //   color: AppColors.white,
                        //   borderRadius: BorderRadius.circular(5.r),
                        //   boxShadow: [
                        //  BoxShadow(
                        //                 color: AppColors.tileBoxShadow,
                        //                 spreadRadius: 0,
                        //                 blurRadius: 0,
                        //                 offset: Offset(0, 3)),
                        //   ],
                        // ),
                        //   child: Column(
                        //     mainAxisSize: MainAxisSize.min,
                        //     children: [
                        //       Padding(
                        //         padding: const EdgeInsets.symmetric(
                        //                 horizontal: 16, vertical: 8) +
                        //             const EdgeInsets.only(top: 8),
                        //         child: Column(
                        //           children: [
                        //             Row(
                        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //               children: [
                        //                 Text(invoice.clientName!,
                        //                     style: TextStyles.semiBold(16.sp)),
                        //                 Text(
                        //                     '${appController.currencySymbol} ${invoice.discountAndCharges!['grandTotalAmount'].toStringAsFixed(2)}',
                        //                     style: TextStyles.semiBold(16.sp,
                        //                         fontColor: AppColors().dynamicThemeColor)),
                        //               ],
                        //             ),
                        //             const Gap(3),
                        //             Row(
                        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //               children: [
                        //                 Text('Delivery Number : ${invoice.invoiceId}',
                        //                     style: TextStyles.medium(14.sp)),
                        //                 Text(invoice.invoiceDate!,
                        //                     style: TextStyles.medium(14.sp,
                        //                         fontColor: AppColors.c545454)),
                        //               ],
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        // const Separator(
                        //   color: AppColors.d9d9d9,
                        // ),
                        //       Padding(
                        //         padding: const EdgeInsets.symmetric(
                        //                 horizontal: 16, vertical: 8) +
                        //             const EdgeInsets.only(top: 8),
                        //         child: Row(
                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //           children: [
                        //             Text(
                        //               DateFormat('yMMMMd').format(invoice.dueDate!),
                        //               style: TextStyles.medium(14.sp,
                        //                   fontColor: AppColors.c545454),
                        //             ),
                        //             invoice.isPaid == null
                        //                 ? const SizedBox.shrink()
                        //                 : (invoice.isPaid!)
                        //                     ? Container(
                        //                         height: 20,
                        //                         width: 35,
                        //                         decoration: BoxDecoration(
                        //                             borderRadius:
                        //                                 BorderRadius.circular(3.59.r),
                        //                             color: Colors.transparent),
                        //                         child: Center(
                        //                           child: Text(
                        //                             'Paid',
                        //                             style: TextStyles.semiBold(13.sp,
                        //                                 fontColor: Colors.transparent),
                        //                           ),
                        //                         ),
                        //                       )
                        //                     : Container(
                        //                         height: 20,
                        //                         width: 40,
                        //                         decoration: BoxDecoration(
                        //                             borderRadius:
                        //                                 BorderRadius.circular(3.59.r),
                        //                             color: Colors.transparent),
                        //                         child: Center(
                        //                           child: Text(
                        //                             'Unpaid',
                        //                             style: TextStyles.semiBold(13.sp,
                        //                                 fontColor: Colors.transparent),
                        //                           ),
                        //                         ),
                        //                       ),
                        //           ],
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // );
                      });
                    },
                  ),
                ),
    );
  }
}
