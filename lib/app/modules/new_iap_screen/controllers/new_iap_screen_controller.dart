import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../../utils/firebase_events.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../privacy_policy_page/privacy_policy_page.dart';
import '../../terms_of_use_page/terms_of_use_page.dart';
import '../views/discount_offer_screen.dart' show DiscountOfferScreen;
import '../views/subscription_plan_bottomsheet.dart';

class NewIapScreenController extends GetxController {
  bool isShowCloseIcon = false;
  bool isYearlySelected = true;
  bool isMonthlySelected = false;
  bool isWeeklySelected = false;
  bool isShowGift = false;
  String? freeTrialPrice;
  String? discountPrice;
  String? discountPercentage;
  Timer? _timer;
  int seconds = 0;
  int minutes = 5;

  hideGiftBox() {
    isShowGift = false;
    seconds = 0;
    minutes = 0;
    stopTimer();
    log('hideGiftBox Called');
    update();
  }

  startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        seconds--;
        update();
      } else {
        if (minutes > 0) {
          minutes--;
          seconds = 59;
          update();
        } else {
          stopTimer();
          update();
          debugPrint('==== Time Finished ===');
        }
      }
    });
  }

  stopTimer() {
    if (_timer != null) {
      _timer?.cancel();
      update();
    }
  }

  viewAllPlan() {
    isYearlySelected = true;
    isMonthlySelected = false;
    isWeeklySelected = false;
    Get.bottomSheet(
      SubscriptionPlanBottomSheet(),
      isScrollControlled: true,
    );
  }

  hideCloseBtnFunc() {
    isShowCloseIcon = false;

    Timer(
      const Duration(seconds: 3),
      () {
        isShowCloseIcon = true;
      },
    );
  }

  // bool isFreeTrialActive = false;
  // getFreeTrialStatus() async {
  //   RevenueCatService.customerInfoo?.entitlements.active
  //       .forEach((key, entitlement) {
  //     if (entitlement.periodType == PeriodType.trial) {
  //       isFreeTrialActive = true;
  //     }
  //     update();
  //   });
  // }

  getFreeTrialPrice() async {
    freeTrialPrice =
        RevenueCatService.silverWeeklyPackage?.introductoryPrice?.priceString;
    log('Data :- ${RevenueCatService.silverWeeklyPackage?.introductoryPrice?.priceString}');
    log('freeTrialPrice: $freeTrialPrice');
    update();
  }

  getDiscountPrice() async {
    discountPrice = RevenueCatService.silverYearlyPackage?.subscriptionOptions
        ?.first.introPhase?.price.formatted;
    double? discount =
        RevenueCatService.silverYearlyPackage?.introductoryPrice?.price ?? 0;
    discountPercentage =
        ((discount * 100) / (RevenueCatService.silverYearlyPackage?.price ?? 0))
            .toStringAsFixed(0);
    log('discountPercentage :- $discountPercentage');
    log('Data :- ${RevenueCatService.silverYearlyPackage?.subscriptionOptions?.first.introPhase?.price.formatted}');
    log('discountPrice: $discountPrice');
    update();
  }

  offerDialog(ProgressLoader pl) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Stack(
        children: [
          Image.asset(Assets.images.imgOffer.path),
          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (RevenueCatService.silverYearlyPackage?.introductoryPrice !=
                    null)
                  Text(
                    '*Save ${(100 - double.parse((((RevenueCatService.silverYearlyPackage?.introductoryPrice?.price ?? 0) * 100) / (RevenueCatService.silverYearlyPackage?.price ?? 0)).toStringAsFixed(0))).toStringAsFixed(2)}%',
                    style: TextStyles.semiBold(
                      25.sp,
                      fontColor: AppColors.red,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.red,
                    ),
                  ),
                Gap(10.h),
                Text(
                  '${RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString} / year',
                  style: TextStyles.semiBold(18.sp, fontColor: AppColors.black),
                ),
                Gap(5.h),
                Text(
                  '${RevenueCatService.silverYearlyPackage?.priceString ?? '0'} / year',
                  style: TextStyles.medium(16.sp,
                      fontColor: AppColors.red,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: AppColors.red),
                ),
                Gap(10.h),
              ],
            ),
          ),
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 60.w),
              child: CommonButton(
                color: AppColors.white,
                height: 35.h,
                onPressed: () async {
                  if (isFree) {
                    alreadyPurchasedDialog();
                  } else {
                    if (subActive ?? false) {
                      alreadyPurchasedDialog();
                    } else {
                      await RevenueCatService.purchaseSilverYearlyPlan(
                          pl, page ?? 'Home');
                    }
                  }
                },
                widget: Text(
                  'Claim Now',
                  style: TextStyles.semiBold(20.sp, fontColor: AppColors.black),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  newOfferDialog(ProgressLoader pl) {
    return Dialog(
      child: Container(
        // height: 300,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            Assets.images.dialogBackground.image(),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.sp, right: 15.sp),
                      child: IconButton(
                          onPressed: () {
                            Get.back();
                          },
                          icon: const Icon(
                            Icons.close,
                            color: AppColors.blueShade2nd,
                          )),
                    )
                  ],
                ),
                Text(
                  'Limited - Time Deal',
                  style:
                      TextStyles.bold(28.sp, fontColor: AppColors.blueShade2nd),
                ),
                Text(
                  'Don’t Miss Out',
                  style: TextStyles.regular(20.sp),
                ),
                Gap(10.h),
                Text(
                  '${(100 - double.parse((((RevenueCatService.silverYearlyPackage?.introductoryPrice?.price ?? 0) * 100) / (RevenueCatService.silverYearlyPackage?.price ?? 0)).toStringAsFixed(0))).toStringAsFixed(0)}% OFF',
                  style: TextStyles.bold(
                    30.sp,
                    fontColor: AppColors.green01B763,
                  ),
                ),
                Gap(10.h),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 20, color: Colors.black),
                    children: [
                      TextSpan(
                        text:
                            '${RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString} ',
                        style: TextStyles.bold(25.sp),
                      ),
                      TextSpan(
                        text:
                            '${RevenueCatService.silverYearlyPackage?.priceString} ',
                        style: TextStyles.bold(
                          25.sp,
                          fontColor: Colors.red,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: Colors.red,
                        ),
                      ),
                      TextSpan(
                        text: ' Per year',
                        style: TextStyles.semiBold(
                          16.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(10.h),
                Text(
                  'Only ${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString ?? '0')?.group(0) ?? '0') / 52).toStringAsFixed(2)} per week',
                  style: TextStyles.medium(18.sp, fontColor: AppColors.red),
                ),
                Gap(10.h),
                CommonButton(
                  onPressed: () async {
                    if (isFree) {
                      alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverYearlyPlan(
                            pl, page ?? 'Home');
                      }
                    }
                  },
                  widget: Text(
                    'Claim Now',
                    style:
                        TextStyles.semiBold(22.sp, fontColor: AppColors.white),
                  ),
                ).paddingSymmetric(horizontal: 50.w),
                Gap(10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const TermsOfUsePage());
                      },
                      child: Text(
                        'Terms of Service',
                        style: TextStyles.bold(16.sp,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.black),
                      ),
                    ),
                    Text(
                      ' | ',
                      style: TextStyles.medium(16.sp,
                          fontColor: AppColors.blueShade2nd),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const PrivacyPolicyPage());
                      },
                      child: Text(
                        'Privacy Policy.',
                        style: TextStyles.bold(16.sp,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.black),
                      ),
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// NEEL * SET VAR BECAUSE SOME TIME IT THROWS ERROR = type 'List<Object?>' is not a subtype of type 'String?'
  var page = Get.arguments;
  // String? page = Get.arguments;

  @override
  void onInit() {
    getFreeTrialPrice();
    getDiscountPrice();
    startTimer();
    super.onInit();
  }

  manageIApCloseCount() {
    if (page == 'Home') {
      HomePageController homeController = Get.find();
      homeController.iapCloseCount = homeController.iapCloseCount + 1;
    }
  }

  onCloseTap(ProgressLoader pl) async {
    if (appController.isOfferEveryTimeOnIAPBack) {
      if (page == 'Splash' || page == 'Login' || page == 'Intro') {
        FirebaseEvents.setFirebaseEvent(
            'new_subscription_close_event_home', {});
        if (appController.isShowSplashAdAfterIAP) {
          adService.loadSplashOpenAd(AdsLabel.splashOpenApp, () async {
            await Get.offAllNamed(Routes.HOME_PAGE);
          });
        } else {
          await Get.offAllNamed(Routes.HOME_PAGE);
        }
      } else {
        if (RevenueCatService.silverYearlyPackage?.introductoryPrice != null) {
          Get.back();
          Get.to(() => DiscountOfferScreen(
                page: page ?? 'Home',
              ));
        } else {
          Get.back();
        }
      }
    } else {
      if (page == 'Home') {
        FirebaseEvents.setFirebaseEvent(
            'new_subscription_close_event_home', {});
        Get.back();
        HomePageController homeController = Get.find();
        log('homeController.iapCloseCount :- ${homeController.iapCloseCount}');
        if (RevenueCatService.isAbandonedPurchase ||
            homeController.iapCloseCount == 3) {
          homeController.iapCloseCount = 0;
          if (RevenueCatService.silverYearlyPackage?.introductoryPrice !=
              null) {
            await Get.dialog(offerDialog(pl));
          }
        }
        if (RevenueCatService.isAbandonedPurchase == true) {
          homeController.iapCloseCount = 0;
        }
      } else if (page == 'Intro') {
        if (appController.isShowSplashAdAfterIAP) {
          adService.loadSplashOpenAd(AdsLabel.splashOpenApp, () async {
            if (appController.onbordingAfterSplash) {
              FirebaseEvents.setFirebaseEvent(
                  'new_subscription_close_event_register', {});
              await Get.offAllNamed(Routes.REGISTER_PAGE);
            } else if (StorageService.getIsBusinessCreated() == false) {
              FirebaseEvents.setFirebaseEvent(
                  'new_subscription_close_event_business_details', {});
              await Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
            } else {
              FirebaseEvents.setFirebaseEvent(
                  'new_subscription_close_event_home', {});
              await Get.offAllNamed(Routes.HOME_PAGE);
            }
          });
        } else {
          if (appController.onbordingAfterSplash) {
            FirebaseEvents.setFirebaseEvent(
                'new_subscription_close_event_register', {});
            await Get.offAllNamed(Routes.REGISTER_PAGE);
          } else if (StorageService.getIsBusinessCreated() == false) {
            FirebaseEvents.setFirebaseEvent(
                'new_subscription_close_event_business_details', {});
            await Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
          } else {
            FirebaseEvents.setFirebaseEvent(
                'new_subscription_close_event_home', {});
            await Get.offAllNamed(Routes.HOME_PAGE);
          }
        }
      } else if (page == 'Splash' || page == 'Login') {
        FirebaseEvents.setFirebaseEvent(
            'new_subscription_close_event_home', {});
        if (appController.isShowSplashAdAfterIAP) {
          adService.loadSplashOpenAd(AdsLabel.splashOpenApp, () async {
            await Get.offAllNamed(Routes.HOME_PAGE);
          });
        } else {
          await Get.offAllNamed(Routes.HOME_PAGE);
        }
      } else {
        Get.back();
      }
    }
  }
}

alreadyPurchasedDialog() {
  Get.defaultDialog(
    radius: 20.r,
    contentPadding: EdgeInsets.zero,
    title: '',
    titlePadding: EdgeInsets.zero,
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Assets.icons.alreadyPurchased.svg(
          height: 100.h,
          width: 100.w,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 35.w),
          child: Text(
            'You’ve Already Purchased This Subscription.',
            textAlign: TextAlign.center,
            style: TextStyles.bold(
              20.sp,
              fontColor: AppColors.black,
            ),
          ),
        ),
        Gap(14.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 35.w),
          child: Text(
            'Enjoy all the premium features you need with complete ease!',
            textAlign: TextAlign.center,
            style: TextStyles.medium(
              16.sp,
              fontColor: AppColors.grey929da9,
            ),
          ),
        ),
        Gap(20.h),
        Container(
          height: 60.h,
          width: Get.width,
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppColors.transparent,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: const Color(0xffDAE5F0)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text(
                    'Plan',
                    style: TextStyles.medium(
                      16.sp,
                      fontColor: AppColors().dynamicThemeColor,
                    ),
                  ),
                ),
              ),
              const VerticalDivider(),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 20.sp),
                  child: Text(
                    (RevenueCatService.identifire ?? '')
                            .toLowerCase()
                            .contains('month')
                        ? '${RevenueCatService.planName ?? ''} (Monthly)'
                        : (RevenueCatService.identifire ?? '')
                                .toLowerCase()
                                .contains('year')
                            ? '${RevenueCatService.planName ?? ''} (Yearly)'
                            : RevenueCatService.planName ?? '',
                    style: TextStyles.medium(
                      14.sp,
                      fontColor: AppColors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Gap(10.h),
        Container(
          height: 60.h,
          width: Get.width,
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppColors.transparent,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: const Color(0xffDAE5F0)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text(
                    'Next Billing Date ',
                    style: TextStyles.medium(
                      16.sp,
                      fontColor: AppColors().dynamicThemeColor,
                    ),
                  ),
                ),
              ),
              const VerticalDivider(),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 20.sp),
                  child: Text(
                    DateFormat('dd/MM/yyyy')
                        .format(RevenueCatService.lastDate ?? DateTime.now()),
                    style: TextStyles.medium(
                      14.sp,
                      fontColor: AppColors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Gap(10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CommonButton(
            onPressed: () {
              Get.back();
            },
            widget: Text(
              'Cancel',
              style: TextStyles.semiBold(
                18.sp,
                fontColor: AppColors.white,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
