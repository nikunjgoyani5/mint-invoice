import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../../utils/firebase_events.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../new_iap_screen/views/discount_offer_screen.dart';

class FourthIapScreenController extends GetxController {
  bool isShowCloseIcon = false;
  bool isYearlySelected = false;
  bool isMonthlySelected = false;
  bool isWeeklySelected = true;
  String? freeTrialPrice;
  String? discountPrice;
  String? discountPercentage;

  final List<Map<String, String>> items = [
    {
      'image': Assets.images.iapSlider1.path,
      'text': 'Create Unlimited \nProfessional Invoices'
    },
    {
      'image': Assets.images.iapSlider2.path,
      'text': 'Personalize with Your \nLogo and Signature'
    },
    {
      'image': Assets.images.iapSlider3.path,
      'text': 'Simplify Your \nBilling Process'
    },
    {
      'image': Assets.images.iapSlider4.path,
      'text': 'Track earnings, overdue \npayments, and tax reports'
    },
  ];
  int currentIndex = 0;
  late Timer timer;
  double opacity = 1.0;

  @override
  void onClose() {
    timer.cancel();
    super.onClose();
  }

  void startAnimationLoop() {
    timer = Timer.periodic(const Duration(seconds: 4), (timer) async {
      opacity = 0.0;
      update();
      await Future.delayed(const Duration(milliseconds: 800), () {
        opacity = 1.0;
        update();
      });

      currentIndex = (currentIndex + 1) % items.length;
    });
    update();
  }

  var page = Get.arguments;

  @override
  void onInit() {
    adService.loadInterAds(AdsLabel.iapBackIntrestitial);
    FirebaseEvents.setFirebaseEvent('forth_iap_screen', {});
    startAnimationLoop();
    hideCloseBtnFunc();
    getFreeTrialPrice();
    getDiscountPrice();
    log('Page is :- $page');
    super.onInit();
  }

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

  hideCloseBtnFunc() {
    isShowCloseIcon = false;
    Timer(
      const Duration(seconds: 3),
      () {
        isShowCloseIcon = true;
        update();
      },
    );
  }

  onCloseTap(ProgressLoader pl) async {
    if (appController.isOfferEveryTimeOnIAPBack) {
      if (page == 'Splash' || page == 'Login' || page == 'Intro') {
        FirebaseEvents.setFirebaseEvent('forth_iap_close_event_home', {});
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
        FirebaseEvents.setFirebaseEvent('forth_iap_close_event_home', {});
        Get.back();
        HomePageController homeController = Get.find();
        log('homeController.iapCloseCount :- ${homeController.iapCloseCount}');
        if (RevenueCatService.isAbandonedPurchase ||
            homeController.iapCloseCount == 3) {
          homeController.iapCloseCount = 0;
          if (RevenueCatService.silverYearlyPackage?.introductoryPrice !=
              null) {
            Get.back();
            Get.to(() => DiscountOfferScreen(
                  page: page ?? 'Home',
                ));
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
        FirebaseEvents.setFirebaseEvent('forth_iap_close_event_home', {});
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
                              : (RevenueCatService.identifire ?? '')
                                      .toLowerCase()
                                      .contains('week')
                                  ? '${RevenueCatService.planName ?? ''} (Weekly)'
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
}
