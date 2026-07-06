import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../../utils/firebase_events.dart';
import '../controllers/fourth_ips_screen_controllers.dart';

class FourthIpaScreenView extends GetView<FourthIapScreenController> {
  const FourthIpaScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<FourthIapScreenController>(builder: (controller) {
      final current = controller.items[controller.currentIndex];
      return Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      decoration: const BoxDecoration(
                          color: AppColors.iapBackgrondColor),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Gap(10.h),
                          Container(
                            width: 170.w,
                            padding: EdgeInsets.symmetric(
                                horizontal: 10.w, vertical: 10.h),
                            decoration: BoxDecoration(
                                color: AppColors.forthIAPGreen,
                                borderRadius: BorderRadius.circular(50.r)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Premium',
                                  style: TextStyles.semiBold(18.sp,
                                      fontColor: AppColors.white),
                                ),
                                Gap(10.w),
                                Assets.icons.premiumNew.svg(height: 20.h),
                              ],
                            ),
                          ),
                          Gap(30.h),
                          AnimatedOpacity(
                            opacity: controller.opacity,
                            duration: const Duration(milliseconds: 800),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  current['text']!,
                                  style: TextStyles.bold(25.sp),
                                  textAlign: TextAlign.center,
                                ),
                                Gap(20.h),
                                Image.asset(current['image']!, height: 200),
                              ],
                            ),
                          ),
                          // Gap(20.h),
                          commonTile(
                            height: (RevenueCatService.silverWeeklyPackage
                                        ?.introductoryPrice !=
                                    null)
                                ? 105.h
                                : 95.h,
                            bgColor: AppColors.white,
                            borderColor: (controller.isWeeklySelected)
                                ? AppColors.forthIAPGreen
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Start with Weekly',
                                        style: TextStyles.semiBold(
                                          18.sp,
                                          fontColor:
                                              (controller.isWeeklySelected)
                                                  ? AppColors.blueShade2nd
                                                  : AppColors.black,
                                        ),
                                      ),
                                      Gap(10.h),
                                      (RevenueCatService.silverWeeklyPackage
                                                  ?.introductoryPrice ==
                                              null)
                                          ? Text(
                                              '3-Days Free Trial, then ${RevenueCatService.silverWeeklyPackage?.currencyCode ?? ''} ${(RevenueCatService.silverWeeklyPackage?.price ?? 0).toStringAsFixed(2)}/Week',
                                              style: TextStyles.semiBold(
                                                14.sp,
                                                fontColor: AppColors.black,
                                              ),
                                            )
                                          : Text.rich(
                                              TextSpan(
                                                text:
                                                    '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverWeeklyPackage?.priceString ?? '0')?.group(0) ?? '0')).toStringAsFixed(2)}',
                                                children: <InlineSpan>[
                                                  TextSpan(
                                                    text: ' / Week',
                                                    style: TextStyles.semiBold(
                                                      16.sp,
                                                      fontColor: (controller
                                                              .isWeeklySelected)
                                                          ? AppColors
                                                              .blueShade2nd
                                                          : AppColors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              style: TextStyles.semiBold(
                                                18.sp,
                                                fontColor: (controller
                                                        .isWeeklySelected)
                                                    ? AppColors.forthIAPGreen
                                                    : AppColors.black,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                    ],
                                  ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    (RevenueCatService.silverWeeklyPackage
                                                ?.introductoryPrice ==
                                            null)
                                        ? Text(
                                            'Free',
                                            style: TextStyles.semiBold(
                                              18.sp,
                                              fontColor: AppColors.black,
                                            ),
                                          )
                                        : Text.rich(
                                            TextSpan(
                                              text: RevenueCatService
                                                      .silverWeeklyPackage
                                                      ?.priceString ??
                                                  '0',
                                            ),
                                            style: TextStyles.semiBold(
                                              17.sp,
                                              fontColor: AppColors.black,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                    Gap(5.h),
                                    Text(
                                      'Basic',
                                      style: TextStyles.medium(18.sp),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 20.h),
                                child: commonTile(
                                  height: 95.h,
                                  bgColor: AppColors.white,
                                  borderColor: (controller.isYearlySelected)
                                      ? AppColors.forthIAPGreen
                                      : AppColors.webStock,
                                  onPressed: () {
                                    FirebaseEvents.setFirebaseEvent(
                                        'new_subscription_yearly_sub_event',
                                        {});
                                    controller.isYearlySelected = true;
                                    controller.isWeeklySelected = false;
                                    controller.isMonthlySelected = false;
                                    controller.update();
                                  },
                                  padding:
                                      EdgeInsets.only(left: 20.w, right: 20.w),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Save with Yearly',
                                              style: TextStyles.semiBold(
                                                18.sp,
                                                fontColor: (controller
                                                        .isYearlySelected)
                                                    ? AppColors.blueShade2nd
                                                    : AppColors.black,
                                              ),
                                            ),
                                            Gap(10.h),
                                            (RevenueCatService
                                                        .silverYearlyPackage
                                                        ?.introductoryPrice !=
                                                    null)
                                                ? Text.rich(
                                                    TextSpan(
                                                      text:
                                                          '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString ?? '0')?.group(0) ?? '0') / 52).toStringAsFixed(2)}',
                                                      children: <InlineSpan>[
                                                        TextSpan(
                                                          text: ' / Week',
                                                          style: TextStyles
                                                              .semiBold(
                                                            16.sp,
                                                            fontColor: (controller
                                                                    .isYearlySelected)
                                                                ? AppColors
                                                                    .blueShade2nd
                                                                : AppColors
                                                                    .black,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    style: TextStyles.semiBold(
                                                      18.sp,
                                                      fontColor: (controller
                                                              .isYearlySelected)
                                                          ? AppColors
                                                              .forthIAPGreen
                                                          : AppColors.black,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  )
                                                : Text.rich(
                                                    TextSpan(
                                                      text:
                                                          '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${((RevenueCatService.silverYearlyPackage?.price ?? 0) / 52).toStringAsFixed(2)}',
                                                      children: <InlineSpan>[
                                                        TextSpan(
                                                          text: ' / Week',
                                                          style: TextStyles
                                                              .semiBold(
                                                            16.sp,
                                                            fontColor: (controller
                                                                    .isYearlySelected)
                                                                ? AppColors
                                                                    .blueShade2nd
                                                                : AppColors
                                                                    .black,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    style: TextStyles.semiBold(
                                                      18.sp,
                                                      fontColor: (controller
                                                              .isYearlySelected)
                                                          ? AppColors
                                                              .forthIAPGreen
                                                          : AppColors.black,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Gap(8.w),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              (RevenueCatService
                                                          .silverYearlyPackage
                                                          ?.introductoryPrice ==
                                                      null)
                                                  ? Text(
                                                      RevenueCatService
                                                              .silverYearlyPackage
                                                              ?.priceString ??
                                                          '0',
                                                      style: TextStyles.semiBold(
                                                          18.sp,
                                                          fontColor: (controller
                                                                  .isYearlySelected)
                                                              ? AppColors
                                                                  .forthIAPGreen
                                                              : AppColors
                                                                  .black),
                                                    )
                                                  : Row(
                                                      children: [
                                                        Text(
                                                          '${RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString}',
                                                          style: TextStyles.semiBold(
                                                              18.sp,
                                                              fontColor: (controller
                                                                      .isYearlySelected)
                                                                  ? AppColors
                                                                      .forthIAPGreen
                                                                  : AppColors
                                                                      .black),
                                                        ),
                                                        Gap(15.w),
                                                        Text(
                                                          RevenueCatService
                                                                  .silverYearlyPackage
                                                                  ?.priceString ??
                                                              '0',
                                                          style:
                                                              TextStyles.medium(
                                                            16.sp,
                                                            fontColor:
                                                                AppColors.black,
                                                            decoration:
                                                                TextDecoration
                                                                    .lineThrough,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                              Gap(5.h),
                                              Text(
                                                'Popular',
                                                style: TextStyles.medium(18.sp),
                                              )
                                            ],
                                          )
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
                                      color: AppColors.forthIAPGreen,
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    height: 30.h,
                                    width: 120.w,
                                    alignment: Alignment.center,
                                    child: Text(
                                      '${(100 - double.parse((((RevenueCatService.silverYearlyPackage?.introductoryPrice?.price ?? 0) * 100) / (RevenueCatService.silverYearlyPackage?.price ?? 0)).toStringAsFixed(0))).toStringAsFixed(2)}% OFF',
                                      style: TextStyles.semiBold(16.sp,
                                          fontColor: AppColors.white),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          Gap(20.h),
                          commonTile(
                            bgColor: AppColors.white,
                            borderColor: (controller.isMonthlySelected)
                                ? AppColors.forthIAPGreen
                                : AppColors.webStock,
                            onPressed: () {
                              controller.isWeeklySelected = false;
                              controller.isYearlySelected = false;
                              controller.isMonthlySelected = true;
                              controller.update();
                            },
                            padding: EdgeInsets.only(left: 20.w, right: 20.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Start with Monthly',
                                      style: TextStyles.semiBold(
                                        18.sp,
                                        fontColor:
                                            (controller.isMonthlySelected)
                                                ? AppColors.blueShade2nd
                                                : AppColors.black,
                                      ),
                                    ),
                                    Gap(8.h),
                                    Text.rich(
                                      TextSpan(
                                        text:
                                            '${RevenueCatService.silverMonthlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverMonthlyPackage?.priceString ?? '0')?.group(0) ?? '0') / 4).toStringAsFixed(2)}',
                                        children: <InlineSpan>[
                                          TextSpan(
                                            text: ' / Week',
                                            style: TextStyles.semiBold(
                                              16.sp,
                                              fontColor:
                                                  (controller.isMonthlySelected)
                                                      ? AppColors.blueShade2nd
                                                      : AppColors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      style: TextStyles.semiBold(
                                        18.sp,
                                        fontColor:
                                            (controller.isMonthlySelected)
                                                ? AppColors.forthIAPGreen
                                                : AppColors.black,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      RevenueCatService.silverMonthlyPackage
                                              ?.priceString ??
                                          '0',
                                      style: TextStyles.bold(18.sp),
                                    ),
                                    Gap(8.h),
                                    Text(
                                      'Standard',
                                      style: TextStyles.medium(18.sp),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                          Gap(20.h),
                          CommonButton(
                            radius: 20.r,
                            height: 70.h,
                            color: AppColors.forthIAPGreen,
                            onPressed: () async {
                              if (controller.isYearlySelected) {
                                if (isFree) {
                                  controller.alreadyPurchasedDialog();
                                } else {
                                  if (subActive ?? false) {
                                    controller.alreadyPurchasedDialog();
                                  } else {
                                    await RevenueCatService
                                        .purchaseSilverYearlyPlan(
                                            pl, controller.page ?? 'Home');
                                  }
                                }
                              } else if (controller.isWeeklySelected) {
                                if (isFree) {
                                  controller.alreadyPurchasedDialog();
                                } else {
                                  if (subActive ?? false) {
                                    controller.alreadyPurchasedDialog();
                                  } else {
                                    await RevenueCatService
                                        .purchaseSilverWeeklyPlan(
                                            pl, controller.page ?? 'Home');
                                  }
                                }
                              } else if (controller.isMonthlySelected) {
                                if (isFree) {
                                  controller.alreadyPurchasedDialog();
                                } else {
                                  if (subActive ?? false) {
                                    controller.alreadyPurchasedDialog();
                                  } else {
                                    await RevenueCatService
                                        .purchaseSilverMonthlyPlan(
                                            pl, controller.page ?? 'Home');
                                  }
                                }
                              }
                            },
                            widget: Text(
                              appController.iapScreenBtnName.toUpperCase(),
                              style: TextStyles.semiBold(
                                26.sp,
                                fontColor: AppColors.white,
                              ),
                            ),
                          ),
                          Gap(20.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Assets.icons.watch.svg(height: 20.h, width: 20.w),
                              Gap(10.w),
                              Text(
                                'CANCEL ANYTIME',
                                style: TextStyles.semiBold(20.sp),
                              )
                            ],
                          ),
                          Gap(20.h),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 12.sp, top: 7.h),
                      child: (controller.isShowCloseIcon)
                          ? IconButton(
                              onPressed: () async {
                                await adService.showInterAds(() async {
                                  await controller.onCloseTap(pl);
                                }, AdsLabel.iapBackIntrestitial);
                              },
                              icon: const Icon(Icons.close_rounded),
                              color: AppColors.grey616161.withOpacity(0.25),
                              iconSize: 30.sp,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
                Gap(20.h),
                Text(
                  'WHAT’S INCLUDED',
                  style: TextStyles.medium(18.sp),
                ),
                Gap(15.h),
                Text(
                  'Explore Plan Options',
                  style: TextStyles.bold(28.sp),
                ),
                Gap(2.h),
                Text(
                  'The Best Option for Your Needs',
                  style: TextStyles.light(16.sp),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Assets.images.explorePlan
                      .svg()
                      .paddingSymmetric(horizontal: 20.w),
                ),
                Text(
                  'Essential Tools in \nPlus Plan',
                  style: TextStyles.bold(28.sp),
                  textAlign: TextAlign.center,
                ),
                Gap(20.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  width: Get.width,
                  padding: EdgeInsets.all(20.sp),
                  decoration: BoxDecoration(
                    color: AppColors.iapBackgrondColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Assets.images.forthIap1
                          .image(height: 300.h, width: 350.w),
                      Gap(10.h),
                      Text(
                        'Make invoices\nfast & professionally',
                        style: TextStyles.regular(20.sp),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),
                Gap(20.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  width: Get.width,
                  padding: EdgeInsets.all(20.sp),
                  decoration: BoxDecoration(
                    color: AppColors.iapBackgrondColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Assets.images.forthIap2
                          .image(height: 100.h, width: 350.w),
                      Gap(10.h),
                      Text(
                        'Manage and Follow Invoice \nUpdates',
                        style: TextStyles.regular(20.sp),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),
                Gap(20.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  width: Get.width,
                  padding: EdgeInsets.all(20.sp),
                  decoration: BoxDecoration(
                    color: AppColors.iapBackgrondColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Platform.isAndroid
                          ? Assets.images.forthIap3Android.image(height: 300.h)
                          : Assets.images.forthIap3Ios.image(height: 300.h),
                      Text(
                        'Quickly Email, Print, or Send Invoices',
                        style: TextStyles.regular(20.sp),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),
                Gap(25.h),
                Text(
                  'Premium Plan: \nAll of Plus, and Then Some',
                  style: TextStyles.bold(28.sp),
                  textAlign: TextAlign.center,
                ),
                Gap(25.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  width: Get.width,
                  padding: EdgeInsets.all(20.sp),
                  decoration: BoxDecoration(
                    color: AppColors.iapPremiumBackgrondColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 175.w,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 10.h),
                        decoration: BoxDecoration(
                            color: AppColors.forthIAPGreen,
                            borderRadius: BorderRadius.circular(50.r)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Premium',
                              style: TextStyles.semiBold(20.sp,
                                  fontColor: AppColors.white),
                            ),
                            Gap(10.w),
                            Assets.icons.premiumNew.svg(height: 25.h),
                          ],
                        ),
                      ),
                      Gap(10.h),
                      Assets.images.forthIap4.image(height: 300.h),
                      Text(
                        'Stand out with premium templates',
                        style: TextStyles.regular(20.sp),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),
                Gap(20.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  width: Get.width,
                  padding: EdgeInsets.all(20.sp),
                  decoration: BoxDecoration(
                    color: AppColors.iapPremiumBackgrondColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 175.w,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 10.h),
                        decoration: BoxDecoration(
                            color: AppColors.forthIAPGreen,
                            borderRadius: BorderRadius.circular(50.r)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Premium',
                              style: TextStyles.semiBold(20.sp,
                                  fontColor: AppColors.white),
                            ),
                            Gap(10.w),
                            Assets.icons.premiumNew.svg(height: 25.h),
                          ],
                        ),
                      ),
                      Gap(10.h),
                      Assets.images.forthIap5.image(height: 300.h),
                      Text(
                        'Seal the Deal with Speedy Estimates',
                        style: TextStyles.regular(20.sp),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),
                Gap(20.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  width: Get.width,
                  padding: EdgeInsets.all(20.sp),
                  decoration: BoxDecoration(
                    color: AppColors.iapPremiumBackgrondColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 175.w,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 10.h),
                        decoration: BoxDecoration(
                            color: AppColors.forthIAPGreen,
                            borderRadius: BorderRadius.circular(50.r)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Premium',
                              style: TextStyles.semiBold(20.sp,
                                  fontColor: AppColors.white),
                            ),
                            Gap(10.w),
                            Assets.icons.premiumNew.svg(height: 25.h),
                          ],
                        ),
                      ),
                      Gap(10.h),
                      Assets.images.forthIap6.image(height: 200.h),
                      Text(
                        'Unlimited Inventory with Smart Alerts',
                        style: TextStyles.regular(20.sp),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),
                Gap(25.h),
                Text(
                  'Continue With Plus',
                  style: TextStyles.bold(28.sp),
                  textAlign: TextAlign.center,
                ),
                Gap(25.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      commonTile(
                        height: (RevenueCatService
                                    .silverWeeklyPackage?.introductoryPrice !=
                                null)
                            ? 105.h
                            : 95.h,
                        bgColor: AppColors.white,
                        borderColor: (controller.isWeeklySelected)
                            ? AppColors.forthIAPGreen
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
                                    'Start with Weekly',
                                    style: TextStyles.semiBold(
                                      18.sp,
                                      fontColor: (controller.isWeeklySelected)
                                          ? AppColors.blueShade2nd
                                          : AppColors.black,
                                    ),
                                  ),
                                  Gap(10.h),
                                  (RevenueCatService.silverWeeklyPackage
                                              ?.introductoryPrice ==
                                          null)
                                      ? Text(
                                          '3-Days Free Trial, then ${RevenueCatService.silverWeeklyPackage?.currencyCode ?? ''} ${(RevenueCatService.silverWeeklyPackage?.price ?? 0).toStringAsFixed(2)}/Week',
                                          style: TextStyles.semiBold(
                                            14.sp,
                                            fontColor: AppColors.black,
                                          ),
                                        )
                                      : Text.rich(
                                          TextSpan(
                                            text:
                                                '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverWeeklyPackage?.priceString ?? '0')?.group(0) ?? '0')).toStringAsFixed(2)}',
                                            children: <InlineSpan>[
                                              TextSpan(
                                                text: ' / Week',
                                                style: TextStyles.semiBold(
                                                  16.sp,
                                                  fontColor: (controller
                                                          .isWeeklySelected)
                                                      ? AppColors.blueShade2nd
                                                      : AppColors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          style: TextStyles.semiBold(
                                            18.sp,
                                            fontColor:
                                                (controller.isWeeklySelected)
                                                    ? AppColors.forthIAPGreen
                                                    : AppColors.black,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                ],
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                (RevenueCatService.silverWeeklyPackage
                                            ?.introductoryPrice ==
                                        null)
                                    ? Text(
                                        'Free',
                                        style: TextStyles.semiBold(
                                          18.sp,
                                          fontColor: AppColors.black,
                                        ),
                                      )
                                    : Text.rich(
                                        TextSpan(
                                          text: RevenueCatService
                                                  .silverWeeklyPackage
                                                  ?.priceString ??
                                              '0',
                                        ),
                                        style: TextStyles.semiBold(
                                          17.sp,
                                          fontColor: AppColors.black,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                Gap(5.h),
                                Text(
                                  'Basic',
                                  style: TextStyles.medium(18.sp),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      Stack(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 20.h),
                            child: commonTile(
                              height: 95.h,
                              bgColor: AppColors.white,
                              borderColor: (controller.isYearlySelected)
                                  ? AppColors.forthIAPGreen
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Save with Yearly',
                                          style: TextStyles.semiBold(
                                            18.sp,
                                            fontColor:
                                                (controller.isYearlySelected)
                                                    ? AppColors.blueShade2nd
                                                    : AppColors.black,
                                          ),
                                        ),
                                        Gap(10.h),
                                        (RevenueCatService.silverYearlyPackage
                                                    ?.introductoryPrice !=
                                                null)
                                            ? Text.rich(
                                                TextSpan(
                                                  text:
                                                      '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString ?? '0')?.group(0) ?? '0') / 52).toStringAsFixed(2)}',
                                                  children: <InlineSpan>[
                                                    TextSpan(
                                                      text: ' / Week',
                                                      style:
                                                          TextStyles.semiBold(
                                                        16.sp,
                                                        fontColor: (controller
                                                                .isYearlySelected)
                                                            ? AppColors
                                                                .blueShade2nd
                                                            : AppColors.black,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                style: TextStyles.semiBold(
                                                  18.sp,
                                                  fontColor: (controller
                                                          .isYearlySelected)
                                                      ? AppColors.forthIAPGreen
                                                      : AppColors.black,
                                                ),
                                                textAlign: TextAlign.center,
                                              )
                                            : Text.rich(
                                                TextSpan(
                                                  text:
                                                      '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${((RevenueCatService.silverYearlyPackage?.price ?? 0) / 52).toStringAsFixed(2)}',
                                                  children: <InlineSpan>[
                                                    TextSpan(
                                                      text: ' / Week',
                                                      style:
                                                          TextStyles.semiBold(
                                                        16.sp,
                                                        fontColor: (controller
                                                                .isYearlySelected)
                                                            ? AppColors
                                                                .blueShade2nd
                                                            : AppColors.black,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                style: TextStyles.semiBold(
                                                  18.sp,
                                                  fontColor: (controller
                                                          .isYearlySelected)
                                                      ? AppColors.forthIAPGreen
                                                      : AppColors.black,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Gap(8.w),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          (RevenueCatService.silverYearlyPackage
                                                      ?.introductoryPrice ==
                                                  null)
                                              ? Text(
                                                  RevenueCatService
                                                          .silverYearlyPackage
                                                          ?.priceString ??
                                                      '0',
                                                  style: TextStyles.semiBold(
                                                      18.sp,
                                                      fontColor: (controller
                                                              .isYearlySelected)
                                                          ? AppColors
                                                              .forthIAPGreen
                                                          : AppColors.black),
                                                )
                                              : Row(
                                                  children: [
                                                    Text(
                                                      '${RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString}',
                                                      style: TextStyles.semiBold(
                                                          18.sp,
                                                          fontColor: (controller
                                                                  .isYearlySelected)
                                                              ? AppColors
                                                                  .forthIAPGreen
                                                              : AppColors
                                                                  .black),
                                                    ),
                                                    Gap(15.w),
                                                    Text(
                                                      RevenueCatService
                                                              .silverYearlyPackage
                                                              ?.priceString ??
                                                          '0',
                                                      style: TextStyles.medium(
                                                        16.sp,
                                                        fontColor:
                                                            AppColors.black,
                                                        decoration:
                                                            TextDecoration
                                                                .lineThrough,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                          Gap(5.h),
                                          Text(
                                            'Popular',
                                            style: TextStyles.medium(18.sp),
                                          )
                                        ],
                                      )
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
                                  color: AppColors.forthIAPGreen,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                height: 30.h,
                                width: 120.w,
                                alignment: Alignment.center,
                                child: Text(
                                  '${(100 - double.parse((((RevenueCatService.silverYearlyPackage?.introductoryPrice?.price ?? 0) * 100) / (RevenueCatService.silverYearlyPackage?.price ?? 0)).toStringAsFixed(0))).toStringAsFixed(2)}% OFF',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors.white),
                                ),
                              ),
                            ),
                        ],
                      ),
                      Gap(20.h),
                      commonTile(
                        bgColor: AppColors.white,
                        borderColor: (controller.isMonthlySelected)
                            ? AppColors.forthIAPGreen
                            : AppColors.webStock,
                        onPressed: () {
                          controller.isWeeklySelected = false;
                          controller.isYearlySelected = false;
                          controller.isMonthlySelected = true;
                          controller.update();
                        },
                        padding: EdgeInsets.only(left: 20.w, right: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Start with Monthly',
                                  style: TextStyles.semiBold(
                                    18.sp,
                                    fontColor: (controller.isMonthlySelected)
                                        ? AppColors.blueShade2nd
                                        : AppColors.black,
                                  ),
                                ),
                                Gap(8.h),
                                Text.rich(
                                  TextSpan(
                                    text:
                                        '${RevenueCatService.silverMonthlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverMonthlyPackage?.priceString ?? '0')?.group(0) ?? '0') / 4).toStringAsFixed(2)}',
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: ' / Week',
                                        style: TextStyles.semiBold(
                                          16.sp,
                                          fontColor:
                                              (controller.isMonthlySelected)
                                                  ? AppColors.blueShade2nd
                                                  : AppColors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  style: TextStyles.semiBold(
                                    18.sp,
                                    fontColor: (controller.isMonthlySelected)
                                        ? AppColors.forthIAPGreen
                                        : AppColors.black,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  RevenueCatService
                                          .silverMonthlyPackage?.priceString ??
                                      '0',
                                  style: TextStyles.bold(18.sp),
                                ),
                                Gap(8.h),
                                Text(
                                  'Standard',
                                  style: TextStyles.medium(18.sp),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      Gap(20.h),
                      CommonButton(
                        radius: 20.r,
                        height: 70.h,
                        color: AppColors.forthIAPGreen,
                        onPressed: () async {
                          if (controller.isYearlySelected) {
                            if (isFree) {
                              controller.alreadyPurchasedDialog();
                            } else {
                              if (subActive ?? false) {
                                controller.alreadyPurchasedDialog();
                              } else {
                                await RevenueCatService
                                    .purchaseSilverYearlyPlan(
                                        pl, controller.page ?? 'Home');
                              }
                            }
                          } else if (controller.isWeeklySelected) {
                            if (isFree) {
                              controller.alreadyPurchasedDialog();
                            } else {
                              if (subActive ?? false) {
                                controller.alreadyPurchasedDialog();
                              } else {
                                await RevenueCatService
                                    .purchaseSilverWeeklyPlan(
                                        pl, controller.page ?? 'Home');
                              }
                            }
                          } else if (controller.isMonthlySelected) {
                            if (isFree) {
                              controller.alreadyPurchasedDialog();
                            } else {
                              if (subActive ?? false) {
                                controller.alreadyPurchasedDialog();
                              } else {
                                await RevenueCatService
                                    .purchaseSilverMonthlyPlan(
                                        pl, controller.page ?? 'Home');
                              }
                            }
                          }
                        },
                        widget: Text(
                          appController.iapScreenBtnName.toUpperCase(),
                          style: TextStyles.semiBold(
                            26.sp,
                            fontColor: AppColors.white,
                          ),
                        ),
                      ),
                      Gap(20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Assets.icons.watch.svg(height: 20.h, width: 20.w),
                          Gap(10.w),
                          Text(
                            'CANCEL ANYTIME',
                            style: TextStyles.semiBold(20.sp),
                          )
                        ],
                      ),
                      Gap(20.h),
                    ],
                  ),
                ),
                Gap(20.h),
                GestureDetector(
                  onTap: () async {
                    await RevenueCatService.restorePurchase(pl);
                  },
                  child: Container(
                    height: 75.h,
                    decoration: const BoxDecoration(
                        color: AppColors.white,
                        border: Border(
                          top: BorderSide(
                            color: AppColors.newIAPGreyColor,
                          ),
                        )),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.refresh,
                          color: AppColors.newIAPGreyColor,
                          size: 20.sp,
                        ),
                        Gap(10.w),
                        Text(
                          'Restore in-app purchase',
                          style: TextStyles.medium(18.sp,
                              fontColor: AppColors.newIAPGreyColor),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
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
