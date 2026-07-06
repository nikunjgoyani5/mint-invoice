import 'package:dotted_line/dotted_line.dart';
import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/all_sales_return_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../theme/common_widget/status_label.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../controllers/sales_return_page_controller.dart';
import 'view_all_sales_return.dart';

part 'sales_return_action_sheet.dart';

class SalesReturnPageView extends GetView<SalesReturnPageController> {
  const SalesReturnPageView({super.key});
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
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
            'Sales Return',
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
            Get.toNamed(Routes.CREATE_SALES_RETURN_PAGE);
          },
          child: Assets.images.createNewDarkBtn.svg(),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: GetBuilder<SalesReturnPageController>(builder: (ctrl) {
          return StreamBuilder<AllSalesReturnModel>(
              stream: controller.salesDataStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text(snapshot.error.toString());
                } else if (snapshot.hasData) {
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 135.h,
                          color: AppColors.blueShade2nd,
                          child: Center(
                            child: ListTile(
                              leading: Container(
                                height: 50.h,
                                width: 50.w,
                                decoration: BoxDecoration(
                                  color: AppColors().dynamicThemeColor,
                                  shape: BoxShape.circle,
                                ),
                                padding: EdgeInsets.all(10.sp),
                                child: Assets.icons.salesReturn
                                    .svg(color: AppColors.white),
                              ),
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'Total Sales Return',
                                  ),
                                  Text(
                                    '${appController.currencySymbolOnly} ${moneyFormatter(controller.totalSalesReturnAmount)}',
                                    style: TextStyles.semiBold(
                                      18.sp,
                                      fontColor: AppColors().dynamicThemeColor,
                                    ),
                                  ),
                                ],
                              ),
                              titleTextStyle: TextStyles.semiBold(
                                18.sp,
                                fontColor: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                        Gap(33.h),
                        (controller.salesReturnData.isNotEmpty)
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
                                    if (controller.salesReturnData.length >= 3)
                                      GestureDetector(
                                        onTap: () {
                                          Get.to(
                                              () => const ViewAllSalesReturn());
                                        },
                                        child: Text(
                                          'View all',
                                          style: TextStyles.semiBold(18.sp,
                                              fontColor: AppColors()
                                                  .dynamicThemeColor),
                                        ),
                                      ),
                                  ],
                                ),
                              )
                            : const SizedBox.shrink(),
                        Gap(20.h),
                        (controller.salesReturnData.isEmpty)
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
                            : Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 20.sp),
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  itemCount:
                                      (controller.salesReturnData.length) < 3
                                          ? (controller.salesReturnData.length)
                                          : 3,
                                  separatorBuilder: (context, index) =>
                                      Gap(10.h),
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    SalesData data =
                                        controller.salesReturnData[index];
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                CommonPreviewUpdateDeleteView(
                                              templateUrl: data.templateUrl,
                                              pageType: 'Sales Return',
                                              issuedate: data.createdAt,
                                              dueDate: data.dueDate ??
                                                  DateTime.now(),
                                              typeNumber:
                                                  data.salesReturnNumber ?? '',
                                              status: (data.isPaid ?? false)
                                                  ? 'Clear'
                                                  : 'Not Clear',
                                              clientName:
                                                  data.client?.name ?? '',
                                              totalAmount: '${data.total ?? 0}',
                                              typesData: data,
                                              fromCreate: false,
                                            ),
                                          ),
                                        );
                                      },
                                      onLongPress: () {
                                        controller.onLongPressSalesReturn(data);
                                      },
                                      child: Container(
                                        width: Get.width,
                                        decoration: BoxDecoration(
                                          color: AppColors.white,
                                          borderRadius:
                                              BorderRadius.circular(5.r),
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      data.client?.name ?? '',
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style:
                                                          TextStyles.semiBold(
                                                        16.sp,
                                                        fontColor: AppColors
                                                            .blueShade2nd,
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      // '${appController.currencySymbolOnly}${moneyFormatter(controller.totalPurchaseReturnAmount)}',
                                                      '${appController.currencySymbolOnly}${data.total?.toStringAsFixed(2) ?? 0}',
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.end,
                                                      style:
                                                          TextStyles.semiBold(
                                                        16.sp,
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
                                              child: Text(
                                                data.salesReturnNumber ?? '',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyles.medium(
                                                  16.sp,
                                                  fontColor:
                                                      AppColors.grey929da9,
                                                ),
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
                                                      data.isPaid == false
                                                          ? yellowLabel(
                                                              label: 'Unclear')
                                                          : greenLabel(
                                                              label: 'Clear'),
                                                      Gap(8.w),
                                                      Text(
                                                        DateFormat('d MMMM y')
                                                            .format(
                                                          data.salesReturnDate ??
                                                              DateTime.now(),
                                                        ),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            TextStyles.medium(
                                                          14.sp,
                                                          fontColor:
                                                              AppColors.c545454,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          if (appController
                                                              .isUserGuest) {
                                                            showGuestAlertDailoge();
                                                          } else if (StorageService
                                                                  .getWithoutIAPUsingFeatureCount() <
                                                              appController
                                                                  .withoutIAPUsingFeatureCount) {
                                                            FileStoreLocalStorageUtils
                                                                .shareByWhatsapp(
                                                              context,
                                                              data.templateUrl ??
                                                                  '',
                                                              pl,
                                                            );
                                                            appController
                                                                .updateUserWithoutUsingIAPFeatureCount();
                                                          } else if (isFree) {
                                                            FileStoreLocalStorageUtils
                                                                .shareByWhatsapp(
                                                              context,
                                                              data.templateUrl ??
                                                                  '',
                                                              pl,
                                                            );
                                                          } else {
                                                            if (subActive ??
                                                                false) {
                                                              FileStoreLocalStorageUtils
                                                                  .shareByWhatsapp(
                                                                context,
                                                                data.templateUrl ??
                                                                    '',
                                                                pl,
                                                              );
                                                            } else {
                                                              Get.to(() =>
                                                                  const SendInvoiceIapScreen(
                                                                    page:
                                                                        'Send',
                                                                  ));
                                                            }
                                                          }
                                                        },
                                                        child: Assets.icons
                                                            .icWhatsappGray
                                                            .svg(
                                                                height: 18,
                                                                width: 18),
                                                      ),
                                                      Gap(18.w),
                                                      InkWell(
                                                        onTap: () {
                                                          if (appController
                                                              .isUserGuest) {
                                                            showGuestAlertDailoge();
                                                          } else if (StorageService
                                                                  .getWithoutIAPUsingFeatureCount() <
                                                              appController
                                                                  .withoutIAPUsingFeatureCount) {
                                                            FileStoreLocalStorageUtils
                                                                .shareReport(
                                                                    context,
                                                                    data.templateUrl ??
                                                                        '',
                                                                    pl,
                                                                    'Share');
                                                            appController
                                                                .updateUserWithoutUsingIAPFeatureCount();
                                                          } else if (isFree) {
                                                            FileStoreLocalStorageUtils
                                                                .shareReport(
                                                                    context,
                                                                    data.templateUrl ??
                                                                        '',
                                                                    pl,
                                                                    'Share');
                                                          } else {
                                                            if (subActive ??
                                                                false) {
                                                              FileStoreLocalStorageUtils
                                                                  .shareReport(
                                                                      context,
                                                                      data.templateUrl ??
                                                                          '',
                                                                      pl,
                                                                      'Share');
                                                            } else {
                                                              Get.to(() =>
                                                                  const SendInvoiceIapScreen(
                                                                    page:
                                                                        'Send',
                                                                  ));
                                                            }
                                                          }
                                                        },
                                                        child: Assets
                                                            .icons.icShareGray
                                                            .svg(
                                                                height: 18,
                                                                width: 18),
                                                      ),
                                                      Gap(18.w),
                                                      InkWell(
                                                        onTap: () {
                                                          if (appController
                                                              .isUserGuest) {
                                                            showGuestAlertDailoge();
                                                          } else if (StorageService
                                                                  .getWithoutIAPUsingFeatureCount() <
                                                              appController
                                                                  .withoutIAPUsingFeatureCount) {
                                                            FileStoreLocalStorageUtils
                                                                .printPdf(
                                                              context: context,
                                                              reportURL:
                                                                  data.templateUrl ??
                                                                      '',
                                                              btnType: 'Share',
                                                              pl: pl,
                                                            );
                                                            appController
                                                                .updateUserWithoutUsingIAPFeatureCount();
                                                          } else if (isFree) {
                                                            FileStoreLocalStorageUtils
                                                                .printPdf(
                                                              context: context,
                                                              reportURL:
                                                                  data.templateUrl ??
                                                                      '',
                                                              btnType: 'Share',
                                                              pl: pl,
                                                            );
                                                          } else {
                                                            if (subActive ??
                                                                false) {
                                                              FileStoreLocalStorageUtils
                                                                  .printPdf(
                                                                context:
                                                                    context,
                                                                reportURL:
                                                                    data.templateUrl ??
                                                                        '',
                                                                btnType:
                                                                    'Share',
                                                                pl: pl,
                                                              );
                                                            } else {
                                                              Get.to(() =>
                                                                  const SendInvoiceIapScreen(
                                                                    page:
                                                                        'Print',
                                                                  ));
                                                            }
                                                          }
                                                        },
                                                        child: Assets
                                                            .icons.icPrinterGray
                                                            .svg(
                                                                height: 18,
                                                                width: 18),
                                                      ),
                                                      Gap(18.w),
                                                      InkWell(
                                                        onTap: () {
                                                          if (appController
                                                              .isUserGuest) {
                                                            showGuestAlertDailoge();
                                                          } else if (StorageService
                                                                  .getWithoutIAPUsingFeatureCount() <
                                                              appController
                                                                  .withoutIAPUsingFeatureCount) {
                                                            FileStoreLocalStorageUtils
                                                                .openDownloadedFile(
                                                              context,
                                                              data.templateUrl ??
                                                                  '',
                                                              pl,
                                                            );
                                                            appController
                                                                .updateUserWithoutUsingIAPFeatureCount();
                                                          } else if (isFree) {
                                                            FileStoreLocalStorageUtils
                                                                .openDownloadedFile(
                                                              context,
                                                              data.templateUrl ??
                                                                  '',
                                                              pl,
                                                            );
                                                          } else {
                                                            if (subActive ??
                                                                false) {
                                                              FileStoreLocalStorageUtils
                                                                  .openDownloadedFile(
                                                                context,
                                                                data.templateUrl ??
                                                                    '',
                                                                pl,
                                                              );
                                                            } else {
                                                              Get.to(() =>
                                                                  const SendInvoiceIapScreen(
                                                                    page:
                                                                        'Preview',
                                                                  ));
                                                            }
                                                          }
                                                        },
                                                        child: Assets
                                                            .icons.icPreviewGray
                                                            .svg(
                                                                height: 18,
                                                                width: 18),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                      ],
                    ),
                  );
                } else {
                  controller.getAllSalesReturn();
                  return const Center(
                      child: SizedBox(
                          height: 50,
                          width: 50,
                          child: CircularProgressIndicator()));
                }
              });
        }));
  }
}
