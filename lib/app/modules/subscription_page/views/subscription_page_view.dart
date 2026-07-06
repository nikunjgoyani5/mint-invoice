import '../../../service/in_app_purchase_rc.dart';
import '../../../../main.dart';
import '../../../../exports.dart';
import '../../../utils/firebase_events.dart';
import '../../privacy_policy_page/privacy_policy_page.dart';
import '../../terms_of_use_page/terms_of_use_page.dart';
import '../controllers/subscription_page_controller.dart';

class SubscriptionPageView extends GetView<SubscriptionPageController> {
  const SubscriptionPageView({super.key});
  @override

  /// NEW SUBSCRIPTION UI (03-01-2025)
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    /*SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.green004022,
        statusBarIconBrightness: Brightness.light,
      ),
    );*/
    return GetBuilder<SubscriptionPageController>(
      initState: (initState) async {
        FirebaseEvents.setFirebaseEvent('subscription_screen', {});
        await RevenueCatService.getOfferings();
      },
      builder: (ctrl) {
        return Scaffold(
          backgroundColor: AppColors.white,
          /*floatingActionButton: ((controller.isSelectedFreeTrial == 'Trial')
              ? IgnorePointer(
                  child: Lottie.asset(
                    Assets.animation.createSuccess.path,
                    repeat: false,
                  ),
                )
              : const SizedBox.shrink()),*/
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonButton(
                height: 60.h,
                onPressed: () async {
                  /// ======== neel ============
                  if (controller.isYearlySelected) {
                    if (isFree) {
                      controller.alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        controller.alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverYearlyPlan(
                            pl, '');
                      }
                    }
                  } else if (controller.isMonthlySelected) {
                    if (isFree) {
                      controller.alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        controller.alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverMonthlyPlan(
                            pl, '');
                      }
                    }
                  }

                  /// ======== ORIGINAL ==========
                  /*if (controller.isSelectedFreeTrial == 'Trial') {
                    if (isFree) {
                      controller.alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        controller.alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverYearlyPlan(pl);
                      }
                    }
                  } else if (controller.isSelectedFreeTrial == 'Monthly') {
                    if (isFree) {
                      controller.alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        controller.alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverMonthlyPlan(pl);
                      }
                    }
                  }*/
                },
                radius: 50,
                widget: Text(
                  (controller.isSelectedFreeTrial == 'Trial')
                      ? 'Try for ${RevenueCatService.silverYearlyPackage?.currencyCode ?? 'USD'} 0.00'
                      : appController.iapScreenBtnName.toUpperCase(),
                  style: TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                ),
              ).paddingSymmetric(horizontal: 20.w),
              Gap(10.h),
              Text.rich(
                TextSpan(
                  text: 'By purchasing a subscription, you agree to the ',
                  children: <InlineSpan>[
                    TextSpan(
                      text: 'Terms of Service ',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.to(() => const TermsOfUsePage());
                          // Get.to(() => const CommonWebViewScreen(
                          //       url:
                          //           'https://mintinvoice.blogspot.com/2024/10/terms-and-conditions-last-updated-14-10.html',
                          //     ));
                        },
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                    TextSpan(
                      text: 'and acknowledge the ',
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors.grey929da9,
                      ),
                    ),
                    TextSpan(
                      text: 'Privacy Policy. ',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.to(() => const PrivacyPolicyPage());
                          // Get.to(() => const CommonWebViewScreen(
                          //       url:
                          //           'https://mintinvoiceprivacy.blogspot.com/2024/10/privacy-policy.html',
                          //     ));
                        },
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                    TextSpan(
                      text:
                          'You subscription will automatically renew / Cancel Anytime.',
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors.grey929da9,
                      ),
                    ),
                  ],
                ),
                style:
                    TextStyles.semiBold(14.sp, fontColor: AppColors.grey929da9),
                textAlign: TextAlign.center,
              ).paddingSymmetric(horizontal: 24.w),
              Gap(10.h),
            ],
          ),
          body: SingleChildScrollView(
            controller: controller.controller,
            physics: const ClampingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(
                  height: 290.h,
                  child: Stack(
                    children: [
                      CarouselSlider.builder(
                        itemCount: controller.subscriptionsTopImageList.length,
                        options: CarouselOptions(
                          height: 300.h,
                          viewportFraction: 1,
                          autoPlay: true,
                          autoPlayInterval: const Duration(seconds: 3),
                          enableInfiniteScroll: true,
                        ),
                        itemBuilder:
                            (BuildContext context, int index, int realIndex) {
                          return Container(
                            height: 115.h,
                            width: Get.width,
                            decoration: const BoxDecoration(
                                color: AppColors.green004022),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Gap(10.h),
                                Image.asset(
                                  controller.subscriptionsTopImageList[index],
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      Positioned(
                        top: 26,
                        left: 20,
                        child: Visibility(
                          visible: controller.isShowCloseBtn,
                          child: IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: Icon(
                              Icons.close_rounded,
                              size: 40.sp,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(4.h),
                SizedBox(
                  height: 155.h,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < controller.featuresList.length; i++)
                          featureCard(controller.featuresList[i]),
                      ],
                    ),
                  ),
                ),
                Gap(4.h),
                Text(
                  'Create Professional\nBills in Seconds',
                  textAlign: TextAlign.center,
                  style: TextStyles.semiBold(
                    36.sp,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ),
                Gap(25.h),
                commonTile(
                  bgColor: AppColors.white,
                  borderColor: AppColors.webStock,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Free Trial Enabled',
                            style: TextStyles.semiBold(22.sp,
                                fontColor: AppColors.black),
                          ),
                          Text(
                            'We’ll remind you when it’s over',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.grey929da9),
                          )
                        ],
                      ),
                      CustomCupertinoSwitch(
                        value: controller.isFreeSelected,
                        onChanged: (val) {
                          controller.isFreeSelected = val;
                          if (val == true) {
                            controller.isMonthlySelected = false;
                            controller.isYearlySelected = true;
                          }
                          if (val == false) {
                            controller.isMonthlySelected = true;
                            controller.isYearlySelected = false;
                          }
                          controller.update();
                        },
                      ),
                    ],
                  ),
                ),
                Gap(6.h),
                commonTile(
                  isOffer: true,
                  onPressed: () {
                    controller.isFreeSelected = true;
                    controller.isMonthlySelected = false;
                    controller.isYearlySelected = true;
                    controller.update();
                  },
                  bgColor: (controller.isYearlySelected)
                      ? AppColors().dynamicThemeColor.withOpacity(0.1)
                      : AppColors.white,
                  borderColor: (controller.isYearlySelected)
                      ? AppColors.darkGreen
                      : AppColors.webStock,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Unlimited Annually',
                            style: TextStyles.semiBold(22.sp,
                                fontColor: AppColors.darkGreen),
                          ),
                          Text(
                            'Just ${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${((RevenueCatService.silverYearlyPackage?.price ?? 0) /*/ 12*/).toStringAsFixed(2)} per year',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.black),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                Gap(6.h),
                commonTile(
                  onPressed: () {
                    controller.isFreeSelected = false;
                    controller.isYearlySelected = false;
                    controller.isMonthlySelected = true;
                    controller.update();
                  },
                  bgColor: (controller.isMonthlySelected)
                      ? AppColors().dynamicThemeColor.withOpacity(0.1)
                      : AppColors.white,
                  borderColor: (controller.isMonthlySelected)
                      ? AppColors.darkGreen
                      : AppColors.webStock,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Unlimited Monthly',
                            style: TextStyles.semiBold(22.sp,
                                fontColor: AppColors.darkGreen),
                          ),
                          Text(
                            'Just ${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${double.parse(RevenueCatService.silverMonthlyPackage?.price.toStringAsFixed(2) ?? '0')} per month',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.black),
                          )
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
    );
  }

  Widget commonTile({
    Color? bgColor,
    Color? borderColor,
    required Widget child,
    EdgeInsets? padding,
    void Function()? onPressed,
    bool isOffer = false,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: SizedBox(
        height: 100.h,
        child: Stack(
          children: [
            Container(
              height: 92.h,
              width: Get.width,
              margin: EdgeInsets.symmetric(horizontal: 20.w),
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

  /// ======================== OLD SUBSCRIPTION UI ======================== ///
/*  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<SubscriptionPageController>(
      initState: (initState) async {
        FirebaseEvents.setFirebaseEvent('subscription_screen', {});
        await RevenueCatService.getOfferings();
      },
      builder: (ctrl) {
        return Scaffold(
          backgroundColor: AppColors.webBg,
          floatingActionButton: ((controller.isSelectedFreeTrial == 'Trial')
              ? IgnorePointer(
                  child: Lottie.asset(
                    Assets.animation.createSuccess.path,
                    repeat: false,
                  ),
                )
              : const SizedBox.shrink()),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Gap(20.h),
              GestureDetector(
                onTap: () {
                  controller.isSelectedFreeTrial = 'Trial';
                  controller.update();
                },
                child: Container(
                  height: 65.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: (controller.isSelectedFreeTrial == 'Trial')
                        ? AppColors().dynamicThemeColor.withOpacity(0.1)
                        : AppColors.white,
                    border: Border.all(
                      color: (controller.isSelectedFreeTrial == 'Trial')
                          ? AppColors().dynamicThemeColor
                          : AppColors.white,
                      width: 2,
                    ),
                    boxShadow: const [
                      BoxShadow(
                          color: AppColors.tileBoxShadow,
                          spreadRadius: 0,
                          blurRadius: 0,
                          offset: Offset(0, 3)),
                    ],
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Enable',
                        style: TextStyles.bold(14.sp),
                      ),
                      Gap(5.w),
                      Text(
                        'FREE TRIAL',
                        style: TextStyles.bold(
                          16.sp,
                          fontColor: AppColors().dynamicThemeColor,
                        ),
                      ),
                      Gap(5.w),
                      Text(
                        'then auto apply yearly',
                        style: TextStyles.bold(14.sp),
                      ),
                      const Spacer(),
                      Radio(
                        visualDensity: VisualDensity.compact,
                        activeColor: AppColors().dynamicThemeColor,
                        value: controller.isFreeTrial,
                        groupValue: controller.isSelectedFreeTrial,
                        onChanged: (value) {
                          controller.isSelectedFreeTrial = value ?? '';
                          controller.update();
                        },
                      )
                    ],
                  ),
                ),
              ),
              Gap(10.h),
              GestureDetector(
                onTap: () {
                  controller.isSelectedFreeTrial = 'Monthly';
                  controller.update();
                },
                child: Container(
                  height: 65.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: (controller.isSelectedFreeTrial == 'Monthly')
                        ? AppColors().dynamicThemeColor.withOpacity(0.1)
                        : AppColors.white,
                    border: Border.all(
                      color: (controller.isSelectedFreeTrial == 'Monthly')
                          ? AppColors().dynamicThemeColor
                          : AppColors.white,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10.r),
                    boxShadow: const [
                      BoxShadow(
                          color: AppColors.tileBoxShadow,
                          spreadRadius: 0,
                          blurRadius: 0,
                          offset: Offset(0, 3)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Continue Monthly',
                        style: TextStyles.bold(14.sp),
                      ),
                      const Spacer(),
                      Radio(
                        visualDensity: VisualDensity.compact,
                        activeColor: AppColors().dynamicThemeColor,
                        value: controller.isMonthly,
                        groupValue: controller.isSelectedFreeTrial,
                        onChanged: (value) {
                          controller.isSelectedFreeTrial = value ?? '';
                          controller.update();
                        },
                      )
                    ],
                  ),
                ),
              ),
              Gap(20.h),
              CommonButton(
                height: 60.sp,
                onPressed: () async {
                  if (controller.isSelectedFreeTrial == 'Trial') {
                    if (isFree) {
                      controller.alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        controller.alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverYearlyPlan(pl);
                      }
                    }
                  } else if (controller.isSelectedFreeTrial == 'Monthly') {
                    if (isFree) {
                      controller.alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        controller.alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverMonthlyPlan(pl);
                      }
                    }
                  }
                },
                radius: 50,
                widget: Text(
                  (controller.isSelectedFreeTrial == 'Trial')
                      ? 'Try for ${RevenueCatService.silverYearlyPackage?.currencyCode ?? 'USD'} 0.00'
                      : 'Continue',
                  style: TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                ),
              ).paddingSymmetric(horizontal: 20.w),
              Gap(10.h),
              (controller.isSelectedFreeTrial != 'Trial')
                  ? Text.rich(
                      TextSpan(
                        text:
                            '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${double.parse(RevenueCatService.silverMonthlyPackage?.price.toStringAsFixed(2) ?? '0')} / Month for a monthly basis.',
                        children: const <InlineSpan>[],
                      ),
                      style: TextStyles.bold(14.sp, fontColor: AppColors.black),
                      textAlign: TextAlign.center,
                    ).paddingSymmetric(horizontal: 20.w)
                  : Text.rich(
                      TextSpan(
                        text: 'TRY 7 DAYS FREE, ',
                        children: <InlineSpan>[
                          TextSpan(
                            text:
                                'then pay yearly (${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${((RevenueCatService.silverYearlyPackage?.price ?? 0) / 12).toStringAsFixed(2)}/month)',
                            style: TextStyles.bold(
                              12.sp,
                              fontColor: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                      style: TextStyles.bold(14.sp, fontColor: AppColors.black),
                      textAlign: TextAlign.center,
                    ).paddingSymmetric(horizontal: 20.w),
              Gap(5.h),
              Text.rich(
                TextSpan(
                  text: 'By purchasing a subscription, you agree to the ',
                  children: <InlineSpan>[
                    TextSpan(
                      text: 'Terms of Service ',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.to(() => const TermsOfUsePage());
                          // Get.to(() => const CommonWebViewScreen(
                          //       url:
                          //           'https://mintinvoice.blogspot.com/2024/10/terms-and-conditions-last-updated-14-10.html',
                          //     ));
                        },
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                    TextSpan(
                      text: 'and acknowledge the ',
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors.grey929da9,
                      ),
                    ),
                    TextSpan(
                      text: 'Privacy Policy. ',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.to(() => const PrivacyPolicyPage());
                          // Get.to(() => const CommonWebViewScreen(
                          //       url:
                          //           'https://mintinvoiceprivacy.blogspot.com/2024/10/privacy-policy.html',
                          //     ));
                        },
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                    TextSpan(
                      text:
                          'You subscription will automatically renew / Cancel Anytime.',
                      style: TextStyles.semiBold(
                        14.sp,
                        fontColor: AppColors.grey929da9,
                      ),
                    ),
                  ],
                ),
                style:
                    TextStyles.semiBold(14.sp, fontColor: AppColors.grey929da9),
                textAlign: TextAlign.center,
              ).paddingSymmetric(horizontal: 20.w),
              Gap(10.h),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   crossAxisAlignment: CrossAxisAlignment.center,
              //   children: [
              //     GestureDetector(
              //       onTap: () {
              //         Get.to(() => const PrivacyPolicyPage());
              //         // Get.to(() => const CommonWebViewScreen(
              //         //       url:
              //         //           'https://mintinvoiceprivacy.blogspot.com/2024/10/privacy-policy.html',
              //         //     ));
              //       },
              //       child: Text(
              //         'Privacy policy',
              //         style: TextStyles.semiBold(14.sp,
              //             fontColor: AppColors.grey929da9,
              //             decoration: TextDecoration.underline,
              //             decorationColor: AppColors.grey929da9),
              //       ),
              //     ),
              //     Gap(30.w),
              //     GestureDetector(
              //       onTap: () {
              //         Get.to(() => const TermsOfUsePage());
              //         // Get.to(() => const CommonWebViewScreen(
              //         //       url:
              //         //           'https://mintinvoice.blogspot.com/2024/10/terms-and-conditions-last-updated-14-10.html',
              //         //     ));
              //       },
              //       child: Text(
              //         'Terms of use',
              //         style: TextStyles.semiBold(14.sp,
              //             fontColor: AppColors.grey929da9,
              //             decoration: TextDecoration.underline,
              //             decorationColor: AppColors.grey929da9),
              //       ),
              //     ),
              //   ],
              // ),

              Gap(10.w),
            ],
          ),
          body: SingleChildScrollView(
            controller: controller.controller,
            child: Column(
              children: [
                Container(
                  height: 420.h,
                  width: Get.width,
                  decoration: BoxDecoration(
                    color: AppColors().dynamicThemeColor,
                    image: const DecorationImage(
                      image: AssetImage(
                        'assets/animation/premium.gif',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10.r) +
                      EdgeInsets.only(top: 50.h, bottom: 10.h),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Visibility(
                            visible: controller.isShowCloseBtn,
                            child: IconButton(
                              onPressed: () {
                                Get.back();
                              },
                              icon: Icon(
                                Icons.close_rounded,
                                size: 40.sp,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          Visibility(
                            visible: !controller.isShowCloseBtn,
                            child: SizedBox(
                              width: 40.w,
                            ),
                          ),
                          const Spacer(),
                          Text('Subscription Plan',
                              style: TextStyles.semiBold(24.sp,
                                  fontColor: AppColors.white)),
                          const Spacer(),
                          Gap(40.w),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 45.h,
                              alignment: Alignment.center,
                              width: 135.w,
                              decoration: BoxDecoration(
                                color: AppColors.black,
                                borderRadius: BorderRadius.circular(50.r),
                              ),
                              child: Text(
                                '7-day free trial',
                                style: TextStyles.medium(
                                  16.sp,
                                  fontColor: AppColors.white,
                                ),
                              ),
                            ).paddingOnly(left: 50.w),
                          ),
                          Gap(15.w),
                          Expanded(
                            child: Container(
                              height: 45.h,
                              alignment: Alignment.center,
                              width: 135.w,
                              decoration: BoxDecoration(
                                color: AppColors.orange,
                                borderRadius: BorderRadius.circular(50.r),
                              ),
                              child: Text(
                                'Get up to 51% off',
                                style: TextStyles.medium(
                                  16.sp,
                                  fontColor: AppColors.white,
                                ),
                              ),
                            ).paddingOnly(right: 50.w),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Gap(20.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (int i = 0; i < controller.featuresList.length; i++)
                        featureCard(controller.featuresList[i]),
                    ],
                  ),
                ),
                Gap(20.h),
                Align(
                  alignment: Alignment.center,
                  child: Text.rich(
                    TextSpan(
                      text: 'Achieve ',
                      children: <InlineSpan>[
                        TextSpan(
                          text: 'more with Mint Invoice ',
                          style: TextStyles.bold(
                            30.sp,
                            fontColor: AppColors.black,
                          ),
                        ),
                        TextSpan(
                          text: 'Every day',
                          style: TextStyles.bold(30.sp,
                              fontColor: AppColors().dynamicThemeColor),
                        ),
                      ],
                    ),
                    style: TextStyles.bold(30.sp,
                        fontColor: AppColors().dynamicThemeColor),
                    textAlign: TextAlign.center,
                  ).paddingSymmetric(horizontal: 40.w),
                ),
                ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        height: 280.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.r)),
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Image(
                          image: AssetImage(
                            controller.subscriptionsImageList[index],
                          ),
                          fit: BoxFit.cover,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => Gap(10.h),
                    itemCount: controller.subscriptionsImageList.length),
                RotatedBox(
                  quarterTurns: 3,
                  child: Container(
                      height: 100.h,
                      width: 80.w,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      child: GestureDetector(
                          onTap: () {
                            controller.scrollUp();
                          },
                          child:
                              Lottie.asset('assets/animation/view_all.zip'))),
                )
              ],
            ),
          ),
        );
      },
    );
  }*/

  //OLD Subscription Screen

  // @override
  // Widget build(BuildContext context) {
  //   RevenueCatService.getOfferings();
  //   return GetBuilder<SubscriptionPageController>(initState: (initState) async {
  //     // await RevenueCatService.getOfferings();
  //   }, builder: (ctrl) {
  //     return DefaultTabController(
  //       length: 2,
  //       child: Scaffold(
  //         backgroundColor: AppColors.webBg,
  //         appBar: AppBar(
  //           title: Assets.images.imgAppLogoWithNameWhite.svg(),
  //           leading: IconButton(
  //               onPressed: () {
  //                 Get.back();
  //               },
  //               icon:  Icon(
  //                 Icons.close_rounded,
  //                 color: AppColors.white,
  //               )),
  //           backgroundColor: Colors.blueAccent01B763,
  //           automaticallyImplyLeading: false,
  //           actions:  [
  //             // IconButton(
  //             //     onPressed: () {}, icon: Assets.icons.icMessageWhite.svg())
  //           ],
  //           centerTitle: true,
  //         ),
  //         body: Column(
  //           children: [
  //             // Features Slider
  //             Container(
  //               color: Colors.blueAccent01B763,
  //               padding: EdgeInsets.symmetric(vertical: 15.h),
  //               child: Column(
  //                 children: [
  //                   CarouselSlider(
  //                     carouselController: ctrl.carouselController,
  //                     options: CarouselOptions(
  //                       aspectRatio: 4,
  //                       enlargeCenterPage: true,
  //                       enableInfiniteScroll: false,
  //                       initialPage: 1,
  //                       autoPlay: true,
  //                       onPageChanged: (index, reason) {
  //                         ctrl.current = index;
  //                         ctrl.update();
  //                       },
  //                     ),
  //                     items: ctrl.featuresList
  //                         .map((item) => GestureDetector(
  //                               onTap: () {},
  //                               child: featureCard(item),
  //                             ))
  //                         .toList(),
  //                   ),
  //                   Gap(10.h),
  //                   Row(
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       children:
  //                           ctrl.featuresList.asMap().entries.map((entry) {
  //                         return GestureDetector(
  //                           onTap: () => ctrl.carouselController
  //                               .animateToPage(entry.key),
  //                           child: Container(
  //                             width: 8.0,
  //                             height: 8.0,
  //                             margin:  EdgeInsets.symmetric(
  //                                 vertical: 2.0, horizontal: 3.0),
  //                             decoration: BoxDecoration(
  //                                 shape: BoxShape.circle,
  //                                 color: ctrl.current == entry.key
  //                                     ? Colors.white
  //                                     : AppColors.white.withOpacity(0.5)),
  //                           ),
  //                         );
  //                       }).toList())
  //                 ],
  //               ),
  //             ),
  //             // Pricing Slider
  //             Gap(10.h),
  //             // Row(
  //             //   mainAxisAlignment: MainAxisAlignment.center,
  //             //   children: [
  //             //     Lottie.asset(AppAnimationJsonString.guidPlayButtonGreen,
  //             //         height: 50.h, width: 50.w),
  //             //     Text(
  //             //       'After Subscription',
  //             //       style: TextStyles.medium(18.sp),
  //             //     ),
  //             //   ],
  //             // ),
  //             //
  //             Gap(20.h),
  //             Padding(
  //               padding: EdgeInsets.symmetric(horizontal: 75.w),
  //               child: Container(
  //                 padding: EdgeInsets.all(5.sp),
  //                 height: 55.h,
  //                 decoration: BoxDecoration(
  //                   color: AppColors.white,
  //                   borderRadius: BorderRadius.circular(10.r),
  //                 ),
  //                 alignment: Alignment.center,
  //                 child: TabBar(
  //                     labelColor: AppColors.white,
  //                     labelStyle: TextStyles.semiBold(18.sp),
  //                     unselectedLabelColor: AppColors.black,
  //                     indicatorColor: AppColors().dynamicThemeColor,
  //                     indicatorSize: TabBarIndicatorSize.tab,
  //                     dividerColor: AppColors.transparent,
  //                     indicator: BoxDecoration(
  //                       color: AppColors().dynamicThemeColor,
  //                       borderRadius: BorderRadius.circular(10.r),
  //                     ),
  //                     labelPadding: EdgeInsets.only(bottom: 11.sp, top: 5.sp),
  //                     onTap: (value) {},
  //                     tabs:  [
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         children: [
  //                           Text('Weekly'),
  //                         ],
  //                       ),
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         children: [
  //                           Text('Monthly'),
  //                         ],
  //                       ),
  //                     ]),
  //               ),
  //             ),
  //             Gap(20.h),
  //             Expanded(
  //               child: TabBarView(
  //                 children: [
  //                   Column(
  //                     children: [
  //                       subscriptionPlanCard(
  //                         offer: 'Start 7 Day free trial',
  //                         saveOffer: 'Save 67%',
  //                         planDuration: 'Weekly',
  //                         pricePerDuration:
  //                             '${RevenueCatService.silverWeeklyPackage?.priceString ?? 0.0}/${RevenueCatService.silverWeeklyPackage?.subscriptionPeriod ?? ''}',
  //                         btnName: 'Start 7 Day free trial',
  //                         onTapBtn: () async {
  //                           if (isFree) {
  //                             Get.dialog(AlertDialog(
  //                               title:  Text(
  //                                   'Subscription Already Purchased'),
  //                               actions: [
  //                                 ElevatedButton(
  //                                     onPressed: () {
  //                                       Get.back();
  //                                     },
  //                                     child:  Text('Ok'))
  //                               ],
  //                             ));
  //                           } else {
  //                             if (subActive ?? false) {
  //                               Get.dialog(AlertDialog(
  //                                 title:  Text(
  //                                     'Subscription Already Purchased'),
  //                                 actions: [
  //                                   ElevatedButton(
  //                                       onPressed: () {
  //                                         Get.back();
  //                                       },
  //                                       child:  Text('Ok'))
  //                                 ],
  //                               ));
  //                             } else {
  //                               await RevenueCatService
  //                                   .purchaseSilverWeeklyPlan();
  //                             }
  //                           }
  //                         },
  //                         onTapExtraFeture: () {},
  //                       ),
  //                     ],
  //                   ),
  //                   Column(
  //                     children: [
  //                       subscriptionPlanCard(
  //                         offer: '',
  //                         saveOffer: 'Save 67%',
  //                         planDuration: 'Monthly',
  //                         pricePerDuration:
  //                             '${RevenueCatService.silverMonthlyPackage?.priceString ?? '0.0'}/${RevenueCatService.silverMonthlyPackage?.subscriptionPeriod ?? ''}',
  //                         btnName: 'Continue',
  //                         onTapBtn: () async {
  //                           if (isFree) {
  //                             Get.dialog(AlertDialog(
  //                               title:  Text(
  //                                   'Subscription Already Purchased'),
  //                               actions: [
  //                                 ElevatedButton(
  //                                     onPressed: () {
  //                                       Get.back();
  //                                     },
  //                                     child:  Text('Ok'))
  //                               ],
  //                             ));
  //                           } else {
  //                             if (subActive ?? false) {
  //                               Get.dialog(AlertDialog(
  //                                 title:  Text(
  //                                     'Subscription Already Purchased'),
  //                                 actions: [
  //                                   ElevatedButton(
  //                                       onPressed: () {
  //                                         Get.back();
  //                                       },
  //                                       child:  Text('Ok'))
  //                                 ],
  //                               ));
  //                             } else {
  //                               await RevenueCatService
  //                                   .purchaseSilverMonthlyPlan();
  //                             }
  //                           }
  //                         },
  //                         onTapExtraFeture: () {},
  //                       ),
  //                     ],
  //                   ),
  //                 ],
  //               ),
  //             )
  //           ],
  //         ),
  //       ),
  //     );
  //   });
  // }

  Widget featureCard(String feature) {
    return Container(
      width: 300.w,
      height: 150.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(9.0)),
          color: Colors.white,
          border: Border.all(color: AppColors.grayDividerColor),
          boxShadow: const [
            BoxShadow(
                color: AppColors.tileBoxShadow,
                spreadRadius: 1,
                blurRadius: 4.5,
                offset: Offset(0, 3))
          ]),
      margin: (feature == controller.featuresList.first)
          ? EdgeInsets.only(left: 20.w, right: 20.w)
          : EdgeInsets.only(right: 20.w),
      padding: EdgeInsets.all(10.sp),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Assets.icons.fiveStar.svg(),
          Gap(5.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  feature,
                  style: TextStyles.medium(14.sp),
                ),
              ),
            ],
          ),
          Gap(10.h),
          Text(
            '- Happy user',
            style: TextStyles.medium(14.sp, fontColor: AppColors.grey929da9),
          ).paddingOnly(left: 25.w),
        ],
      ),
    );
  }

  Widget subscriptionPlanCard({
    String? offer,
    String? saveOffer,
    String? planDuration,
    String? pricePerDuration,
    String? btnName,
    Function? onTapBtn,
    Function? onTapExtraFeture,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 40.w),
      width: Get.size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: Colors.white,
      ),
      padding: EdgeInsets.all(15.sp),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                offer ?? '',
                style: TextStyles.semiBold(16.sp,
                    fontColor: AppColors().dynamicThemeColor),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: AppColors().dynamicThemeColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(50.r),
                ),
                child: Text(
                  saveOffer ?? '',
                  style: TextStyles.semiBold(14.sp,
                      fontColor: AppColors().dynamicThemeColor),
                ),
              ),
            ],
          ),
          Gap(5.h),
          Text(
            planDuration ?? '',
            style: TextStyles.semiBold(
              20.sp,
            ),
          ),
          Gap(5.h),
          Text(
            pricePerDuration ?? '',
            style: TextStyles.semiBold(
              16.sp,
            ),
          ),
          Gap(30.h),
          CommonButton(
            onPressed: () {
              if (onTapBtn != null) {
                onTapBtn.call();
              }
            },
            widget: Text(
              btnName ?? '',
              style: TextStyles.semiBold(18.sp, fontColor: AppColors.white),
            ),
          ),
          Gap(25.h),
          Divider(
            indent: 5,
            endIndent: 5,
            color: AppColors.grayDividerColor.withOpacity(0.5),
          ),
          Gap(25.h),
          Row(
            children: [
              Text(
                'Invoice /mo',
                style: TextStyles.semiBold(14.sp),
              ),
              const Spacer(),
              Text(
                'Unlimited',
                style: TextStyles.bold(14.sp),
              ),
            ],
          ),
          Gap(5.h),
          Row(
            children: [
              Text(
                'Estimates /mo',
                style: TextStyles.semiBold(14.sp),
              ),
              const Spacer(),
              Text(
                'Unlimited',
                style: TextStyles.bold(14.sp),
              ),
            ],
          ),
          Gap(5.h),
          InkWell(
            onTap: controller.showPremiumBottomsheet,
            child: SizedBox(
              height: 40.h,
              child: Row(
                children: [
                  Text(
                    'EXTRA FEATURES',
                    style:
                        TextStyles.bold(14.sp, fontColor: AppColors.grey929da9),
                  ),
                  Gap(5.w),
                  SizedBox(
                      height: 15,
                      width: 10,
                      child: Center(
                        child: Assets.icons.downMenu.svg(
                            width: 15,
                            colorFilter: const ColorFilter.mode(
                              AppColors.blueShade2nd,
                              BlendMode.srcIn,
                            )),
                      )),
                ],
              ),
            ),
          ),
          Gap(10.h),
          Text.rich(
            TextSpan(
              text: 'By purchasing a subscription, you agree to the ',
              children: <InlineSpan>[
                TextSpan(
                  text: 'Terms of Service ',
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Get.to(() => const TermsOfUsePage());
                    },
                  style: TextStyles.semiBold(
                    14.sp,
                    fontColor: AppColors().dynamicThemeColor,
                  ),
                ),
                TextSpan(
                  text: 'and acknowledge the ',
                  style: TextStyles.semiBold(
                    14.sp,
                    fontColor: AppColors.grey929da9,
                  ),
                ),
                TextSpan(
                  text: 'Privacy Policy. ',
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Get.to(() => const PrivacyPolicyPage());
                    },
                  style: TextStyles.semiBold(
                    14.sp,
                    fontColor: AppColors().dynamicThemeColor,
                  ),
                ),
                TextSpan(
                  text:
                      'You subscription will automatically renew / Cancel Anytime.',
                  style: TextStyles.semiBold(
                    14.sp,
                    fontColor: AppColors.grey929da9,
                  ),
                ),
              ],
            ),
            style: TextStyles.semiBold(14.sp, fontColor: AppColors.grey929da9),
          ),
        ],
      ),
    );
  }
}
