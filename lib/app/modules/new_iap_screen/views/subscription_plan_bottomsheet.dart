import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../../utils/firebase_events.dart';
import '../../privacy_policy_page/privacy_policy_page.dart';
import '../../terms_of_use_page/terms_of_use_page.dart';
import '../controllers/new_iap_screen_controller.dart';

class SubscriptionPlanBottomSheet extends StatelessWidget {
  SubscriptionPlanBottomSheet({super.key});
  final NewIapScreenController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: false);
    return CommonBottomSheet(
      canCancel: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: GetBuilder<NewIapScreenController>(builder: (ctrl) {
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Subscription Plan',
                    style: TextStyles.semiBold(
                      20.sp,
                      fontColor: AppColors.black,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      FirebaseEvents.setFirebaseEvent(
                          'new_subscription_select_plan_close_event', {});
                      Get.back();
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              Gap(20.h),
              Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 20.h),
                    child: commonTile(
                      height: 95.h,
                      bgColor: (controller.isYearlySelected)
                          ? AppColors.green.withOpacity(0.1)
                          : AppColors.white,
                      borderColor: (controller.isYearlySelected)
                          ? AppColors.green
                          : AppColors.webStock,
                      onPressed: () {
                        FirebaseEvents.setFirebaseEvent(
                            'new_subscription_yearly_sub_event', {});
                        controller.isYearlySelected = true;
                        controller.isWeeklySelected = false;
                        controller.isMonthlySelected = false;
                        controller.update();
                      },
                      padding: EdgeInsets.only(left: 20.w, right: 20.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Yearly Subscription',
                                  style: TextStyles.semiBold(
                                    17.sp,
                                    fontColor: (controller.isYearlySelected)
                                        ? AppColors.blueShade2nd
                                        : AppColors.grey929da9,
                                  ),
                                ),
                                Gap(10.h),
                                (RevenueCatService.silverYearlyPackage
                                            ?.introductoryPrice ==
                                        null)
                                    ? Text(
                                        RevenueCatService.silverYearlyPackage
                                                ?.priceString ??
                                            '0',
                                        style: TextStyles.semiBold(18.sp,
                                            fontColor:
                                                (controller.isYearlySelected)
                                                    ? AppColors.green
                                                    : AppColors.grey929da9),
                                      )
                                    : Row(
                                        children: [
                                          Text(
                                            '${RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString}',
                                            style: TextStyles.semiBold(18.sp,
                                                fontColor: (controller
                                                        .isYearlySelected)
                                                    ? AppColors.green
                                                    : AppColors.grey929da9),
                                          ),
                                          Gap(15.w),
                                          Text(
                                            RevenueCatService
                                                    .silverYearlyPackage
                                                    ?.priceString ??
                                                '0',
                                            style: TextStyles.medium(
                                              16.sp,
                                              fontColor: AppColors.grey929da9,
                                              decoration:
                                                  TextDecoration.lineThrough,
                                            ),
                                          ),
                                        ],
                                      )
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              (RevenueCatService.silverYearlyPackage
                                          ?.introductoryPrice !=
                                      null)
                                  ? Text(
                                      '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString ?? '0')?.group(0) ?? '0') / 52).toStringAsFixed(2)}/Week',
                                      style: TextStyles.semiBold(
                                        14.sp,
                                        fontColor: (controller.isYearlySelected)
                                            ? AppColors.blueShade2nd
                                            : AppColors.grey929da9,
                                      ),
                                    )
                                  : Text(
                                      '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${((RevenueCatService.silverYearlyPackage?.price ?? 0) / 52).toStringAsFixed(2)} / Week',
                                      style: TextStyles.semiBold(
                                        14.sp,
                                        fontColor: (controller.isYearlySelected)
                                            ? AppColors.blueShade2nd
                                            : AppColors.grey929da9,
                                      ),
                                    ),
                              Gap(8.w),
                              Icon(
                                (controller.isYearlySelected)
                                    ? Icons.radio_button_checked
                                    : Icons.radio_button_off,
                                size: 25.sp,
                                color: (controller.isYearlySelected)
                                    ? AppColors.green
                                    : AppColors.grey929da9,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (RevenueCatService
                          .silverYearlyPackage?.introductoryPrice !=
                      null)
                    Positioned(
                      top: 5,
                      right: 25.w,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        height: 30.h,
                        width: 140.w,
                        alignment: Alignment.center,
                        child: Text(
                          '*Save ${(100 - double.parse((((RevenueCatService.silverYearlyPackage?.introductoryPrice?.price ?? 0) * 100) / (RevenueCatService.silverYearlyPackage?.price ?? 0)).toStringAsFixed(0))).toStringAsFixed(2)}%',
                          style: TextStyles.semiBold(16.sp,
                              fontColor: AppColors.white),
                        ),
                      ),
                    ),
                ],
              ),
              Gap(20.h),
              // commonTile(
              //   bgColor: (controller.isMonthlySelected)
              //       ? AppColors.green.withOpacity(0.1)
              //       : AppColors.white,
              //   borderColor: (controller.isMonthlySelected)
              //       ? AppColors.green
              //       : AppColors.webStock,
              //   onPressed: () {
              //     controller.isYearlySelected = false;
              //     controller.isMonthlySelected = true;
              //     controller.update();
              //   },
              //   padding: EdgeInsets.only(left: 20.w, right: 20.w),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       Column(
              //         mainAxisSize: MainAxisSize.min,
              //         crossAxisAlignment: CrossAxisAlignment.start,
              //         children: [
              //           Text(
              //             'Monthly Plan',
              //             style: TextStyles.semiBold(
              //               18.sp,
              //               fontColor: (controller.isMonthlySelected)
              //                   ? AppColors.blueShade2nd
              //                   : AppColors.grey929da9,
              //             ),
              //           ),
              //           Gap(8.h),
              //           Text.rich(
              //             TextSpan(
              //               text:
              //                   '${RevenueCatService.silverMonthlyPackage?.currencyCode ?? ''} ${double.parse(RevenueCatService.silverMonthlyPackage?.price.toStringAsFixed(2) ?? '0')}',
              //               children: <InlineSpan>[
              //                 TextSpan(
              //                   text: ' / Month',
              //                   style: TextStyles.semiBold(
              //                     18.sp,
              //                     fontColor: (controller.isMonthlySelected)
              //                         ? AppColors.blueShade2nd
              //                         : AppColors.grey929da9,
              //                   ),
              //                 ),
              //               ],
              //             ),
              //             style: TextStyles.semiBold(
              //               20.sp,
              //               fontColor: (controller.isMonthlySelected)
              //                   ? AppColors.green
              //                   : AppColors.grey929da9,
              //             ),
              //             textAlign: TextAlign.center,
              //           )
              //         ],
              //       ),
              //       Icon(
              //         (controller.isMonthlySelected)
              //             ? Icons.radio_button_checked
              //             : Icons.radio_button_off,
              //         size: 22.sp,
              //         color: (controller.isMonthlySelected)
              //             ? AppColors.green
              //             : AppColors.grey929da9,
              //       ),
              //     ],
              //   ),
              // ),

              commonTile(
                height:
                    (RevenueCatService.silverWeeklyPackage?.introductoryPrice !=
                            null)
                        ? 105.h
                        : 95.h,
                bgColor: (controller.isWeeklySelected)
                    ? AppColors.green.withOpacity(0.1)
                    : AppColors.white,
                borderColor: (controller.isWeeklySelected)
                    ? AppColors.green
                    : AppColors.webStock,
                onPressed: () {
                  FirebaseEvents.setFirebaseEvent(
                      'new_subscription_weekly_sub_event', {});
                  controller.isWeeklySelected = true;
                  controller.isYearlySelected = false;
                  controller.isMonthlySelected = false;
                  controller.update();
                },
                padding: EdgeInsets.only(left: 20.w, right: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Weekly Subscription',
                            style: TextStyles.semiBold(
                              17.sp,
                              fontColor: (controller.isWeeklySelected)
                                  ? AppColors.blueShade2nd
                                  : AppColors.grey929da9,
                            ),
                          ),
                          (RevenueCatService
                                      .silverWeeklyPackage?.introductoryPrice !=
                                  null)
                              ? Gap(5.h)
                              : Gap(10.h),
                          (RevenueCatService
                                      .silverWeeklyPackage?.introductoryPrice !=
                                  null)
                              ? Text(
                                  'Free',
                                  style: TextStyles.semiBold(
                                    18.sp,
                                    fontColor: (controller.isWeeklySelected)
                                        ? AppColors.green
                                        : AppColors.grey929da9,
                                  ),
                                )
                              : Text.rich(
                                  TextSpan(
                                    text:
                                        '${RevenueCatService.silverWeeklyPackage?.currencyCode ?? ''} ${double.parse(RevenueCatService.silverWeeklyPackage?.price.toStringAsFixed(2) ?? '0')}',
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: ' / Week',
                                        style: TextStyles.semiBold(
                                          17.sp,
                                          fontColor:
                                              (controller.isWeeklySelected)
                                                  ? AppColors.blueShade2nd
                                                  : AppColors.grey929da9,
                                        ),
                                      ),
                                    ],
                                  ),
                                  style: TextStyles.semiBold(
                                    17.sp,
                                    fontColor: (controller.isWeeklySelected)
                                        ? AppColors.green
                                        : AppColors.grey929da9,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                          Gap(5.h),
                          (RevenueCatService
                                      .silverWeeklyPackage?.introductoryPrice !=
                                  null)
                              ? Text(
                                  '3-Days Free Trial, then ${RevenueCatService.silverWeeklyPackage?.currencyCode ?? ''} ${(RevenueCatService.silverWeeklyPackage?.price ?? 0).toStringAsFixed(2)}/Week',
                                  style: TextStyles.semiBold(
                                    14.sp,
                                    fontColor: AppColors.grey929da9,
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        // Text(
                        //   '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${((RevenueCatService.silverYearlyPackage?.price ?? 0) / 12).toStringAsFixed(2)} / Month',
                        //   style: TextStyles.semiBold(
                        //     14.sp,
                        //     fontColor: (controller.isWeeklySelected)
                        //         ? AppColors.blueShade2nd
                        //         : AppColors.grey929da9,
                        //   ),
                        // ),
                        // Gap(8.w),
                        Icon(
                          (controller.isWeeklySelected)
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          size: 25.sp,
                          color: (controller.isWeeklySelected)
                              ? AppColors.green
                              : AppColors.grey929da9,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Gap(20.h),
              CommonButton(
                height: 70.h,
                onPressed: () async {
                  Get.back();
                  if (controller.isYearlySelected) {
                    if (isFree) {
                      alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverYearlyPlan(
                            pl, controller.page ?? 'Home');
                      }
                    }
                  } else if (controller.isWeeklySelected) {
                    if (isFree) {
                      alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverWeeklyPlan(
                            pl, controller.page ?? 'Home');
                      }
                    }
                  }
                },
                widget: Text(
                  'CONTINUE',
                  style: TextStyles.semiBold(
                    26.sp,
                    fontColor: AppColors.white,
                  ),
                ),
              ).paddingSymmetric(horizontal: 14.w),
              Gap(20.h),
              Text(
                'Auto-renew, can be canceled at any time',
                style: TextStyles.semiBold(
                  16.sp,
                  fontColor: AppColors.grey929da9,
                ),
              ),
              Gap(4.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => const TermsOfUsePage());
                    },
                    child: Text(
                      'Terms & Conditions',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.green),
                    ),
                  ),
                  Container(
                    height: 14.h,
                    width: 1.5.w,
                    color: AppColors.green,
                    margin: EdgeInsets.symmetric(horizontal: 8.w),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => const PrivacyPolicyPage());
                    },
                    child: Text(
                      'Privacy Policy',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.green),
                    ),
                  ),
                ],
              ),
              Gap(30.h),
            ],
          );
        }),
      ),
    );
  }

  Widget commonTile({
    Color? bgColor,
    Color? borderColor,
    required Widget child,
    EdgeInsets? padding,
    double? height,
    void Function()? onPressed,
    bool isOffer = false,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: SizedBox(
        height: height ?? 100.h,
        child: Stack(
          children: [
            Container(
              height: height ?? 100.h,
              width: Get.width,
              padding: padding ?? EdgeInsets.zero,
              decoration: BoxDecoration(
                color: bgColor ?? AppColors.white,
                border: Border.all(
                  color: borderColor ?? AppColors().dynamicThemeColor,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: child,
            ),
            if (isOffer)
              Positioned(
                top: 0,
                right: 40,
                child: Container(
                  height: 22.h,
                  width: 100.w,
                  decoration: BoxDecoration(
                      color: AppColors().dynamicThemeColor,
                      borderRadius: BorderRadius.circular(30.r)),
                  child: Center(
                    child: Text(
                      'BEST OFFER',
                      style:
                          TextStyles.medium(14.sp, fontColor: AppColors.white),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
