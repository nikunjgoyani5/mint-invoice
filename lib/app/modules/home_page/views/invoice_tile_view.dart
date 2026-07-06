import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/estimate_list_response_model.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../theme/common_widget/status_label.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../../utils/firebase_events.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../controllers/home_page_controller.dart';
import 'action_sheet.dart';
import 'home_loading_widget.dart';

class InvoiceTileView extends StatelessWidget {
  final Types type;
  final List<InvoiceData> invoiceList;
  final List<EstimateData> estimateList;

  const InvoiceTileView(
      {super.key,
      required this.type,
      required this.invoiceList,
      required this.estimateList});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    return GetBuilder<HomePageController>(
      builder: (controller) => (type == Types.invoice)
          ? appController.isBusinessListLoading
              ? const HomeLoadingWidget()
              : invoiceList.isEmpty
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
                        padding: EdgeInsets.symmetric(horizontal: 20.sp) +
                            EdgeInsets.only(bottom: 70.sp),
                        separatorBuilder: (context, index) => Gap(15.sp),
                        itemCount:
                            invoiceList.length < 8 ? invoiceList.length + 1 : 9,
                        itemBuilder: (context, index) {
                          if (index == 8 &&
                              invoiceList.length > 8 &&
                              type == Types.invoice) {
                            return Container(
                                height: 200,
                                width: Get.width,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5.r),
                                ),
                                child: GestureDetector(
                                    onTap: () {
                                      controller.clickViewAllBtn('Invoice');
                                    },
                                    child: Lottie.asset(
                                        'assets/animation/view_all.zip')));
                          }
                          if (index == invoiceList.length &&
                              invoiceList.length <= 8 &&
                              type == Types.invoice) {
                            return const SizedBox.shrink();
                          }

                          InvoiceData invoiceData = invoiceList[index];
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
                                children: [
                                  InkWell(
                                    onTap: () async {
                                      FirebaseEvents.setFirebaseEvent(
                                          'home_screen_invoice_list_select_invoice_event',
                                          {});
                                      await adService.showInterAds(() async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                CommonPreviewUpdateDeleteView(
                                              templateUrl:
                                                  invoiceData.templateUrl,
                                              pageType: 'Invoice',
                                              issuedate:
                                                  invoiceData.issueDate ??
                                                      DateTime.now(),
                                              dueDate: invoiceData.dueDate ??
                                                  DateTime.now(),
                                              typeNumber:
                                                  invoiceData.invoiceNumber ??
                                                      '',
                                              status:
                                                  invoiceData.invoiceStatus ??
                                                      '',
                                              clientName:
                                                  invoiceData.client?.name ??
                                                      '',
                                              totalAmount: invoiceData.total
                                                      ?.toString() ??
                                                  '',
                                              typesData: invoiceData,
                                              fromCreate: false,
                                              invoiceUrl:
                                                  invoiceData.invoiceUrl,
                                            ),
                                          ),
                                        );
                                      }, AdsLabel.homeIntrestitial);
                                    },
                                    onLongPress: () {
                                      Get.bottomSheet(
                                        ActionSheet(
                                          type: type,
                                          id: invoiceData.id ?? '',
                                          status:
                                              invoiceData.invoiceStatus ?? '',
                                          data: invoiceData,

                                          invoiceData: invoiceData,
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
                                                  invoiceData.client?.name ??
                                                      'Client',
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyles.semiBold(
                                                    16.sp,
                                                  ),
                                                ),
                                              ),
                                              Gap(10.w),
                                              Expanded(
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text(
                                                    '${appController.currencySymbolOnly}${moneyFormatter(invoiceData.total /*total*/ ?? 0)}',
                                                    // '${appController.currencySymbolOnly}${invoiceData.total?.toStringAsFixed(2) /*total*/ ?? 0}',
                                                    style: TextStyles.semiBold(
                                                      16.sp,
                                                      fontColor: AppColors()
                                                          .dynamicThemeColor,
                                                    ),
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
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
                                                  invoiceData.invoiceNumber ??
                                                      '',
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyles.medium(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9,
                                                  ),
                                                ),
                                              ),
                                              Gap(5.sp),
                                              if (invoiceData.dueDate != null)
                                                Text(
                                                  "Due Date: ${DateFormat('d MMM y').format(invoiceData.dueDate ?? DateTime.now())}",
                                                  style: TextStyles.medium(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9,
                                                  ),
                                                ),
                                            ],
                                          ),
                                          const Gap(5),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const Separator(
                                    color: AppColors.d9d9d9,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              (invoiceData.invoiceStatus ==
                                                      'Paid')
                                                  ? greenLabel(label: 'Paid')
                                                  : (invoiceData
                                                              .invoiceStatus ==
                                                          'Unpaid')
                                                      ? yellowLabel(
                                                          label: 'Unpaid')
                                                      : (invoiceData
                                                                  .invoiceStatus ==
                                                              'OverDue')
                                                          ? redLabel(
                                                              label: 'OverDue')
                                                          : draftLabel(),
                                              Gap(10.h),
                                              Text(
                                                DateFormat('d MMM y').format(
                                                  invoiceData.issueDate ??
                                                      DateTime.now(),
                                                ),
                                                style: TextStyles.medium(
                                                  14.sp,
                                                  fontColor: AppColors.c545454,
                                                ),
                                              ),
                                            ],
                                          ),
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
                                                    if (Platform.isIOS) {
                                                      FileStoreLocalStorageUtils
                                                          .shareReport(
                                                              context,
                                                              invoiceData
                                                                      .invoiceUrl ??
                                                                  '',
                                                              pl,
                                                              'Share');
                                                      appController
                                                          .updateUserWithoutUsingIAPFeatureCount();
                                                    } else {
                                                      FileStoreLocalStorageUtils
                                                          .shareByWhatsapp(
                                                              context,
                                                              invoiceData
                                                                      .invoiceUrl ??
                                                                  '',
                                                              pl);
                                                      appController
                                                          .updateUserWithoutUsingIAPFeatureCount();
                                                    }
                                                  } else if (isFree) {
                                                    if (Platform.isIOS) {
                                                      FileStoreLocalStorageUtils
                                                          .shareReport(
                                                              context,
                                                              invoiceData
                                                                      .invoiceUrl ??
                                                                  '',
                                                              pl,
                                                              'Share');
                                                    } else {
                                                      FileStoreLocalStorageUtils
                                                          .shareByWhatsapp(
                                                              context,
                                                              invoiceData
                                                                      .invoiceUrl ??
                                                                  '',
                                                              pl);
                                                    }
                                                  } else {
                                                    if (subActive ?? false) {
                                                      if (Platform.isIOS) {
                                                        FileStoreLocalStorageUtils
                                                            .shareReport(
                                                                context,
                                                                invoiceData
                                                                        .invoiceUrl ??
                                                                    '',
                                                                pl,
                                                                'Share');
                                                      } else {
                                                        FileStoreLocalStorageUtils
                                                            .shareByWhatsapp(
                                                                context,
                                                                invoiceData
                                                                        .invoiceUrl ??
                                                                    '',
                                                                pl);
                                                      }
                                                    } else {
                                                      Get.to(() =>
                                                          const SendInvoiceIapScreen(
                                                            page: 'Send',
                                                          ));
                                                    }
                                                  }
                                                },
                                                child: Assets
                                                    .icons.icWhatsappGray
                                                    .svg(height: 18, width: 18)
                                                    .paddingAll(7)),
                                            Gap(5.h),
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
                                                            invoiceData
                                                                    .invoiceUrl ??
                                                                '',
                                                            pl,
                                                            'Share');
                                                    appController
                                                        .updateUserWithoutUsingIAPFeatureCount();
                                                  } else if (isFree) {
                                                    FileStoreLocalStorageUtils
                                                        .shareReport(
                                                            context,
                                                            invoiceData
                                                                    .invoiceUrl ??
                                                                '',
                                                            pl,
                                                            'Share');
                                                  } else {
                                                    if (subActive ?? false) {
                                                      FileStoreLocalStorageUtils
                                                          .shareReport(
                                                              context,
                                                              invoiceData
                                                                      .invoiceUrl ??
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
                                                            reportURL: invoiceData
                                                                    .invoiceUrl ??
                                                                '',
                                                            btnType: 'Share',
                                                            pl: pl);
                                                    appController
                                                        .updateUserWithoutUsingIAPFeatureCount();
                                                  } else if (isFree) {
                                                    FileStoreLocalStorageUtils
                                                        .printPdf(
                                                            context: context,
                                                            reportURL: invoiceData
                                                                    .invoiceUrl ??
                                                                '',
                                                            btnType: 'Share',
                                                            pl: pl);
                                                  } else {
                                                    if (subActive ?? false) {
                                                      FileStoreLocalStorageUtils
                                                          .printPdf(
                                                              context: context,
                                                              reportURL: invoiceData
                                                                      .invoiceUrl ??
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
                                                child: Assets
                                                    .icons.icPrinterGray
                                                    .svg(height: 18, width: 18)
                                                    .paddingAll(7)),
                                            Gap(5.h),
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
                                                      invoiceData.invoiceUrl ??
                                                          '',
                                                      pl,
                                                    );
                                                    appController
                                                        .updateUserWithoutUsingIAPFeatureCount();
                                                  } else if (isFree) {
                                                    FileStoreLocalStorageUtils
                                                        .openDownloadedFile(
                                                      context,
                                                      invoiceData.invoiceUrl ??
                                                          '',
                                                      pl,
                                                    );
                                                  } else {
                                                    if (subActive ?? false) {
                                                      FileStoreLocalStorageUtils
                                                          .openDownloadedFile(
                                                        context,
                                                        invoiceData
                                                                .invoiceUrl ??
                                                            '',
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
                                                child: Assets
                                                    .icons.icPreviewGray
                                                    .svg(height: 18, width: 18)
                                                    .paddingAll(7)),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          });
                        },
                      ),
                    )
          : controller.isEstimateListLoading
              ? const HomeLoadingWidget()
              : estimateList.isEmpty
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
                      padding: EdgeInsets.symmetric(horizontal: 20.sp) +
                          EdgeInsets.only(bottom: 85.sp),
                      itemBuilder: (context, index) {
                        if (index == 8 &&
                            estimateList.length > 8 &&
                            type == Types.estimate) {
                          return Container(
                              height: 200,
                              width: Get.width,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              child: GestureDetector(
                                  onTap: () {
                                    controller.clickViewAllBtn('Estimate');
                                  },
                                  child: Lottie.asset(
                                      'assets/animation/view_all.zip')));
                        }
                        if (index == estimateList.length &&
                            estimateList.length <= 8 &&
                            type == Types.estimate) {
                          return const SizedBox.shrink();
                        }

                        EstimateData estimateData = estimateList[index];

                        return Obx(() {
                          return GestureDetector(
                            onTap: () async {
                              await adService.showInterAds(() async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CommonPreviewUpdateDeleteView(
                                      invoiceUrl:
                                          estimateData.estimateUrl ?? '',
                                      templateUrl:
                                          estimateData.templateUrl ?? '',
                                      pageType: 'Estimate',
                                      issuedate: estimateData.issueDate ??
                                          DateTime.now(),
                                      dueDate: estimateData.dueDate ??
                                          DateTime.now(),
                                      typeNumber:
                                          estimateData.estimateNumber ?? '',
                                      status: estimateData.estimateStatus ??
                                          'Unchecked',
                                      clientName:
                                          estimateData.client?.name ?? '',
                                      totalAmount:
                                          '${estimateData.total ?? 0.0}',
                                      typesData: estimateData,
                                      fromCreate: false,
                                    ),
                                  ),
                                );
                              }, AdsLabel.homeIntrestitial);
                            },
                            onLongPress: () {
                              Get.bottomSheet(
                                ActionSheet(
                                  type: type,
                                  id: estimateData.id!,
                                  status: estimateData.estimateStatus ?? '',
                                  data: estimateData,
                                  estimateData: estimateData,
                                ),
                                isScrollControlled: true,
                              );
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
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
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
                                                estimateData.client?.name ?? '',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ),
                                            Gap(10.w),
                                            Expanded(
                                              child: Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Text(
                                                  '${appController.currencySymbolOnly}${moneyFormatter(estimateData.total ?? 0)}',
                                                  // '${appController.currencySymbolOnly}${estimateData.total?.toStringAsFixed(2) ?? 0}',
                                                  style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor: AppColors()
                                                        .dynamicThemeColor,
                                                  ),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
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
                                                estimateData.estimateNumber ??
                                                    '',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyles.medium(
                                                  16.sp,
                                                  fontColor:
                                                      AppColors.grey929da9,
                                                ),
                                              ),
                                            ),
                                            if (estimateData.dueDate != null)
                                              Text(
                                                "Due Date: ${DateFormat('d MMM y').format(estimateData.dueDate ?? DateTime.now())}",
                                                style: TextStyles.medium(
                                                  16.sp,
                                                  fontColor:
                                                      AppColors.grey929da9,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const Gap(5),
                                      ],
                                    ),
                                  ),
                                  const Separator(
                                    color: AppColors.d9d9d9,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Row(
                                          children: [
                                            (estimateData.estimateStatus ==
                                                    'Checked')
                                                ? greenLabel(label: 'Checked')
                                                : (estimateData
                                                            .estimateStatus ==
                                                        'Unchecked')
                                                    ? yellowLabel(
                                                        label: 'Unchecked')
                                                    : draftLabel(),
                                            Gap(10.h),
                                            Text(
                                              DateFormat('d MMM y').format(
                                                  estimateData.issueDate ??
                                                      DateTime.now()),
                                              style: TextStyles.medium(14.sp,
                                                  fontColor: AppColors.c545454),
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
                                                      estimateData
                                                              .estimateUrl ??
                                                          '',
                                                      pl,
                                                    );
                                                    appController
                                                        .updateUserWithoutUsingIAPFeatureCount();
                                                  } else if (isFree) {
                                                    FileStoreLocalStorageUtils
                                                        .shareByWhatsapp(
                                                      context,
                                                      estimateData
                                                              .estimateUrl ??
                                                          '',
                                                      pl,
                                                    );
                                                  } else {
                                                    if (subActive ?? false) {
                                                      FileStoreLocalStorageUtils
                                                          .shareByWhatsapp(
                                                        context,
                                                        estimateData
                                                                .estimateUrl ??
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
                                                child: Assets
                                                    .icons.icWhatsappGray
                                                    .svg(height: 18, width: 18)
                                                    .paddingAll(7)),
                                            Gap(5.h),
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
                                                            estimateData
                                                                    .estimateUrl ??
                                                                '',
                                                            pl,
                                                            'Share');
                                                    appController
                                                        .updateUserWithoutUsingIAPFeatureCount();
                                                  } else if (isFree) {
                                                    FileStoreLocalStorageUtils
                                                        .shareReport(
                                                            context,
                                                            estimateData
                                                                    .estimateUrl ??
                                                                '',
                                                            pl,
                                                            'Share');
                                                  } else {
                                                    if (subActive ?? false) {
                                                      FileStoreLocalStorageUtils
                                                          .shareReport(
                                                              context,
                                                              estimateData
                                                                      .estimateUrl ??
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
                                                            reportURL: estimateData
                                                                    .estimateUrl ??
                                                                '',
                                                            btnType: 'Share',
                                                            pl: pl);
                                                    appController
                                                        .updateUserWithoutUsingIAPFeatureCount();
                                                  } else if (isFree) {
                                                    FileStoreLocalStorageUtils
                                                        .printPdf(
                                                            context: context,
                                                            reportURL: estimateData
                                                                    .estimateUrl ??
                                                                '',
                                                            btnType: 'Share',
                                                            pl: pl);
                                                  } else {
                                                    if (subActive ?? false) {
                                                      FileStoreLocalStorageUtils
                                                          .printPdf(
                                                              context: context,
                                                              reportURL:
                                                                  estimateData
                                                                          .estimateUrl ??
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
                                                child: Assets
                                                    .icons.icPrinterGray
                                                    .svg(height: 18, width: 18)
                                                    .paddingAll(7)),
                                            Gap(5.h),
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
                                                      estimateData
                                                              .estimateUrl ??
                                                          '',
                                                      pl,
                                                    );
                                                    appController
                                                        .updateUserWithoutUsingIAPFeatureCount();
                                                  } else if (isFree) {
                                                    FileStoreLocalStorageUtils
                                                        .openDownloadedFile(
                                                      context,
                                                      estimateData
                                                              .estimateUrl ??
                                                          '',
                                                      pl,
                                                    );
                                                  } else {
                                                    if (subActive ?? false) {
                                                      FileStoreLocalStorageUtils
                                                          .openDownloadedFile(
                                                        context,
                                                        estimateData
                                                                .estimateUrl ??
                                                            '',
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
                                                child: Assets
                                                    .icons.icPreviewGray
                                                    .svg(height: 18, width: 18)
                                                    .paddingAll(7)),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                      },
                      separatorBuilder: (context, index) => Gap(15.sp),
                      itemCount:
                          estimateList.length < 8 ? estimateList.length : 9,
                    )),
    );
  }
}
