import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_helper.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/connectivity_check/connectivity.dart';
import '../../../data/firebase_config.dart';
import '../../../data/models/user_model.dart';
import '../../../service/firebase/firestore_db_service.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/no_internet_screen.dart';
import '../../../utils/firebase_events.dart';
import '../../../utils/user_free_session.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../pin_page/views/splash_pin_page.dart';

class SplashPageController extends GetxController {
  String storedPin = '0';

  getPin() {
    try {
      storedPin = StorageService.getPin();
      log('STORED PIN == $storedPin');
    } catch (e) {
      log('GET PIN ERROR == == == $e');
    }
  }

  @override
  Future<void> onInit() async {
    getPin();
    log('StorageService.getIsIntro() :- ${StorageService.getIsIntro()}');
    log('StorageService.getToken() :- ${StorageService.getToken()}');
    log('StorageService.getIsBusinessCreated() :- ${StorageService.getIsBusinessCreated()}');
    log('StorageService.getSubStatus() :- ${StorageService.getSubStatus()}');
    FirebaseEvents.setFirebaseEvent('Splash_Screen', {});
    if (networkConnectionServices.isNetworkConnected) {
      if (appController.deviceId != null) {
        FirestoreDbService.addOrUpdateUserInFirestore(
            appController.deviceId ?? '');
      }
    }
    if (appController.isLoginAnonymous) {
      if (StorageService.getToken() == null) {
        await loginWithGuest(appController.deviceId ?? '');
      } else if (StorageService.getSelectedBusinessName() == null) {
        await loginWithGuest(appController.deviceId ?? '');
      } else {
        if (subActive == false) {
          if (AdsHelper().getAdsType(AdsLabel.splashOpenApp) ==
              'interstitial') {
            await adService.loadAndShowInterstitialAd(
              firebaseRemoteConfigService
                      .adsJsonDataModel?.splashInterstitialId ??
                  'ca-app-pub-3940256099942544/1033173712',
              AdsLabel.splashOpenApp,
              () async {
                navigateToFunction();
              },
            );
          } else {
            adService.loadSplashOpenAd(
              AdsLabel.splashOpenApp,
              () async {
                navigateToFunction();
              },
              storedPin: storedPin,
            );
          }
        } else {
          Future.delayed(const Duration(milliseconds: 100), () {
            navigateToFunction();
          });
        }
      }
    }

    // Future.delayed(const Duration(seconds: 1)).then(
    //   (value) {
    //     Get.offAllNamed(Routes.LOG_IN_OPTION_PAGE);
    //   },
    // );
    super.onInit();
  }

  Future<void> loginWithGuest(String deviceId) async {
    if (networkConnectionServices.isNetworkConnected == true) {
      try {
        FirebaseEvents.setFirebaseEvent(
            'anonymous_requested', {'deviceId': deviceId});
        UsersModel? res = await AuthRepository.loginWithGuest(
          deviceId: deviceId, // FIXED HERE
        );
        FirebaseEvents.setFirebaseEvent('anonymous_response_success', {});
        StorageService.storeToken(res?.data?.token ?? '');
        log('Get Token :- ${StorageService.getToken()}');
        StorageService.saveEmail(res?.data?.user?.email ?? '');
        StorageService.saveWithoutIAPUsingFeatureCount(int.tryParse(
                res?.data?.user?.withoutIAPUsingFeatureCounts?.toString() ??
                    '0') ??
            0);
        log('Get withoutIAPUsingFeatureCounts :- ${StorageService.getWithoutIAPUsingFeatureCount()}');
        appController.user = res?.data?.user;

        if (appController.user?.businesses != null &&
            appController.user!.businesses!.isNotEmpty) {
          appController.selectedBusiness = res?.data?.user?.businesses?.first;
          appController.userBusinessList
              .addAll(res?.data?.user?.businesses ?? []);
          StorageService.saveBusinessId(
              res?.data?.user?.businesses?.first.id ?? '');
          StorageService.saveUserSessionCount(
              res?.data?.user?.currentUserSessionCount ?? 0);
          StorageService.saveIsBusinessCreated(true);
          StorageService.saveSelectedBusinessName(
              res?.data?.user?.businesses?.first.name ?? '');

          if (Get.isRegistered<HomePageController>()) {
            HomePageController homeController = Get.find();
            homeController.selectedDashboardTab = DashboardTab.invoice;
            homeController.selectedType = Types.invoice;
            homeController.selectedInvoiceFilter = InvoiceFilter.all;
            homeController.onInit();
          }

          if (res?.data?.user?.role == 'guest') {
            StorageService.saveUserRole(res?.data?.user?.role ?? 'guest');
            log('Get Role :- ${StorageService.getUserRole()}');
            FirebaseEvents.setFirebaseEvent('guest_mode_home_redirect', {});

            if (res?.data?.user?.businesses?.first.name == null) {
              await createByDefaultbusinessName();
            } else {
              await handleAdAndNavigation();
            }
          } else {
            await handleAdAndNavigation();
          }
        } else {
          if (StorageService.getIsIntro() == true &&
              !appController.onbordingAfterSplash) {
            if (appController.isShowIntroAndIAP) {
              Get.offAllNamed(Routes.INTRO_SCREEN);
            } else {
              Get.offAllNamed(Routes.HOME_PAGE);
            }
          } else {
            Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
          }
        }
      } on DioException catch (e) {
        FirebaseEvents.setFirebaseEvent('anonymous_response_failed', {});
        showSnackBar(
            title: 'Guest Login!',
            message: e.response != null
                ? e.response?.data != null
                    ? e.response?.data['message']?.toString() ??
                        'Something went wrong.'
                    : 'Something went wrong.'
                : 'Something went wrong.',
            bgColor: AppColors.red);
      } catch (e) {
        log('Guest Login Error:=  $e');
      }
    } else {
      Future.delayed(
        const Duration(seconds: 1),
        () async {
          await Get.to(() => const NoInternetScreen(
                page: 'Splash',
              ));
        },
      );
    }
  }

  Future<void> handleAdAndNavigation() async {
    if (appController.isShowSplashAdAfterIAP) {
      navigateToFunction();
    } else {
      if (AdsHelper().getAdsType(AdsLabel.splashOpenApp) == 'interstitial') {
        await adService.loadAndShowInterstitialAd(
          firebaseRemoteConfigService.adsJsonDataModel?.splashInterstitialId ??
              'ca-app-pub-3940256099942544/1033173712',
          AdsLabel.splashOpenApp,
          () async {
            if (!appController.isUserGuest &&
                StorageService.getToken() == null) {
              await Get.offAllNamed(Routes.LOG_IN_OPTION_PAGE);
            } else {
              navigateToFunction();
            }
          },
        );
      } else {
        adService.loadSplashOpenAd(
          AdsLabel.splashOpenApp,
          () async {
            navigateToFunction();
          },
          storedPin: storedPin,
        );
      }
    }
  }

  Future<void> navigateToFunction() async {
    // Check if PIN lock is enabled and storedPin is set
    if (storedPin != '0' && StorageService.getUsePinToUnlock()) {
      Get.offAll(() => SplashPinPage(), arguments: true);
      return;
    }

    // Check if Intro Screen should be shown
    if (StorageService.getIsIntro() && appController.onbordingAfterSplash) {
      FirebaseEvents.setFirebaseEvent('splash_after_intro_screen', {});

      if (appController.isShowIntroAndIAP) {
        Get.offAllNamed(Routes.ONBOARDING);
      } else {
        Get.offAllNamed(Routes.HOME_PAGE);
      }
      return;
    }

    // Check if user is registered
    if (StorageService.getToken() == null) {
      FirebaseEvents.setFirebaseEvent('splash_after_register_screen', {});
      await Get.offAllNamed(Routes.REGISTER_PAGE);
      return;
    }

    // Check Subscription Status
    bool isSubscriptionActive = (StorageService.getSubStatus() ?? false);
    if (!isSubscriptionActive) {
      FirebaseEvents.setFirebaseEvent('splash_after_iap_screen', {});

      if (appController.isShowIAPOnSplash &&
          await UserFreeSession.isSessionLimitReached() == true) {
        switch (appController.iapScreenIndex) {
          case 0:
            Get.offAllNamed(Routes.SUBSCRIPTION_PAGE);
            break;
          case 1:
            await Get.offAllNamed(Routes.NEW_IAP_SCREEN, arguments: 'Splash');
            break;
          case 2:
            Get.offAllNamed(Routes.SECOUND_IAP_SCREEN, arguments: 'Splash');
            break;
          case 3:
            Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Splash');
            break;
          case 4:
          default:
            Get.offAllNamed(Routes.FORTH_IAP_SCREEN, arguments: 'Splash');
            break;
        }
      } else {
        Get.offAllNamed(Routes.HOME_PAGE);
      }
      return;
    }

    // Default case - Go to Home Page
    FirebaseEvents.setFirebaseEvent('splash_after_home_screen', {});
    await Get.offAllNamed(Routes.HOME_PAGE);
  }

  Future<void> createByDefaultbusinessName() async {
    try {
      final res = await BusinessDetailsRepository.updateBusinessDetails(
        businessId: appController.selectedBusiness!.id,
        businessName: 'Invoice Business',
      );
      await appController.getAllBusinessInfo();
      StorageService.saveSelectedBusinessName('Invoice Business');
      if (StorageService.getIsIntro() && appController.onbordingAfterSplash) {
        FirebaseEvents.setFirebaseEvent('splash_after_intro_screen', {});
        if (appController.isShowIntroAndIAP) {
          Get.offAllNamed(Routes.ONBOARDING);
        } else {
          Get.offAllNamed(Routes.HOME_PAGE);
        }
        return;
      }

      if (appController.isShowIAPOnSplash) {
        bool isSubscriptionActive = (StorageService.getSubStatus() ?? false);
        if (!isSubscriptionActive) {
          if (appController.iapScreenIndex == 0) {
            Get.offAllNamed(Routes.SUBSCRIPTION_PAGE);
          } else if (appController.iapScreenIndex == 1) {
            await Get.offAllNamed(Routes.NEW_IAP_SCREEN, arguments: 'Splash');
          } else if (appController.iapScreenIndex == 2) {
            Get.offAllNamed(Routes.SECOUND_IAP_SCREEN, arguments: 'Splash');
          } else if (appController.iapScreenIndex == 3) {
            Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Splash');
          } else if (appController.iapScreenIndex == 4) {
            Get.offAllNamed(Routes.FORTH_IAP_SCREEN, arguments: 'Splash');
          } else {
            Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Splash');
          }
        } else {
          Get.offAllNamed(Routes.HOME_PAGE);
        }
      } else {
        Get.offAllNamed(Routes.HOME_PAGE);
      }

      appController.update();
    } on DioException catch (e) {
      showSnackBar(
          title: 'Business',
          message: e.response?.data['message'] ?? '',
          bgColor: AppColors.red);
    } catch (e) {
      log('$e');
    }
  }
}
