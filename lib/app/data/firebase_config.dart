import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';

import '../../exports.dart';
import 'connectivity_check/connectivity.dart';
import 'models/ads_json_model.dart';
import '../utils/firebase_events.dart';
import 'models/notification_time_config.dart';
import 'models/youtube_video_id_model.dart';

class FirebaseRemoteConfigService {
  static final FirebaseRemoteConfigService _instance =
      FirebaseRemoteConfigService._internal();
  factory FirebaseRemoteConfigService() => _instance;
  FirebaseRemoteConfigService._internal();

  final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;

  AdsJsonDataModel? adsJsonDataModel;
  String? adsData;
  String? notificationTimeJson;
  String? youtubeVideoIdData;
  bool isShowCristTheme = false;
  bool isShowNewIAP = true;
  bool onbordingAfterSplash = false;
  bool isShowGuestMode = false;
  bool isLoginAnonymous = true;
  bool splashAdShowAfterIAP = true;
  bool isShowIntroAndIAP = false;
  bool isShowIAPOnSplash = true;
  int withoutIAPUsingFeatureCount = 0;
  int iapScreenIndex = 0;
  String offerScreenBtnName = 'No Payment Now';
  String iapScreenBtnName = 'Continue';
  int generateBackOfferCount = 5;
  int selectedTempleteIndex = 3;
  int userSessionCount = 0;
  bool isOfferEveryTimeOnIAPBack = false;

  Future<void> initializeConfig() async {
    Get.put(AppController());
    FirebaseEvents.setFirebaseEvent('remoteConfig_requested', {});
    log('Remote Config Requested');

    try {
      await remoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 5),
        minimumFetchInterval: const Duration(seconds: 0),
      ));
      await remoteConfig.setDefaults({
        'test_ads':
            '{"show_ads":true,"home_screen_ads":true,"other_ads_with_counter":true,"user_click_counter":1,"splashInterstitialId":"ca-app-pub-3940256099942544/1033173712","ads_data":{"splash_open_app":{"adsName":"splash_open_app","adsType":"openapp","idAds":"ca-app-pub-3940256099942544/9257395921","enableAds":true},"background_open_app":{"adsName":"background_open_app","adsType":"openapp","idAds":"ca-app-pub-3940256099942544/9257395921","enableAds":true},"iap_back_intrestitial":{"adsName":"iap_back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"home_intrestitial":{"adsName":"home_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"edit_preview_intrestitial":{"adsName":"edit_preview_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"back_intrestitial":{"adsName":"back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"preview_intrestitial":{"adsName":"preview_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"invoice_intrestitial":{"adsName":"invoice_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":true},"estimate_intrestitial":{"adsName":"estimate_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"delivery_note_intrestitial":{"adsName":"delivery_note_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"client_intrestitial":{"adsName":"client_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"supplier_intrestitial":{"adsName":"supplier_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"product_intrestitial":{"adsName":"product_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"service_intrestitial":{"adsName":"service_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"batch_intrestitial":{"adsName":"batch_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"inventory_back_intrestitial":{"adsName":"inventory_back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"expense_intrestitial":{"adsName":"expense_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"purchase_order_intrestitial":{"adsName":"purchase_order_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"purchase_list_intrestitial":{"adsName":"purchase_list_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"purchase_return_intrestitial":{"adsName":"purchase_return_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"payment_out_intrestitial":{"adsName":"payment_out_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-3940256099942544/1033173712","enableAds":false},"exit_app":{"adsName":"exit_app","adsType":"native","idAds":"ca-app-pub-3940256099942544/2247696110","enableAds":false}}}',
        'iapScreenIndex': 1,
        'isShowOnboardScreenIOS': false,
        'isOfferEveryTimeOnIAPBack': true,
        'youtube_video_id_json':
            '{\n  "create_new_invoice" : "RmsIUsJ-fZw",\n  "create_new_product" : "b2I2NxiiMDM",\n  "create_new_collection" : "vh-n1uCvbAQ",\n  "create_new_delivery_note" : "g0l6fElc1Ao",\n  "create_new_estimate" : "SjPbPX3E70I",\n  "create_new_pos_bill" : "62dDrQiVOpQ",\n  "create_new_purchase_return" : "53xo_w-MFVA",\n  "create_new_purchase_order" : "-42MPm7nN-c",\n  "create_new_service" : "hVyEAHFM1Ns"\n}',
        'ios_live_ads_json':
            '{"show_ads":true,"home_screen_ads":true,"other_ads_with_counter":true,"user_click_counter":1,"splashInterstitialId":"ca-app-pub-6270154997432304/3117225728","ads_data":{"splash_open_app":{"adsName":"splash_open_app","adsType":"openapp","idAds":"ca-app-pub-6270154997432304/1176084943","enableAds":true},"background_open_app":{"adsName":"background_open_app","adsType":"openapp","idAds":"ca-app-pub-6270154997432304/1176084943","enableAds":true},"iap_back_intrestitial":{"adsName":"iap_back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"home_intrestitial":{"adsName":"home_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"edit_preview_intrestitial":{"adsName":"edit_preview_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"back_intrestitial":{"adsName":"back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"preview_intrestitial":{"adsName":"preview_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"invoice_intrestitial":{"adsName":"invoice_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":true},"estimate_intrestitial":{"adsName":"estimate_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"delivery_note_intrestitial":{"adsName":"delivery_note_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"client_intrestitial":{"adsName":"client_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"supplier_intrestitial":{"adsName":"supplier_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"product_intrestitial":{"adsName":"product_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"service_intrestitial":{"adsName":"service_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"batch_intrestitial":{"adsName":"batch_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"inventory_back_intrestitial":{"adsName":"inventory_back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"expense_intrestitial":{"adsName":"expense_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"purchase_order_intrestitial":{"adsName":"purchase_order_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"purchase_list_intrestitial":{"adsName":"purchase_list_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"purchase_return_intrestitial":{"adsName":"purchase_return_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"payment_out_intrestitial":{"adsName":"payment_out_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"exit_app":{"adsName":"exit_app","adsType":"native","idAds":"ca-app-pub-6270154997432304/5368780702","enableAds":false}}}',
        'onbording_after_splash': false,
        'create_invoice_in_guest_mode': 3,
        'isShowOnboardScreen': false,
        'withoutIAPUsingFeatureCount': 3,
        'offer_screen_btn_name': 'No Payment Now',
        'live_ads_json':
            '{"show_ads":true,"home_screen_ads":true,"other_ads_with_counter":true,"user_click_counter":1,"splashInterstitialId":"ca-app-pub-6270154997432304/3210677802","ads_data":{"splash_open_app":{"adsName":"splash_open_app","adsType":"openapp","idAds":"ca-app-pub-6270154997432304/1047548893","enableAds":true},"background_open_app":{"adsName":"background_open_app","adsType":"openapp","idAds":"ca-app-pub-6270154997432304/1047548893","enableAds":true},"iap_back_intrestitial":{"adsName":"iap_back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"home_intrestitial":{"adsName":"home_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"edit_preview_intrestitial":{"adsName":"edit_preview_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"back_intrestitial":{"adsName":"back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"preview_intrestitial":{"adsName":"preview_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"invoice_intrestitial":{"adsName":"invoice_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":true},"estimate_intrestitial":{"adsName":"estimate_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"delivery_note_intrestitial":{"adsName":"delivery_note_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"client_intrestitial":{"adsName":"client_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"supplier_intrestitial":{"adsName":"supplier_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"product_intrestitial":{"adsName":"product_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"service_intrestitial":{"adsName":"service_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"batch_intrestitial":{"adsName":"batch_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"inventory_back_intrestitial":{"adsName":"inventory_back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"expense_intrestitial":{"adsName":"expense_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"purchase_order_intrestitial":{"adsName":"purchase_order_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"purchase_list_intrestitial":{"adsName":"purchase_list_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"purchase_return_intrestitial":{"adsName":"purchase_return_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"payment_out_intrestitial":{"adsName":"payment_out_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3210677802","enableAds":false},"exit_app":{"adsName":"exit_app","adsType":"native","idAds":"ca-app-pub-3940256099942544/2247696110","enableAds":false}}}',
        'isShowGuestMode': true,
        'isLoginAnonymous': true,
        'splashAdShowAfterIAP': false,
        'generate_back_offer_count': 5,
        'iosIapScreenIndex': 3,
        'userSessionCount': 2,
        'iap_screen_btn_name': 'Continue',
        'new_iap': true,
        'selectedTempleteIndex': 3,
        'test_ads_json':
            '{"show_ads":true,"home_screen_ads":true,"other_ads_with_counter":true,"user_click_counter":1,"splashInterstitialId":"ca-app-pub-6270154997432304/3117225728","ads_data":{"splash_open_app":{"adsName":"splash_open_app","adsType":"openapp","idAds":"ca-app-pub-6270154997432304/1176084943","enableAds":true},"background_open_app":{"adsName":"background_open_app","adsType":"openapp","idAds":"ca-app-pub-6270154997432304/1176084943","enableAds":true},"iap_back_intrestitial":{"adsName":"iap_back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"home_intrestitial":{"adsName":"home_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"edit_preview_intrestitial":{"adsName":"edit_preview_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"back_intrestitial":{"adsName":"back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"preview_intrestitial":{"adsName":"preview_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"invoice_intrestitial":{"adsName":"invoice_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":true},"estimate_intrestitial":{"adsName":"estimate_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"delivery_note_intrestitial":{"adsName":"delivery_note_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"client_intrestitial":{"adsName":"client_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"supplier_intrestitial":{"adsName":"supplier_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"product_intrestitial":{"adsName":"product_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"service_intrestitial":{"adsName":"service_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"batch_intrestitial":{"adsName":"batch_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"inventory_back_intrestitial":{"adsName":"inventory_back_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"expense_intrestitial":{"adsName":"expense_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"purchase_order_intrestitial":{"adsName":"purchase_order_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"purchase_list_intrestitial":{"adsName":"purchase_list_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"purchase_return_intrestitial":{"adsName":"purchase_return_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"payment_out_intrestitial":{"adsName":"payment_out_intrestitial","adsType":"interstitial","idAds":"ca-app-pub-6270154997432304/3117225728","enableAds":false},"exit_app":{"adsName":"exit_app","adsType":"native","idAds":"ca-app-pub-6270154997432304/5368780702","enableAds":false}}}',
        'isShowIAPOnSplash': true,
        'isShowIAPOnSplashIOS': true
      });
      await remoteConfig.fetchAndActivate();

      if (!networkConnectionServices.isNetworkConnected) {
        FirebaseEvents.setFirebaseEvent('remoteConfig_noInternet', {});
        log('No Internet Connection');
        return;
      }

      bool fetchSuccess = await remoteConfig.activate();
      if (fetchSuccess) {
        await remoteConfig.fetch();
      }

      if (remoteConfig.lastFetchStatus == RemoteConfigFetchStatus.success) {
        FirebaseEvents.setFirebaseEvent('remoteConfig_fetched_success', {});
        log('✅ Remote Config Request Success');
        _loadRemoteValues();
      } else {
        FirebaseEvents.setFirebaseEvent('remoteConfig_fetch_failed', {});
        log('❌ Remote Config Fetch Failed: ${remoteConfig.lastFetchStatus}');
        _loadRemoteValues();
      }
    } on SocketException {
      FirebaseEvents.setFirebaseEvent('remoteConfig_noInternet', {});
      log('No Internet Connection');
    } on TimeoutException {
      FirebaseEvents.setFirebaseEvent('remoteConfig_timeout', {});
      log('Remote Config Timeout');
    } on FirebaseException catch (e) {
      FirebaseEvents.setFirebaseEvent('remoteConfig_request_failed', {});
      log('Remote Config Request Failed: FirebaseException: $e');
    } catch (e) {
      FirebaseEvents.setFirebaseEvent('remoteConfig_request_failed', {});
      log('Remote Config Request Failed: $e');
    }
  }

  void _loadRemoteValues() {
    try {
      //Testing
      // adsData = remoteConfig.getString(Utils.testAdsJson);
      // Live
      if (Platform.isAndroid) {
        adsData = remoteConfig.getString(Utils.liveAdsJson);
      } else if (Platform.isIOS) {
        adsData = remoteConfig.getString(Utils.iosLiveAdsJson);
      }
      isShowCristTheme = remoteConfig.getBool(Utils.isShowCristTheme);
      isShowNewIAP = remoteConfig.getBool(Utils.newIap);
      onbordingAfterSplash = remoteConfig.getBool(Utils.onbordingAfterSplash);
      isShowGuestMode = remoteConfig.getBool(Utils.isShowGuestMode);
      isLoginAnonymous = remoteConfig.getBool(Utils.isLoginAnonymous);
      splashAdShowAfterIAP = remoteConfig.getBool(Utils.splashAdShowAfterIAP);
      isShowIntroAndIAP = Platform.isIOS
          ? remoteConfig.getBool(Utils.isShowOnboardScreenIOS)
          : remoteConfig.getBool(Utils.isShowIntroAndIAP);
      isShowIAPOnSplash = Platform.isIOS
          ? remoteConfig.getBool(Utils.isShowIAPOnSplashIOS)
          : remoteConfig.getBool(Utils.isShowIAPOnSplash);
      withoutIAPUsingFeatureCount =
          remoteConfig.getInt(Utils.withoutIAPUsingFeatureCount);
      iapScreenIndex = Platform.isIOS
          ? remoteConfig.getInt(Utils.iosIapScreenIndex)
          : remoteConfig.getInt(Utils.iapScreenIndex);
      offerScreenBtnName = remoteConfig.getString(Utils.offerScreenBtnName);
      iapScreenBtnName = remoteConfig.getString(Utils.iapScreenBtnName);
      generateBackOfferCount =
          remoteConfig.getInt(Utils.generateBackOfferCount);
      isOfferEveryTimeOnIAPBack =
          remoteConfig.getBool(Utils.isOfferEveryTimeOnIAPBack);
      selectedTempleteIndex = remoteConfig.getInt(Utils.selectedTempleteIndex);
      userSessionCount = remoteConfig.getInt(Utils.userSessionCount);
      notificationTimeJson = remoteConfig.getString(Utils.notificationTimeJson);
      _updateAppController();
    } catch (e) {
      FirebaseEvents.setFirebaseEvent('remoteConfig_load_error', {});
      log('Error while loading remote config values: $e');
    }
  }

  void _updateAppController() {
    try {
      appController
        ..isShowCristTheme = isShowCristTheme
        ..isShowNewIAP = isShowNewIAP
        ..onbordingAfterSplash = onbordingAfterSplash
        ..isShowGuestMode = isShowGuestMode
        ..isLoginAnonymous = isLoginAnonymous
        ..isShowSplashAdAfterIAP = splashAdShowAfterIAP
        ..isShowIntroAndIAP = isShowIntroAndIAP
        ..isShowIAPOnSplash = isShowIAPOnSplash
        ..withoutIAPUsingFeatureCount = withoutIAPUsingFeatureCount
        ..iapScreenIndex = iapScreenIndex
        ..offerScreenBtnName = offerScreenBtnName
        ..iapScreenBtnName = iapScreenBtnName
        ..generateBackOfferCount = generateBackOfferCount
        ..isOfferEveryTimeOnIAPBack = isOfferEveryTimeOnIAPBack
        ..selectedTempleteIndex = selectedTempleteIndex
        ..userSessionCount = userSessionCount
        ..update();
    } catch (e) {
      log('Error updating AppController: $e');
    }
  }

  TimeConfig getNotificationTimeData() {
    try {
      return timeConfigFromJson(adsData!);
    } catch (e) {
      return TimeConfig();
    }
  }

  AdsJsonDataModel getFirebaseAdsData() {
    try {
      return adsJsonDataModelFromJson(adsData!);
    } catch (e) {
      return AdsJsonDataModel();
    }
  }

  YouTubeVideoIdModel getYouTubeVideoId() {
    try {
      return youtubeVideoIdData != null
          ? youTubeVideoIdModelFromJson(youtubeVideoIdData!)
          : YouTubeVideoIdModel();
    } catch (e) {
      return YouTubeVideoIdModel();
    }
  }
}

FirebaseRemoteConfigService firebaseRemoteConfigService =
    FirebaseRemoteConfigService();
