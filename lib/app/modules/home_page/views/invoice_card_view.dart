import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/estimate_list_response_model.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/status_label.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../controllers/home_page_controller.dart';
import 'action_sheet.dart';
import 'home_loading_widget.dart';

class InvoiceCardView extends StatelessWidget {
  final Types type;
  final List<InvoiceData> invoiceList;
  final List<EstimateData> estimateList;

  const InvoiceCardView(
      {super.key,
      required this.type,
      required this.invoiceList,
      required this.estimateList});

  @override
  Widget build(BuildContext context) {
    return (type == Types.invoice)
        ? GetBuilder<AppController>(builder: (controller) {
            return appController.isBusinessListLoading
                ? const HomeLoadingWidget()
                : invoiceList.isEmpty
                    ? Center(
                        child: Text(
                          'No Data Found',
                          style: TextStyles.semiBold(16.sp),
                        ),
                      )
                    : SizedBox(
                        height: 278.h,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          separatorBuilder: (context, index) => Gap(16.sp),
                          itemCount: invoiceList.length < 8
                              ? invoiceList.length + 1
                              : 9,
                          padding: EdgeInsets.symmetric(horizontal: 20.sp),
                          itemBuilder: (context, index) {
                            if (index == 8 &&
                                invoiceList.length > 8 &&
                                type == Types.invoice) {
                              return Container(
                                  height: 245.h,
                                  width: 150.w,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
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

                            return Obx(() {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Assets.images.invoiceCardTop.svg(),
                                  GestureDetector(
                                    onTap: () async {
                                      await adService.showInterAds(() async {
                                        await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    CommonPreviewUpdateDeleteView(
                                                      invoiceUrl:
                                                          invoiceList[index]
                                                              .invoiceUrl,
                                                      templateUrl:
                                                          invoiceList[index]
                                                              .templateUrl,
                                                      pageType: 'Invoice',
                                                      issuedate:
                                                          invoiceList[index]
                                                                  .issueDate ??
                                                              DateTime.now(),
                                                      dueDate:
                                                          invoiceList[index]
                                                                  .dueDate ??
                                                              DateTime.now(),
                                                      typeNumber: invoiceList[
                                                                  index]
                                                              .invoiceNumber ??
                                                          '',
                                                      status: invoiceList[index]
                                                              .invoiceStatus ??
                                                          'Unpaid',
                                                      clientName: invoiceList[
                                                                      index]
                                                                  .client ==
                                                              null
                                                          ? ''
                                                          : invoiceList[index]
                                                                  .client
                                                                  ?.name ??
                                                              '',
                                                      totalAmount: invoiceList[
                                                                  index]
                                                              .total
                                                              ?.toString() ??
                                                          '0',
                                                      typesData:
                                                          invoiceList[index],
                                                      fromCreate: false,
                                                    )));
                                      }, AdsLabel.homeIntrestitial);
                                    },
                                    onLongPress: () {
                                      Get.bottomSheet(
                                        ActionSheet(
                                          type: type,
                                          id: invoiceList[index].id ?? '',
                                          status: invoiceList[index]
                                                  .invoiceStatus ??
                                              'Unpaid',
                                          data: invoiceList[index],
                                          invoiceData: invoiceList[index],
                                        ),
                                        isScrollControlled: true,
                                      );
                                    },
                                    child: Container(
                                      width: 150.w,
                                      padding:
                                          EdgeInsets.symmetric(vertical: 10.sp),
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius:
                                            BorderRadius.circular(10.r),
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
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    (invoiceList[index]
                                                                .invoiceStatus ==
                                                            'Paid')
                                                        ? greenLabel(
                                                            label: 'Paid')
                                                        : (invoiceList[index]
                                                                    .invoiceStatus ==
                                                                'Unpaid')
                                                            ? yellowLabel(
                                                                label: 'Unpaid')
                                                            : (invoiceList[index]
                                                                        .invoiceStatus ==
                                                                    'OverDue')
                                                                ? redLabel(
                                                                    label:
                                                                        'OverDue')
                                                                : draftLabel()
                                                  ],
                                                ),
                                                Text(
                                                    invoiceList[index].client ==
                                                            null
                                                        ? ''
                                                        : invoiceList[index]
                                                                .client
                                                                ?.name ??
                                                            '',
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style:
                                                        TextStyles.bold(16.sp)),
                                                Gap(2.h),
                                                Text(
                                                  invoiceList[index]
                                                          .invoiceNumber ??
                                                      '',
                                                  // '${type == Types.invoice ? "Invoice" : "Estimate"} Number : ${invoiceList[dataIndex]!.invoiceNumber ?? "XYZ"}',
                                                  style: TextStyles.medium(
                                                      14.sp,
                                                      fontColor:
                                                          AppColors.grey929da9),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Gap(8.h),
                                                Text(
                                                  '${appController.currencySymbolOnly}${moneyFormatter(invoiceList[index].total ?? 0)}',
                                                  // '${appController.currencySymbolOnly}${invoiceList[index].total?.toStringAsFixed(2) ?? 0}',
                                                  style: TextStyles.semiBold(
                                                      16.sp,
                                                      fontColor: AppColors()
                                                          .dynamicThemeColor),
                                                  maxLines: 2,
                                                ),
                                                Text(
                                                    DateFormat('MMM dd, yyyy')
                                                        .format(invoiceList[
                                                                    index]
                                                                .issueDate ??
                                                            DateTime.now()),
                                                    style: TextStyles.medium(
                                                        12.sp,
                                                        fontColor: AppColors
                                                            .grey929da9)),
                                              ],
                                            ),
                                          ),
                                          Gap(10.h),
                                          const Separator(
                                            color: AppColors.d9d9d9,
                                          ),
                                          Gap(8.h),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        invoiceList[index]
                                                                    .dueDate !=
                                                                null
                                                            ? DateFormat(
                                                                    'MMM dd, yyyy')
                                                                .format(invoiceList[
                                                                            index]
                                                                        .dueDate ??
                                                                    DateTime
                                                                        .now())
                                                            : '',
                                                        style: TextStyles.medium(
                                                            12.sp,
                                                            fontColor: AppColors
                                                                .c545454),
                                                      ),
                                                    ),
                                                    Gap(10.h),
                                                    Expanded(
                                                      child: Text(
                                                        (invoiceList[index]
                                                                        .dueDate ??
                                                                    DateTime
                                                                        .now())
                                                                .difference(
                                                                    DateTime
                                                                        .now())
                                                                .inDays
                                                                .isNegative
                                                            ? 'Due ${(invoiceList[index].dueDate ?? DateTime.now()).difference(DateTime.now()).inDays.abs()} Days Ago'
                                                            : 'Due in ${(invoiceList[index].dueDate ?? DateTime.now()).difference(DateTime.now()).inDays} Days',

                                                        // 'Due in ${invoiceList[index].dueDate!.difference(DateTime.now()).inDays} Days',
                                                        style:
                                                            TextStyles.medium(
                                                          12.sp,
                                                          fontColor: AppColors()
                                                              .dynamicThemeColor,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Gap(5.h),
                                                Text(
                                                  'Due Amount : ${appController.currencySymbolOnly}${moneyFormatter(invoiceList[index].dueAmount ?? 0)}',
                                                  // 'Due Amount : ${appController.currencySymbolOnly}${invoiceList[index].dueAmount ?? 0}',
                                                  style: TextStyles.medium(
                                                      12.sp,
                                                      fontColor: AppColors
                                                          .blueShade2nd),
                                                  maxLines: 2,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            });
                          },
                        ),
                      );
          })
        : GetBuilder<HomePageController>(builder: (controller) {
            return controller.isEstimateListLoading
                ? const HomeLoadingWidget()
                : estimateList.isEmpty
                    ? Center(
                        child: Text(
                          'No Data Found',
                          style: TextStyles.semiBold(16.sp),
                        ),
                      )
                    : SizedBox(
                        height: 300.h,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount:
                              estimateList.length < 8 ? estimateList.length : 9,
                          separatorBuilder: (context, index) => Gap(16.sp),
                          padding: EdgeInsets.symmetric(horizontal: 20.sp),
                          itemBuilder: (context, index) {
                            if (index == 8 &&
                                estimateList.length > 8 &&
                                type == Types.estimate) {
                              return Container(
                                  height: 300.h,
                                  width: 150.w,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: BoxDecoration(
                                    // color: AppColors.white,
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

                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Assets.images.invoiceCardTop.svg(),
                                GestureDetector(
                                  onTap: () async {
                                    await adService.showInterAds(() async {
                                      await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  CommonPreviewUpdateDeleteView(
                                                    invoiceUrl:
                                                        estimateList[index]
                                                            .estimateUrl,
                                                    templateUrl:
                                                        estimateList[index]
                                                                .templateUrl ??
                                                            '',
                                                    pageType: 'Estimate',
                                                    issuedate:
                                                        estimateList[index]
                                                                .issueDate ??
                                                            DateTime.now(),
                                                    dueDate: estimateList[index]
                                                            .dueDate ??
                                                        DateTime.now(),
                                                    typeNumber: estimateList[
                                                                index]
                                                            .estimateNumber ??
                                                        '',
                                                    status: estimateList[index]
                                                            .estimateStatus ??
                                                        'Unchecked',
                                                    clientName:
                                                        estimateList[index]
                                                                .client
                                                                ?.name ??
                                                            '',
                                                    totalAmount:
                                                        estimateList[index]
                                                                .total
                                                                ?.toString() ??
                                                            '0',
                                                    typesData:
                                                        estimateList[index],
                                                    fromCreate: false,
                                                  )));
                                    }, AdsLabel.homeIntrestitial);
                                  },
                                  onLongPress: () {
                                    Get.bottomSheet(
                                      ActionSheet(
                                        type: type,
                                        id: estimateList[index].id ?? '',
                                        status: estimateList[index]
                                                .estimateStatus ??
                                            'Unchecked',
                                        data: estimateList[index],
                                        estimateData: estimateList[index],
                                      ),
                                      isScrollControlled: true,
                                    );
                                  },
                                  child: Container(
                                    width: 150.w,
                                    padding:
                                        EdgeInsets.symmetric(vertical: 10.h),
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
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  (estimateList[index]
                                                              .estimateStatus ==
                                                          'Checked')
                                                      ? greenLabel(
                                                          label: 'Checked')
                                                      : (estimateList[index]
                                                                  .estimateStatus ==
                                                              'Unchecked')
                                                          ? yellowLabel(
                                                              label:
                                                                  'Unchecked')
                                                          : draftLabel(),
                                                ],
                                              ),
                                              Text(
                                                  estimateList[index].client ==
                                                          null
                                                      ? ''
                                                      : estimateList[index]
                                                              .client
                                                              ?.name ??
                                                          '',
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style:
                                                      TextStyles.bold(16.sp)),
                                              Gap(2.h),
                                              Text(
                                                estimateList[index]
                                                        .estimateNumber ??
                                                    '',
                                                style: TextStyles.medium(14.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              Gap(10.h),
                                              Text(
                                                '${appController.currencySymbolOnly}${moneyFormatter(estimateList[index].total ?? 0)}',
                                                // '${appController.currencySymbolOnly}${estimateList[index].total?.toStringAsFixed(2) ?? 0}',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor: AppColors()
                                                        .dynamicThemeColor),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              Text(
                                                  DateFormat('MMM d, y').format(
                                                      estimateList[index]
                                                              .issueDate ??
                                                          DateTime.now()),
                                                  style: TextStyles.medium(
                                                      12.sp,
                                                      fontColor: AppColors
                                                          .grey929da9)),
                                            ],
                                          ),
                                        ),
                                        Gap(10.h),
                                        const Separator(
                                          color: AppColors.d9d9d9,
                                        ),
                                        Gap(10.sp),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      estimateList[index]
                                                                  .dueDate !=
                                                              null
                                                          ? DateFormat(
                                                                  'MMM d, y')
                                                              .format(estimateList[
                                                                          index]
                                                                      .dueDate ??
                                                                  DateTime
                                                                      .now())
                                                          : '',
                                                      style: TextStyles.medium(
                                                          12.sp,
                                                          fontColor: AppColors
                                                              .c545454),
                                                    ),
                                                  ),
                                                  Gap(10.sp),
                                                  Expanded(
                                                    child: Text(
                                                      'Due in ${(estimateList[index].dueDate ?? DateTime.now()).difference(DateTime.now()).inDays} Days',
                                                      style: TextStyles.medium(
                                                        12.sp,
                                                        fontColor: AppColors()
                                                            .dynamicThemeColor,
                                                      ),
                                                      maxLines: 2,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Gap(5.h),
                                              Text(
                                                'Due Amount : ${appController.currencySymbol} ${moneyFormatter(estimateList[index].total ?? 0)}',
                                                // 'Due Amount : ${appController.currencySymbol} ${estimateList[index].total ?? 0}',
                                                style: TextStyles.medium(12.sp,
                                                    fontColor:
                                                        AppColors.blueShade2nd),
                                                maxLines: 2,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
          });
  }
}
