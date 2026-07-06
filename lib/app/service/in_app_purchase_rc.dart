import 'package:purchases_flutter/purchases_flutter.dart';

import '../../exports.dart';
import '../../main.dart';
import '../data/connectivity_check/connectivity.dart';
import '../data/repositories/subscription_repository.dart';
import '../modules/home_page/controllers/home_page_controller.dart';
import '../modules/settings_page/controllers/settings_page_controller.dart';
import '../theme/common_widget/common_snack_bar.dart';
import '../utils/app_keys.dart';
import 'single_tons_data.dart';

class RevenueCatService {
  static StoreProduct? silverYearlyPackage;
  static StoreProduct? silverWeeklyPackage;
  static StoreProduct? silverMonthlyPackage;
  static String? planName;
  static String? identifire;
  static DateTime? lastDate;
  static CustomerInfo? customerInfoo;

  /// ABANDONEED PURCHASE MEANS USER OPEN BOTTOMSHEET FOR PURCHASE BUT HE IS NOT PURCHASE SUBSCRIPTION.
  static bool isAbandonedPurchase = false;

  static Future<void> initRevenueCat() async {
    await _configureSDK();
    await initPlatformState();
    await getOfferings();
    try {
      CustomerInfo customerInfo = await Purchases.getCustomerInfo();
      customerInfoo = customerInfo;

      if (customerInfo.entitlements.active.isEmpty) {
        subActive = false;
        StorageService.saveSubStatus(false);
      } else {
        subActive = true;
        StorageService.saveSubStatus(true);
        String key =
            customerInfo.entitlements.active.entries.first.key.toString();
        planName = customerInfo.entitlements.active[key]!.identifier;
        identifire = customerInfo.entitlements.active[key]!.productIdentifier;
        lastDate = DateTime.parse(
            customerInfo.entitlements.active[key]!.expirationDate.toString());
      }

      // log(jsonEncode(customerInfo));
      // if ((subActive ?? false)) {
      //   StorageService.saveSubStatus(true);
      // } else {
      //   StorageService.saveSubStatus(false);
      // }
    } catch (e) {
      log('INIT REVENUE CAT ## ERROR ## $e');
    }
  }

  static Future<void> _configureSDK() async {
    await Purchases.setLogLevel(LogLevel.debug);
    PurchasesConfiguration configuration;

    configuration = PurchasesConfiguration(Platform.isAndroid
        ? AppKeys.revenueCatAndroidKey
        : AppKeys.revenueCatAppleKey);

    await Purchases.configure(configuration);
  }

  static Future<void> initPlatformState() async {
    appData.appUserID = await Purchases.appUserID;
    Purchases.addCustomerInfoUpdateListener((customerInfo) async {
      appData.appUserID = await Purchases.appUserID;

      CustomerInfo customerInfo = await Purchases.getCustomerInfo();
      EntitlementInfo? planActive =
          customerInfo.entitlements.all[AppKeys.identifier];

      if (planActive != null && planActive.isActive) {
        appData.entitlementIsActive = planActive.isActive;
        return;
      }
    });
  }

  static Future<void> getOfferings() async {
    if (networkConnectionServices.isNetworkConnected == false) return;
    try {
      var offerings = await Purchases.getProducts([
        AppKeys.yearlySubApple,
        AppKeys.monthlySubApple,
        AppKeys.weeklySubApple,
      ]);

      if (offerings.isNotEmpty) {
        if (Platform.isIOS) {
          for (var element in offerings) {
            if (element.identifier == AppKeys.yearlySubApple) {
              silverYearlyPackage = element;
            } else if (element.identifier == AppKeys.monthlySubApple) {
              silverMonthlyPackage = element;
            } else if (element.identifier == AppKeys.weeklySubApple) {
              silverWeeklyPackage = element;
            }
          }
        } else {
          for (var element in offerings) {
            if (element.identifier == AppKeys.yearlySubGoogle) {
              silverYearlyPackage = element;
            } else if (element.identifier == AppKeys.monthlySubGoogle) {
              silverMonthlyPackage = element;
            } else if (element.identifier == AppKeys.weeklySubGoogle) {
              silverWeeklyPackage = element;
            }
          }
        }
      }
    } catch (e) {
      log('===ERRORS====${e.toString()}');
    }
  }

  static Future<void> purchaseSilverYearlyPlan(
      ProgressLoader pl, String page) async {
    try {
      await pl.show();
      if (silverYearlyPackage == null) return;
      CustomerInfo customerInfo =
          await Purchases.purchaseStoreProduct(silverYearlyPackage!);
      if (customerInfo.entitlements.all[AppKeys.identifier]?.isActive == true) {
        subActive = true;
        facebookAppEvents.logPurchase(
            amount: (RevenueCatService.silverYearlyPackage?.introductoryPrice !=
                    null)
                ? double.parse(RevenueCatService
                        .silverYearlyPackage?.introductoryPrice?.priceString
                        .toString() ??
                    '0')
                : double.parse(
                    RevenueCatService.silverYearlyPackage?.price.toString() ??
                        '0'),
            currency:
                RevenueCatService.silverYearlyPackage?.currencyCode ?? '');
        if ((subActive ?? false)) {
          StorageService.saveSubStatus(true);
        } else {
          StorageService.saveSubStatus(false);
        }

        log('<<<<< API CALL = START = AFTER SUBSCRIPTION >>>>> ${DateTime.now().hour}:${DateTime.now().minute}');
        if (page == 'Intro' && !appController.onbordingAfterSplash) {
          Response? res = await SubscriptionRepository.updateSubscription(
              originalAppUserId: customerInfo.originalAppUserId);
        } else if (page == 'Intro' && appController.onbordingAfterSplash) {
          log('API Not Calling Because User is not registered & login yet.');
        } else {
          try {
            Response? res = await SubscriptionRepository.updateSubscription(
                originalAppUserId: customerInfo.originalAppUserId);
          } catch (e) {
            log('Error In Sub API :- $e');
          }
        }
        log('##### ORIGINAL APP USER ID ##### ${customerInfo.originalAppUserId}');
        log('<<<<< API CALL = END = AFTER SUBSCRIPTION >>>>> ${DateTime.now().hour}:${DateTime.now().minute}');

        await getDataAfterPurchase();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find();
          homeController.update();
        }
        // Get.offAllNamed(Routes.HOME_PAGE);
        await pl.hide();
        isAbandonedPurchase = false;
        if (page == 'Home') {
          Get.back();
        } else if (page == 'Intro') {
          if (appController.onbordingAfterSplash) {
            Get.offAllNamed(Routes.REGISTER_PAGE);
          } else {
            Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
          }
        } else if (page == 'Splash') {
          Future.delayed(const Duration(milliseconds: 200), () {
            Get.offAllNamed(Routes.HOME_PAGE);
          });
        } else {
          Get.back();
        }
        showSnackBar(title: 'Done', message: 'Purchase completed.');
      } else {
        await pl.hide();
        // Get.back(closeOverlays: true);
      }
    } on PlatformException catch (e) {
      await pl.hide();
      if (e.code ==
          PurchasesErrorCode.purchaseCancelledError.index.toString()) {
        isAbandonedPurchase = true;
      }
    } catch (e) {
      await pl.hide();
      // Get.back(closeOverlays: true);
    }
  }

  static Future<void> purchaseSilverMonthlyPlan(
      ProgressLoader pl, String page) async {
    try {
      await pl.show();
      if (silverMonthlyPackage == null) return;
      CustomerInfo customerInfo =
          await Purchases.purchaseStoreProduct(silverMonthlyPackage!);

      if (customerInfo.entitlements.all[AppKeys.identifier]?.isActive == true) {
        subActive = true;

        if ((subActive ?? false)) {
          StorageService.saveSubStatus(true);
        } else {
          StorageService.saveSubStatus(false);
        }

        log('<<<<< API CALL = START = AFTER SUBSCRIPTION >>>>> ${DateTime.now().hour}:${DateTime.now().minute}');
        if (page == 'Intro' && !appController.onbordingAfterSplash) {
          Response? res = await SubscriptionRepository.updateSubscription(
              originalAppUserId: customerInfo.originalAppUserId);
        } else if (page == 'Intro' && appController.onbordingAfterSplash) {
          log('API Not Calling Because User is not registered & login yet.');
        } else {
          try {
            Response? res = await SubscriptionRepository.updateSubscription(
                originalAppUserId: customerInfo.originalAppUserId);
          } catch (e) {
            log('Error In Sub API :- $e');
          }
        }
        log('##### ORIGINAL APP USER ID ##### ${customerInfo.originalAppUserId}');
        log('<<<<< API CALL = END = AFTER SUBSCRIPTION >>>>> ${DateTime.now().hour}:${DateTime.now().minute}');

        await getDataAfterPurchase();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find();
          homeController.update();
        }
        if (Get.isRegistered<SettingsPageController>()) {
          SettingsPageController settingController = Get.find();
          settingController.update();
        }
        // Get.offAllNamed(Routes.HOME_PAGE);
        await pl.hide();
        isAbandonedPurchase = false;
        if (page == 'Home') {
          Get.back();
        } else if (page == 'Intro') {
          if (appController.onbordingAfterSplash) {
            Get.offAllNamed(Routes.REGISTER_PAGE);
          } else {
            Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
          }
        } else if (page == 'Splash') {
          Future.delayed(const Duration(milliseconds: 200), () {
            Get.offAllNamed(Routes.HOME_PAGE);
          });
        } else {
          Get.back();
        }
        showSnackBar(title: 'Done', message: 'Purchase completed.');
      } else {
        await pl.hide();
        // Get.back(closeOverlays: true);
      }
    } on PlatformException catch (e) {
      await pl.hide();
      if (e.code ==
          PurchasesErrorCode.purchaseCancelledError.index.toString()) {
        isAbandonedPurchase = true;
      }
    } catch (e) {
      await pl.hide();
      // Get.back(closeOverlays: true);
    }
  }

  static Future<void> purchaseSilverWeeklyPlan(
      ProgressLoader pl, String page) async {
    try {
      await pl.show();
      if (silverWeeklyPackage == null) return;
      CustomerInfo customerInfo =
          await Purchases.purchaseStoreProduct(silverWeeklyPackage!);

      if (customerInfo.entitlements.all[AppKeys.identifier]?.isActive == true) {
        subActive = true;
        facebookAppEvents.logPurchase(
            amount: double.parse(RevenueCatService.silverWeeklyPackage?.price
                    .toStringAsFixed(2) ??
                '0'),
            currency:
                RevenueCatService.silverYearlyPackage?.currencyCode ?? '');
        if ((subActive ?? false)) {
          StorageService.saveSubStatus(true);
        } else {
          StorageService.saveSubStatus(false);
        }
        log('<<<<< API CALL = START = AFTER SUBSCRIPTION >>>>> ${DateTime.now().hour}:${DateTime.now().minute}');
        if (page == 'Intro' && !appController.onbordingAfterSplash) {
          Response? res = await SubscriptionRepository.updateSubscription(
              originalAppUserId: customerInfo.originalAppUserId);
        } else if (page == 'Intro' && appController.onbordingAfterSplash) {
          log('API Not Calling Because User is not registered & login yet.');
        } else {
          try {
            Response? res = await SubscriptionRepository.updateSubscription(
                originalAppUserId: customerInfo.originalAppUserId);
          } catch (e) {
            log('Error In Sub API :- $e');
          }
        }
        log('##### ORIGINAL APP USER ID ##### ${customerInfo.originalAppUserId}');
        log('<<<<< API CALL = END = AFTER SUBSCRIPTION >>>>> ${DateTime.now().hour}:${DateTime.now().minute}');

        await getDataAfterPurchase();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find();
          homeController.update();
        }
        if (Get.isRegistered<SettingsPageController>()) {
          SettingsPageController settingController = Get.find();
          settingController.update();
        }
        // Get.offAllNamed(Routes.HOME_PAGE);
        await pl.hide();
        isAbandonedPurchase = false;
        if (page == 'Home') {
          Get.back();
        } else if (page == 'Intro') {
          if (appController.onbordingAfterSplash) {
            Get.offAllNamed(Routes.REGISTER_PAGE);
          } else {
            Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
          }
        } else if (page == 'Splash') {
          Future.delayed(const Duration(milliseconds: 200), () {
            Get.offAllNamed(Routes.HOME_PAGE);
          });
        } else {
          Get.back();
        }
        showSnackBar(title: 'Done', message: 'Purchase completed.');
      } else {
        await pl.hide();
        // Get.back(closeOverlays: true);
      }
    } on PlatformException catch (e) {
      await pl.hide();
      if (e.code ==
          PurchasesErrorCode.purchaseCancelledError.index.toString()) {
        isAbandonedPurchase = true;
      }
    } catch (e) {
      await pl.hide();
      // Get.back(closeOverlays: true);
    }
  }

  static Future<void> restorePurchase(ProgressLoader pl) async {
    await pl.show();
    try {
      CustomerInfo customerInfo = await Purchases.restorePurchases();
      customerInfoo = customerInfo;

      if (customerInfo.entitlements.active.isEmpty) {
        subActive = false;
        StorageService.saveSubStatus(false);
        await pl.hide();
        appController.showToast('You have not any purchase');
      } else {
        subActive = true;
        StorageService.saveSubStatus(true);
        String key =
            customerInfo.entitlements.active.entries.first.key.toString();
        planName = customerInfo.entitlements.active[key]!.identifier;
        identifire = customerInfo.entitlements.active[key]!.productIdentifier;
        lastDate = DateTime.parse(
            customerInfo.entitlements.active[key]!.expirationDate.toString());
        await pl.show();
        await Get.offAllNamed(Routes.HOME_PAGE);
      }
      // if (Platform.isIOS) {
      //   if (customerInfo.entitlements.all[AppKeys.yearlySubApple] != null &&
      //       customerInfo.entitlements.all[AppKeys.yearlySubApple]?.isActive ==
      //           true) {
      //     subActive = true; StorageService.saveSubStatus(true);
      //     if (Get.isRegistered<HomePageController>()) {
      //       HomePageController homeController = Get.find();
      //       homeController.update();
      //     }
      //     Get.offAllNamed(Routes.HOME_PAGE);
      //   } else if (customerInfo.entitlements.all[AppKeys.monthlySubApple] !=
      //           null &&
      //       customerInfo.entitlements.all[AppKeys.monthlySubApple]?.isActive ==
      //           true) {
      //     subActive = true; StorageService.saveSubStatus(true);
      //     if (Get.isRegistered<HomePageController>()) {
      //       HomePageController homeController = Get.find();
      //       homeController.update();
      //     } Get.offAllNamed(Routes.HOME_PAGE);
      //   } else if (customerInfo.entitlements.all[AppKeys.weeklySubApple] !=
      //       null &&
      //       customerInfo.entitlements.all[AppKeys.weeklySubApple]?.isActive ==
      //           true) {
      //     subActive = true; StorageService.saveSubStatus(true);
      //     if (Get.isRegistered<HomePageController>()) {
      //       HomePageController homeController = Get.find();
      //       homeController.update();
      //     }
      //     Get.offAllNamed(Routes.HOME_PAGE);
      //   }else {
      //     appController.showToast('You have not any purchase');
      //     StorageService.saveSubStatus(false);
      //   }
      // } else {
      //   if (customerInfo.entitlements.all[AppKeys.yearlySubGoogle] != null &&
      //       customerInfo.entitlements.all[AppKeys.yearlySubGoogle]?.isActive ==
      //           true) {
      //     subActive = true; StorageService.saveSubStatus(true);
      //     if (Get.isRegistered<HomePageController>()) {
      //       HomePageController homeController = Get.find();
      //       homeController.update();
      //     }
      //     Get.offAllNamed(Routes.HOME_PAGE);
      //   } else if (customerInfo.entitlements.all[AppKeys.monthlySubGoogle] !=
      //           null &&
      //       customerInfo.entitlements.all[AppKeys.monthlySubGoogle]?.isActive ==
      //           true) {
      //     subActive = true; StorageService.saveSubStatus(true);
      //     if (Get.isRegistered<HomePageController>()) {
      //       HomePageController homeController = Get.find();
      //       homeController.update();
      //     }
      //     Get.offAllNamed(Routes.HOME_PAGE);
      //   } else if (customerInfo.entitlements.all[AppKeys.weeklySubGoogle] !=
      //       null &&
      //       customerInfo.entitlements.all[AppKeys.weeklySubGoogle]?.isActive ==
      //           true) {
      //     subActive = true; StorageService.saveSubStatus(true);
      //     if (Get.isRegistered<HomePageController>()) {
      //       HomePageController homeController = Get.find();
      //       homeController.update();
      //     }
      //     Get.offAllNamed(Routes.HOME_PAGE);
      //   } else{ appController.showToast('You have not any purchase');
      //     StorageService.saveSubStatus(false);
      //   }
      // }
    } catch (e) {
      await pl.show();
      log(e.toString());
    }
  }

  static Future<void> getDataAfterPurchase() async {
    try {
      CustomerInfo customerInfo = await Purchases.getCustomerInfo();
      String key =
          customerInfo.entitlements.active.entries.first.key.toString();
      planName = customerInfo.entitlements.active[key]!.identifier;
      identifire = customerInfo.entitlements.active[key]!.productIdentifier;
      lastDate = DateTime.parse(
          customerInfo.entitlements.active[key]!.expirationDate.toString());
    } catch (e) {
      log('GET DATA AFTER PURCHASE ## ERROR ## $e');
    }
  }
}
