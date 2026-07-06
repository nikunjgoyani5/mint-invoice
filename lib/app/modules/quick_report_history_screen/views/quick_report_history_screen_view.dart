import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/quick_bill_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../../utils/firebase_events.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../../quick_report/views/widget/pos_bill_print_bottom_sheet.dart';
import '../controllers/quick_report_history_screen_controller.dart';

class QuickReportHistoryScreenView
    extends GetView<QuickReportHistoryScreenController> {
  const QuickReportHistoryScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<QuickReportHistoryScreenController>(
        initState: (state) async {
      FirebaseEvents.setFirebaseEvent('POS_bill_history_screen', {});

      await controller.checkNearbyDevicePermission();
      await controller.checkBluetoothStatus();
      controller.paginationData(false);
    }, builder: (ctrl) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            'History',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
          actions: [
            IconButton(
              onPressed: () {
                controller.showCalender();
              },
              icon: Assets.icons.icCalender.svg(height: 35.h, width: 35.h),
            ),
          ],
        ),
        body: ctrl.isLoading
            ? const Center(
                child: SizedBox(
                    height: 40, width: 40, child: CircularProgressIndicator()))
            : ctrl.orderHistoryList.isNotEmpty
                ? Stack(
                    children: [
                      NotificationListener(
                        onNotification: (notification) {
                          if (notification is ScrollEndNotification &&
                              notification.metrics.extentAfter == 0) {
                            if (controller.quickBillHistoryModel?.pagination !=
                                null) {
                              if (controller.quickBillHistoryModel!.pagination!
                                      .currentPage! <
                                  controller.quickBillHistoryModel!.pagination!
                                      .totalPages!) {
                                controller.paginationFunc();
                              }
                            }
                          }
                          return false;
                        },
                        child: ListView.builder(
                          controller: ctrl.scrollController,
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          itemCount: ctrl.orderHistoryList.length,
                          itemBuilder: (context, index) {
                            return historyCard(
                                context, ctrl.orderHistoryList[index], pl);
                          },
                        ),
                      ),
                      controller.isPaginationLoading
                          ? const Align(
                              alignment: Alignment.bottomCenter,
                              child: LinearProgressIndicator(),
                            )
                          : const SizedBox.shrink()
                    ],
                  )
                : Center(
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
                  ),
      );
    });
  }

  Widget historyCard(
      BuildContext context, QuickBillData historyData, ProgressLoader pl) {
    String time = DateFormat.jm().format(historyData.date ?? DateTime.now());
    bool isDineIn = historyData.orderType == 'Dine-In' ? true : false;
    return GetBuilder<QuickReportHistoryScreenController>(builder: (ctrl) {
      return Container(
        width: Get.size.width,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(5.r),
            boxShadow: const [
              BoxShadow(
                  offset: Offset(0, 3),
                  color: AppColors.tileBoxShadow,
                  spreadRadius: 0)
            ]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    historyData.orderNumber ?? 'Order',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.semiBold(20.sp),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: isDineIn
                          ? AppColors.orange.withOpacity(0.15)
                          : AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(3.59)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                  alignment: Alignment.center,
                  child: Text(
                    historyData.orderType ?? 'Type',
                    style: TextStyles.semiBold(10.sp,
                        fontColor: isDineIn
                            ? AppColors.orange
                            : AppColors().dynamicThemeColor),
                  ),
                ).paddingOnly(left: 10, bottom: 5),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  time,
                  style: TextStyles.regular(12.sp,
                      fontColor: AppColors.grey929da9),
                ),
                Text(
                  '${historyData.items} Item',
                  style: TextStyles.regular(15.sp,
                      fontColor: AppColors.grey929da9),
                ).paddingOnly(right: 10),
              ],
            ),
            Gap(15.h),
            const Separator(
              color: AppColors.grayDividerColor,
            ),
            Gap(5.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      '${appController.currencySymbolOnly}${moneyFormatter(historyData.total ?? 0)}',
                      // '${appController.currencySymbolOnly}${historyData.total?.toStringAsFixed(2) ?? 0}',
                      style: TextStyles.semiBold(20.sp,
                          fontColor: AppColors().dynamicThemeColor),
                    ),
                  ],
                ),
                Row(
                  children: [
                    InkWell(
                        onTap: () {
                          if (appController.isUserGuest) {
                            showGuestAlertDailoge();
                          } else if (StorageService
                                  .getWithoutIAPUsingFeatureCount() <
                              appController.withoutIAPUsingFeatureCount) {
                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                context, historyData.reciptUrl ?? '', pl);
                            appController
                                .updateUserWithoutUsingIAPFeatureCount();
                          } else if (isFree) {
                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                context, historyData.reciptUrl ?? '', pl);
                          } else {
                            if (subActive ?? false) {
                              FileStoreLocalStorageUtils.shareByWhatsapp(
                                  context, historyData.reciptUrl ?? '', pl);
                            } else {
                              Get.to(() => const SendInvoiceIapScreen(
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
                              appController.withoutIAPUsingFeatureCount) {
                            FileStoreLocalStorageUtils.shareReport(context,
                                historyData.reciptUrl ?? '', pl, 'Share');
                            appController
                                .updateUserWithoutUsingIAPFeatureCount();
                          } else if (isFree) {
                            FileStoreLocalStorageUtils.shareReport(context,
                                historyData.reciptUrl ?? '', pl, 'Share');
                          } else {
                            if (subActive ?? false) {
                              FileStoreLocalStorageUtils.shareReport(context,
                                  historyData.reciptUrl ?? '', pl, 'Share');
                            } else {
                              Get.to(() => const SendInvoiceIapScreen(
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
                          } else if (isFree) {
                            if (ctrl.isBluetoothOn) {
                              Get.bottomSheet(
                                isDismissible: false,
                                CommonBottomSheet(
                                    child:
                                        PosBillPrintBottomSheet(historyData)),
                                isScrollControlled: true,
                              );
                            } else {
                              ctrl.checkBluetoothStatus();
                            }
                          } else {
                            if (subActive ?? false) {
                              if (ctrl.isBluetoothOn) {
                                Get.bottomSheet(
                                  isDismissible: false,
                                  CommonBottomSheet(
                                      child:
                                          PosBillPrintBottomSheet(historyData)),
                                  isScrollControlled: true,
                                );
                              } else {
                                ctrl.checkBluetoothStatus();
                              }
                            } else {
                              Get.to(() => const SendInvoiceIapScreen(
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
                                  .getWithoutIAPUsingFeatureCount() <=
                              appController.withoutIAPUsingFeatureCount) {
                            FileStoreLocalStorageUtils.openDownloadedFile(
                              context,
                              historyData.reciptUrl ?? '',
                              pl,
                            );
                          } else if (isFree) {
                            FileStoreLocalStorageUtils.openDownloadedFile(
                              context,
                              historyData.reciptUrl ?? '',
                              pl,
                            );
                          } else {
                            if (subActive ?? false) {
                              FileStoreLocalStorageUtils.openDownloadedFile(
                                context,
                                historyData.reciptUrl ?? '',
                                pl,
                              );
                            } else {
                              Get.to(() => const SendInvoiceIapScreen(
                                    page: 'Preview',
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
          ],
        ),
      ).paddingOnly(top: 12.h, left: 20.w, right: 20.w);
    });
  }
}
