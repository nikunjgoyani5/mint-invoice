import 'package:dotted_line/dotted_line.dart';

import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/all_sales_return_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../theme/common_widget/status_label.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../controllers/sales_return_page_controller.dart';

class ViewAllSalesReturn extends StatefulWidget {
  const ViewAllSalesReturn({super.key});

  @override
  State<ViewAllSalesReturn> createState() => _ViewAllSalesReturnState();
}

class _ViewAllSalesReturnState extends State<ViewAllSalesReturn> {
  final SalesReturnPageController controller = Get.find();
  FocusNode salesReturnSearchNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: false);
    return GetBuilder<SalesReturnPageController>(builder: (ctrl) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              controller.isSearchEnable = false;
              controller.searchController.clear();
              controller.searchedSalesReturn = controller.salesReturnData;
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Purchase Return',
            style: TextStyles.semiBold(
              20.sp,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
          actions: [
            if (!controller.isSearchEnable)
              IconButton(
                onPressed: () {
                  salesReturnSearchNode.requestFocus();
                  controller.isSearchEnable = !controller.isSearchEnable;
                  if (controller.isSearchEnable == false) {
                    controller.searchedSalesReturn = controller.salesReturnData;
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
                      focusNode: salesReturnSearchNode,
                      prefixIcon: SizedBox(
                        height: 18.sp,
                        width: 18.sp,
                        child: Center(child: Assets.icons.search.svg()),
                      ),
                      onChanged: (newVal) async {
                        controller.searchSalesReturn(newVal);
                        if (newVal.isEmpty) {
                          controller.isSearchEnable = false;
                          controller.update();
                        }
                      },
                    ),
                  ),
                ),
                Gap(10.h),
                controller.searchedSalesReturn.isEmpty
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
                        controller: controller.scrollController,
                        physics: const NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) => Gap(10.h),
                        itemCount: controller.searchedSalesReturn.length,
                        itemBuilder: (context, index) {
                          SalesData data =
                              controller.searchedSalesReturn[index];

                          return GestureDetector(
                            onTap: () async {
                              await adService.showInterAds(() async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CommonPreviewUpdateDeleteView(
                                      templateUrl: data.templateUrl,
                                      pageType: 'Sales Return',
                                      issuedate: data.createdAt,
                                      dueDate: data.dueDate ?? DateTime.now(),
                                      typeNumber: data.salesReturnNumber,
                                      status: (data.isPaid == false)
                                          ? 'Not Clear'
                                          : 'Clear',
                                      clientName: data.client?.name ?? '',
                                      totalAmount: data.total.toString(),
                                      typesData: data,
                                      fromCreate: false,
                                    ),
                                  ),
                                );
                              }, AdsLabel.purchaseReturnIntrestitial);
                            },
                            onLongPress: () {
                              appController.closeKeyboard();
                              controller.onLongPressSalesReturn(data);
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
                                            data.client?.name ?? '',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyles.semiBold(
                                              18.sp,
                                              fontColor: AppColors.blueShade2nd,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            '${appController.currencySymbol} : ${moneyFormatter(data.total ?? 0)}',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.end,
                                            style: TextStyles.semiBold(
                                              20.sp,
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
                                    child: Text(
                                      data.salesReturnNumber ?? '',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyles.medium(
                                        16.sp,
                                        fontColor: AppColors.grey929da9,
                                      ),
                                    ),
                                  ),
                                  Gap(13.h),
                                  const DottedLine(dashColor: AppColors.efefef),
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
                                            data.isPaid == false
                                                ? yellowLabel(label: 'Unclear')
                                                : greenLabel(label: 'Clear'),
                                            Gap(8.w),
                                            Text(
                                              DateFormat('d MMMM y').format(
                                                data.salesReturnDate ??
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
                                                    data.templateUrl ?? '',
                                                    pl,
                                                  );
                                                  appController
                                                      .updateUserWithoutUsingIAPFeatureCount();
                                                } else if (isFree) {
                                                  FileStoreLocalStorageUtils
                                                      .shareByWhatsapp(
                                                    context,
                                                    data.templateUrl ?? '',
                                                    pl,
                                                  );
                                                } else {
                                                  if (subActive ?? false) {
                                                    FileStoreLocalStorageUtils
                                                        .shareByWhatsapp(
                                                      context,
                                                      data.templateUrl ?? '',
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
                                                  .svg(height: 18, width: 18),
                                            ),
                                            Gap(18.w),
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
                                                  if (subActive ?? false) {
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
                                                          page: 'Send',
                                                        ));
                                                  }
                                                }
                                              },
                                              child: Assets.icons.icShareGray
                                                  .svg(height: 18, width: 18),
                                            ),
                                            Gap(18.w),
                                            InkWell(
                                              onTap: () {
                                                if (appController.isUserGuest) {
                                                  showGuestAlertDailoge();
                                                } else if (StorageService
                                                        .getWithoutIAPUsingFeatureCount() <
                                                    appController
                                                        .withoutIAPUsingFeatureCount) {
                                                  FileStoreLocalStorageUtils
                                                      .printPdf(
                                                    context: context,
                                                    reportURL:
                                                        data.templateUrl ?? '',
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
                                                        data.templateUrl ?? '',
                                                    btnType: 'Share',
                                                    pl: pl,
                                                  );
                                                } else {
                                                  if (subActive ?? false) {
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
                                                    Get.to(() =>
                                                        const SendInvoiceIapScreen(
                                                          page: 'Print',
                                                        ));
                                                  }
                                                }
                                              },
                                              child: Assets.icons.icPrinterGray
                                                  .svg(height: 18, width: 18),
                                            ),
                                            Gap(18.w),
                                            InkWell(
                                              onTap: () async {
                                                if (appController.isUserGuest) {
                                                  showGuestAlertDailoge();
                                                } else if (StorageService
                                                        .getWithoutIAPUsingFeatureCount() <
                                                    appController
                                                        .withoutIAPUsingFeatureCount) {
                                                  FileStoreLocalStorageUtils
                                                      .openDownloadedFile(
                                                    context,
                                                    data.templateUrl ?? '',
                                                    pl,
                                                  );
                                                  appController
                                                      .updateUserWithoutUsingIAPFeatureCount();
                                                } else if (isFree) {
                                                  FileStoreLocalStorageUtils
                                                      .openDownloadedFile(
                                                    context,
                                                    data.templateUrl ?? '',
                                                    pl,
                                                  );
                                                } else {
                                                  if (subActive ?? false) {
                                                    FileStoreLocalStorageUtils
                                                        .openDownloadedFile(
                                                      context,
                                                      data.templateUrl ?? '',
                                                      pl,
                                                    );
                                                  } else {
                                                    Get.to(() =>
                                                        const SendInvoiceIapScreen(
                                                          page: 'Preview',
                                                        ));
                                                  }
                                                }
                                              },
                                              child: Assets.icons.icPreviewGray
                                                  .svg(height: 18, width: 18),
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
                Gap(10.h),
              ],
            ),
          ),
        ),
      );
    });
  }
}
