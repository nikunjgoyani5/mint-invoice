import 'dart:convert';

import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/firebase_config.dart';
import '../../../data/models/estimate_list_response_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_app_dialog.dart';

import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../theme/common_widget/status_label.dart';

import '../../../utils/animation_strings.dart';
import '../../../utils/app_image_viewer.dart';
import 'package:dotted_line/dotted_line.dart';
import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/all_purchase_record_model.dart';
import '../../../data/models/payment_out_model.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../../payment_out/views/create_payment_out/create_payment_out.dart';
import '../../product_list_page/views/product_details_view.dart';
import '../controllers/create_purchase_record_page_controller.dart';
import 'view_all_purchase_record.dart';

part 'edit_business_info_page_view.dart';
part 'edit_purchase_number_bottomsheet.dart';
part 'purchase_discount_tax_charge_view.dart';
part 'purchase_record_action_sheet.dart';
part 'purchase_record_create_view.dart';
part 'purchase_record_tile.dart';

class CreatePurchaseRecordPageView
    extends GetView<CreatePurchaseRecordPageController> {
  const CreatePurchaseRecordPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          child: Center(child: Assets.icons.backArrow.svg()),
          onTap: () {
            Get.back();
          },
        ),
        title: Text(
          'Purchase Order',
          style: TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
        ),
      ),
      floatingActionButton: InkWell(
        child: Assets.images.createNewDarkBtn.svg(),
        onTap: () {
          HapticFeedback.vibrate();
          Get.to(() => const PurchaseRecordCreateView(
                convertFromEstimate: false,
                argData: null,
              ));
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      backgroundColor: AppColors.webBg,
      body: GetBuilder<CreatePurchaseRecordPageController>(builder: (ctrl) {
        return StreamBuilder<AllPurchaseRecord>(
          stream: controller.purchaseDataStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text(snapshot.error.toString());
            } else if (snapshot.hasData) {
              return ListView(
                controller: controller.scrollController,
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
                          child: Assets.icons.purchaseOrder
                              .svg(color: AppColors.white),
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Total Purchase Order',
                            ),
                            Text(
                              '${appController.currencySymbolOnly}${moneyFormatter(controller.purchaseRecord?.data?.totalamount ?? 0)}',
                              // '${appController.currencySymbolOnly}${controller.purchaseRecord?.data?.totalamount?.toStringAsFixed(2) ?? 0}',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            )
                          ],
                        ),
                        titleTextStyle: TextStyles.semiBold(
                          18.sp,
                          fontColor: AppColors.white,
                        ),
                      ),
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
                          height: 80.h,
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
                                backgroundColor: AppColors().dynamicThemeColor,
                                child: Assets.icons.purchaseRecordOverviewIcon
                                    .svg(),
                              ),
                              Gap(10.w),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${appController.currencySymbolOnly} ${moneyFormatter(controller.purchaseRecord?.data?.paidAmount ?? 0)}',
                                      // '${appController.currencySymbolOnly} ${controller.purchaseRecord?.data?.paidAmount.toStringAsFixed(2) ?? 0}',
                                      style: TextStyles.semiBold(14.sp),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      'Payment Clear',
                                      style: TextStyles.medium(12.sp,
                                          fontColor: AppColors.grey929da9),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ).paddingSymmetric(horizontal: 15.w, vertical: 10.h),
                        ),
                      ),
                      Gap(20.w),
                      Expanded(
                        child: Container(
                          height: 80.h,
                          decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10.r),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppColors.tileBoxShadow,
                                  spreadRadius: 0,
                                  blurRadius: 0,
                                  offset: Offset(0, 3),
                                ),
                              ]),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 20.r,
                                backgroundColor: AppColors().dynamicThemeColor,
                                child: Assets.icons.unclear.svg(),
                              ),
                              Gap(10.w),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${appController.currencySymbolOnly} ${moneyFormatter(controller.purchaseRecord?.data?.dueAmount ?? 0)}',
                                      // '${appController.currencySymbolOnly} ${controller.purchaseRecord?.data?.dueAmount.toStringAsFixed(2) ?? 0}',
                                      style: TextStyles.semiBold(14.sp),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      'Payment Unclear',
                                      style: TextStyles.medium(12.sp,
                                          fontColor: AppColors.grey929da9),
                                      maxLines: 2,
                                      overflow: TextOverflow.clip,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ).paddingSymmetric(horizontal: 15.w, vertical: 10.h),
                        ),
                      )
                    ],
                  ).paddingSymmetric(horizontal: 20.w),
                  Gap(20.h),
                  if (controller
                          .purchaseRecord?.data?.purchaseData?.isNotEmpty ??
                      false)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: 'HISTORY',
                            children: [
                              TextSpan(
                                text: ' & CREATE',
                                style: TextStyles.semiBold(16.sp),
                              ),
                            ],
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                        ).paddingSymmetric(horizontal: 18.w),
                        if (controller.purchaseRecord!.data != null &&
                            controller.purchaseRecord!.data!.purchaseData!
                                    .length >=
                                3)
                          InkWell(
                            onTap: () {
                              Get.to(
                                () => const ViewAllPurchaseRecord(
                                    // purchaseRecordData:
                                    //     ctrl.purchaseRecord!.data!.purchaseData!,
                                    ),
                              );
                            },
                            child: Text(
                              'View All',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ).paddingOnly(right: 18),
                          )
                      ],
                    ),
                  Gap(20.h),
                  const PurchaseRecordTileView()
                      .paddingSymmetric(horizontal: 18.w),
                  Gap(80.h),
                ],
              );
            } else {
              controller.getAllPurchaseRecord();
              return const Center(
                  child: SizedBox(
                      height: 50,
                      width: 50,
                      child: CircularProgressIndicator()));
            }
          },
        );
      }),
    );
  }
}
