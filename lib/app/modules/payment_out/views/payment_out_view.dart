import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import 'package:dotted_line/dotted_line.dart';
import '../../../../exports.dart';
import '../../../data/models/payment_out_model.dart';
import '../controllers/payment_out_controller.dart';

part 'payment_out_action_sheet.dart';

part 'view_all_payment_out.dart';

class PaymentOutView extends GetView<PaymentOutController> {
  const PaymentOutView({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Payment Out',
          style: TextStyles.semiBold(
            20.spMax,
            fontColor: AppColors.blueShade2nd,
          ),
        ),
      ),
      // floatingActionButton: InkWell(
      //     borderRadius: BorderRadius.circular(35.r),
      //     onTap: () {
      //       Get.to(() => const CreatePaymentOutView());
      //     },
      //     child: Assets.images.createNewDarkBtn.svg()),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: GetBuilder<PaymentOutController>(builder: (controller) {
        return StreamBuilder<PaymentOutModel>(
          stream: controller.paymentOutDataStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            } else if (snapshot.hasData) {
              List<PaymentOutData> paymentOutList =
                  snapshot.data?.data?.data ?? [];
              return SingleChildScrollView(
                controller: controller.scrollController,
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
                            padding: EdgeInsets.all(12.sp),
                            child: Assets.icons.paymentOut
                                .svg(color: AppColors.white),
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Total Payment Out'),
                              Text(
                                '${appController.currencySymbolOnly} ${moneyFormatter(snapshot.data?.data?.totalamount ?? 0)}',
                                // '${appController.currencySymbolOnly} ${snapshot.data?.data?.totalamount?.toStringAsFixed(2) ?? 0}',
                                style: TextStyles.semiBold(
                                  18.sp,
                                  fontColor: AppColors().dynamicThemeColor,
                                ),
                              ),
                            ],
                          ),
                          titleTextStyle: TextStyles.bold(
                            18.sp,
                            fontColor: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                    Gap(33.h),
                    (paymentOutList.isNotEmpty)
                        ? Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            child: Row(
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
                                        fontColor:
                                            AppColors().dynamicThemeColor),
                                  ),
                                ),
                                if (paymentOutList.length >= 3)
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => const ViewAllPaymentOut());
                                    },
                                    child: Text(
                                      'View All',
                                      style: TextStyles.semiBold(18.sp,
                                          fontColor:
                                              AppColors().dynamicThemeColor),
                                    ),
                                  )
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                    Gap(10.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: (paymentOutList.isNotEmpty)
                          ? ListView.separated(
                              shrinkWrap: true,
                              itemCount: paymentOutList.length > 3
                                  ? 3
                                  : paymentOutList.length,
                              physics: const NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) => Gap(10.h),
                              itemBuilder: (BuildContext context, int index) {
                                PaymentOutData data = paymentOutList[index];
                                return GestureDetector(
                                  onLongPress: () {
                                    controller.onLongPressPaymentOut(
                                        data: data);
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                              top: 16.h,
                                              left: 18.w,
                                              right: 18.w),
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
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.blueShade2nd,
                                                  ),
                                                ),
                                              ),
                                              Gap(10.w),
                                              Expanded(
                                                child: Text(
                                                  '${appController.currencySymbol} ${moneyFormatter(double.parse(data.amount.toString()))}',
                                                  // '${appController.currencySymbol} : ${data.amount ?? 0}',
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.end,
                                                  style: TextStyles.semiBold(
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
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  data.paymentOutNumber ?? '',
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyles.medium(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                DateFormat('d MMMM y').format(
                                                    data.createdAt ??
                                                        DateTime.now()),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyles.medium(
                                                  16.sp,
                                                  fontColor:
                                                      AppColors.grey929da9,
                                                ),
                                              ),
                                            ],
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
                                              bottom: 16.h),
                                          child: GestureDetector(
                                            onTap: () async {
                                              await adService.showInterAds(
                                                  () async {
                                                controller
                                                    .onPressesSendPaymentDetails(
                                                  payOutNumber:
                                                      data.paymentOutNumber ??
                                                          '',
                                                  amount: data.amount ?? '',
                                                  date: data.createdAt ??
                                                      DateTime.now(),
                                                );
                                              },
                                                  AdsLabel
                                                      .paymentOutIntrestitial);
                                            },
                                            child: Assets
                                                .icons.sendPaymentDetail
                                                .svg(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )
                          : Center(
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
                            ),
                    ),
                    Gap(10.h),
                  ],
                ),
              );
            } else {
              controller.getAllPaymentOut();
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
