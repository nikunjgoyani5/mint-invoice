import 'dart:async';
import 'dart:developer';
import '../../../main.dart';
import '../../service/storage/storage_service.dart';
import '../../utils/firebase_events.dart';
import '../../utils/user_free_session.dart';
import '../firebase_config.dart';
import 'ad_label.dart';
import 'ads_helper.dart';
import '../connectivity_check/connectivity.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class ADService {
  AppOpenAd? appOpenAd;
  InterstitialAd? interstitialAd;
  static NativeAd? nativeAd;
  static bool isNativeAdLoaded = false;
  static bool isNativeAdShowing = false;
  bool isOpenAdLoaded = false;
  bool isInterAdLoaded = false;
  bool isInterAdShow = false;
  bool isOpenAdShow = false;
  int adCounter = 0;

  loadInterAds(String adLbl) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (StorageService.getSubStatus() == false) {
        if (!networkConnectionServices.isNetworkConnected ||
            !adsHelper.getshowAds() ||
            isInterAdLoaded) {
          Get.log('$isInterAdLoaded Intresital Loaded');
          return;
        }
        Get.log('Intresital Loaded');
        await InterstitialAd.load(
            adUnitId: adsHelper.intrestialAdId(adLbl),
            request: const AdRequest(),
            adLoadCallback: InterstitialAdLoadCallback(
              onAdLoaded: (ad) {
                Get.log('$ad Loaded');
                isInterAdLoaded = true;
                interstitialAd = ad;
              },
              onAdFailedToLoad: (error) {
                isInterAdLoaded = false;
                interstitialAd = null;
              },
            ));
      }
    }
  }

  showInterAds(
    VoidCallback afterAd,
    String adLbl,
  ) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (StorageService.getSubStatus() == false) {
        if (networkConnectionServices.isNetworkConnected &&
            adsHelper.getshowAds() &&
            isInterAdLoaded) {
          if (firebaseRemoteConfigService
                      .getFirebaseAdsData()
                      .otherAdsWithCounter ==
                  false &&
              adLbl != AdsLabel.homeIntrestitial) {
            if (adsHelper.getAdsIsEnable(adLbl)) {
              interstitialAd!.fullScreenContentCallback =
                  FullScreenContentCallback(
                onAdShowedFullScreenContent: (ad) {
                  isInterAdShow = true;
                  afterAd();
                },
                onAdDismissedFullScreenContent: (ad) {
                  isInterAdShow = false;
                  isInterAdLoaded = false;
                  ad.dispose();
                  interstitialAd = null;
                  loadInterAds(adLbl);
                },
                onAdFailedToShowFullScreenContent: (ad, error) {
                  afterAd();
                  isInterAdShow = false;
                  isInterAdLoaded = false;
                  ad.dispose();
                  interstitialAd = null;
                  loadInterAds(adLbl);
                },
              );
              isInterAdShow = true;
              await interstitialAd!.show();
            } else {
              afterAd();
            }
          }

          if ((adCounter %
                      (firebaseRemoteConfigService
                              .getFirebaseAdsData()
                              .userClickCounter ??
                          3) !=
                  0) ||
              firebaseRemoteConfigService.getFirebaseAdsData().homeScreenAds ==
                      false &&
                  adCounter == 0) {
            Get.log('$adCounter Intresital adCount');
            afterAd();
            adCounter++;
            return;
          }
          adCounter++;

          if (adsHelper.getAdsIsEnable(adLbl)) {
            interstitialAd!.fullScreenContentCallback =
                FullScreenContentCallback(
              onAdShowedFullScreenContent: (ad) {
                isInterAdShow = true;
                afterAd();
              },
              onAdDismissedFullScreenContent: (ad) {
                isInterAdShow = false;
                isInterAdLoaded = false;
                ad.dispose();
                interstitialAd = null;
                loadInterAds(adLbl);
              },
              onAdFailedToShowFullScreenContent: (ad, error) {
                afterAd();
                isInterAdShow = false;
                isInterAdLoaded = false;
                ad.dispose();
                interstitialAd = null;
                loadInterAds(adLbl);
              },
            );
            isInterAdShow = true;
            await interstitialAd!.show();
          } else {
            afterAd();
          }
        } else {
          afterAd();
        }
      } else {
        afterAd();
      }
    } else {
      afterAd();
    }
  }

  loadOpenAd(String adLbl) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (StorageService.getSubStatus() == false) {
        if (!networkConnectionServices.isNetworkConnected ||
            !adsHelper.getshowAds() ||
            !adsHelper.getAdsIsEnable(adLbl) ||
            isOpenAdLoaded ||
            isInterAdShow ||
            isOpenAdShow) {
          return;
        }

        await AppOpenAd.load(
          adUnitId: adsHelper.openAppAdId(adLbl),
          request: const AdRequest(),
          adLoadCallback: AppOpenAdLoadCallback(
            onAdLoaded: (ad) {
              isOpenAdLoaded = true;
              appOpenAd = ad;
            },
            onAdFailedToLoad: (error) {
              isOpenAdLoaded = false;
              appOpenAd = null;
            },
          ),
          // orientation: 0,
        );
      }
    }
  }

  showOpenAd(String adLbl) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (StorageService.getSubStatus() == false) {
        if (!networkConnectionServices.isNetworkConnected ||
            !adsHelper.getAdsIsEnable(adLbl)) {
          return;
        }

        if (networkConnectionServices.isNetworkConnected &&
            adsHelper.getshowAds() &&
            isOpenAdLoaded &&
            !isInterAdShow &&
            !isOpenAdShow) {
          // if (adsHelper.getPublisherAdmob(adLbl)) {
          if (appOpenAd != null) {
            appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
              onAdShowedFullScreenContent: (ad) {
                isOpenAdShow = true;
              },
              onAdDismissedFullScreenContent: (ad) {
                isOpenAdShow = false;
                isOpenAdLoaded = false;
                ad.dispose();
                appOpenAd = null;
              },
              onAdFailedToShowFullScreenContent: (ad, error) {
                isOpenAdShow = false;
                isOpenAdLoaded = false;
                ad.dispose();
                appOpenAd = null;
              },
            );
            isOpenAdShow = true;
            await appOpenAd!.show();
          }
          // } else {
          //   isOpenAdShow = true;
          // }
        }
      }
    }
  }

  loadSplashOpenAd(String adLbl, VoidCallback afterAd,
      {String? storedPin}) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (subActive == false || StorageService.getSubStatus() == false) {
        if (!networkConnectionServices.isNetworkConnected ||
            !adsHelper.getshowAds()) {
          if (!networkConnectionServices.isNetworkConnected) {
            FirebaseEvents.setFirebaseEvent(
                'splashOpen_app_ad_no_internet', {});
          }
          Timer(const Duration(milliseconds: 100), () {
            afterAd();
          });
        } else {
          AppOpenAd.load(
            adUnitId: adsHelper.openAppAdId(adLbl),
            request: const AdRequest(),
            adLoadCallback: AppOpenAdLoadCallback(
              onAdLoaded: (ad) {
                FirebaseEvents.setFirebaseEvent(
                    'splashOpen_app_ad_loaded_success', {});
                log('✅ Ad Loaded Successfully');
                isOpenAdLoaded = true;
                appOpenAd = ad;
                showSplashOpenAd(afterAd, storedPin ?? '');
              },
              onAdFailedToLoad: (error) {
                FirebaseEvents.setFirebaseEvent(
                    'splashOpen_app_ad_load_failed', {'error': error.message});
                log('❌ Ad Load Failed: ${error.message}');

                isInterAdLoaded = false;
                Timer(const Duration(milliseconds: 100), () async {
                  afterAd();
                });
                appOpenAd = null;
              },
            ),
          );
        }
      } else {
        FirebaseEvents.setFirebaseEvent(
            'splashOpen_app_ad_skipped_sub_active', {});
        log('⚠️ Ad Skipped: User is Subscribed');

        isInterAdLoaded = false;
        Timer(const Duration(milliseconds: 100), () async {
          afterAd();
        });
        appOpenAd = null;
      }
    } else {
      Timer(const Duration(milliseconds: 100), () {
        afterAd();
      });
    }
  }

  showSplashOpenAd(VoidCallback afterAd, String storedPin) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (StorageService.getSubStatus() == false) {
        if (!networkConnectionServices.isNetworkConnected ||
            !adsHelper.getshowAds()) {
          if (!networkConnectionServices.isNetworkConnected) {
            FirebaseEvents.setFirebaseEvent(
                'splashOpen_app_ad_no_internet', {});
          }
          Timer(const Duration(milliseconds: 100), () {
            afterAd();
          });
        } else {
          appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdShowedFullScreenContent: (ad) {
              FirebaseEvents.setFirebaseEvent(
                  'splashOpen_app_ad_showed_success', {});
              log('🎥 Ad Showing on Screen');

              isOpenAdShow = true;
            },
            onAdClicked: (ad) {
              FirebaseEvents.setFirebaseEvent('splashOpen_app_ad_clicked', {});
              log('🖱️ Ad Clicked by User');
            },
            onAdDismissedFullScreenContent: (ad) async {
              FirebaseEvents.setFirebaseEvent(
                  'splashOpen_app_ad_dismissed', {});
              log('❎ Ad Dismissed by User');

              isOpenAdShow = false;
              isOpenAdLoaded = false;
              ad.dispose();
              appOpenAd = null;
              afterAd();
            },
            onAdFailedToShowFullScreenContent: (ad, error) async {
              FirebaseEvents.setFirebaseEvent(
                  'splashOpen_app_ad_show_failed', {'error': error.message});
              log('❌ Ad Failed to Show: ${error.message}');

              isOpenAdShow = false;
              isOpenAdLoaded = false;
              ad.dispose();
              appOpenAd = null;
              afterAd();
            },
          );
          await appOpenAd!.show();
        }
      } else {
        FirebaseEvents.setFirebaseEvent(
            'splashOpen_app_ad_skipped_sub_active', {});
        log('⚠️ Ad Skipped: User is Subscribed');

        isOpenAdShow = false;
        isOpenAdLoaded = false;
        appOpenAd = null;
        afterAd();
      }
    } else {
      afterAd();
    }
  }

  loadNativeAd(String adsLabel) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (StorageService.getSubStatus() == false) {
        if (!networkConnectionServices.isNetworkConnected ||
            !adsHelper.getshowAds() ||
            !adsHelper.getAdsIsEnable(adsLabel)) {
          nativeAd = null;
          return;
        }
        nativeAd = NativeAd(
          factoryId: 'nativeAd',
          adUnitId: adsHelper.nativeAdId(adsLabel),
          listener: NativeAdListener(
            onAdLoaded: (ad) {
              // debugPrint('$ad NativeAd loaded.');
              isNativeAdLoaded = true;
              // nativeAd = ad as NativeAd;

              // debugPrint("Native Ad Loaded === $nativeAd");
            },
            onAdWillDismissScreen: (ad) {
              isNativeAdLoaded = false;
              isNativeAdShowing = false;

              ad.dispose();
              nativeAd = null;
              loadNativeAd(adsLabel);
            },
            onAdFailedToLoad: (ad, error) {
              isNativeAdLoaded = false;
              // debugPrint("Native Ad Failed === ${error.message.toString()}");
            },
          ),
          request: const AdRequest(),
        );
        nativeAd!.load();
      }
    }
  }

  Future<bool> showNativeAds(String adLabel) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (StorageService.getSubStatus() == false) {
        if (!networkConnectionServices.isNetworkConnected ||
            !adsHelper.getAdsIsEnable(adLabel)) {
          isNativeAdShowing = false;
          return false;
        }
        if (adsHelper.getshowAds()) {
          isNativeAdShowing = true;
          return true;
        } else {
          isNativeAdShowing = false;
          return false;
        }
      } else {
        return false;
      }
    } else {
      return false;
    }
  }

  loadAndShowInterstitialAd(
      String adId, String adLbl, VoidCallback afterAd) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (StorageService.getSubStatus() == false) {
        if (!networkConnectionServices.isNetworkConnected ||
            !adsHelper.getshowAds()) {
          if (!networkConnectionServices.isNetworkConnected) {
            FirebaseEvents.setFirebaseEvent(
                'splash_interstitial_ad_no_internet', {});
            log('⚠️ No Internet: Interstitial Ad Not Loaded');
          }

          Future.delayed(const Duration(milliseconds: 100), () {
            afterAd();
          });
          return;
        }

        if (isInterAdLoaded) {
          FirebaseEvents.setFirebaseEvent(
              'splash_interstitial_ad_not_ready', {});
          log('⚠️ Interstitial Ad Already Loaded');

          Future.delayed(const Duration(milliseconds: 100), () {
            afterAd();
          });
          return;
        }

        log('📢 Loading Interstitial Ad...');
        await InterstitialAd.load(
          adUnitId: adId,
          request: const AdRequest(),
          adLoadCallback: InterstitialAdLoadCallback(
            onAdLoaded: (ad) {
              FirebaseEvents.setFirebaseEvent(
                  'splash_interstitial_ad_loaded_success', {});
              log('✅ Interstitial Ad Loaded');

              isInterAdLoaded = true;
              interstitialAd = ad;
              showSplashInterAds(adLbl, afterAd);
            },
            onAdFailedToLoad: (error) {
              FirebaseEvents.setFirebaseEvent(
                  'splash_interstitial_ad_load_failed',
                  {'error': error.message});
              log('❌ Interstitial Ad Load Failed: ${error.message}');

              isInterAdLoaded = false;
              interstitialAd = null;
              afterAd();
            },
          ),
        );
      } else {
        FirebaseEvents.setFirebaseEvent(
            'splash_interstitial_ad_skipped_sub_active', {});
        log('⚠️ Ad Skipped: User is Subscribed');

        isInterAdLoaded = false;
        interstitialAd = null;
        afterAd();
      }
    } else {
      afterAd();
    }
  }

  showSplashInterAds(String adLbl, VoidCallback afterAd) async {
    if (await UserFreeSession.isSessionLimitReached() == true) {
      if (adsHelper.getAdsIsEnable(adLbl)) {
        interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
          onAdShowedFullScreenContent: (ad) {
            FirebaseEvents.setFirebaseEvent(
                'splash_interstitial_ad_showed_success', {});
            log('🎥 Interstitial Ad is Showing');

            isInterAdShow = true;
          },
          onAdClicked: (ad) {
            FirebaseEvents.setFirebaseEvent(
                'splash_interstitial_ad_clicked', {});
            log('🖱️ Interstitial Ad Clicked');
          },
          onAdDismissedFullScreenContent: (ad) {
            FirebaseEvents.setFirebaseEvent(
                'splash_interstitial_ad_dismissed', {});
            log('❎ Interstitial Ad Dismissed by User');

            isInterAdShow = false;
            isInterAdLoaded = false;
            ad.dispose();
            interstitialAd = null;
            afterAd();
            loadInterAds(AdsLabel.homeIntrestitial);
          },
          onAdFailedToShowFullScreenContent: (ad, error) {
            FirebaseEvents.setFirebaseEvent(
                'splash_interstitial_ad_show_failed', {'error': error.message});
            log('❌ Interstitial Ad Failed to Show: ${error.message}');

            isInterAdShow = false;
            isInterAdLoaded = false;
            ad.dispose();
            interstitialAd = null;
            afterAd();
            loadInterAds(AdsLabel.homeIntrestitial);
          },
        );

        isInterAdShow = true;
        await interstitialAd!.show();
      } else {
        FirebaseEvents.setFirebaseEvent('splash_interstitial_ad_not_ready', {});
        log('⚠️ Interstitial Ad Not Ready to Show');
        afterAd();
      }
    } else {
      afterAd();
    }
  }
}

ADService adService = ADService();
