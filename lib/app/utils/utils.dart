class Utils {
  static String countryCodeToEmoji(String countryCode) {
    if (countryCode.length != 2) {
      return '🏳'; // Default emoji if input is invalid (neutral flag)
    }

    if (!RegExp(r'^[A-Z]{2}$').hasMatch(countryCode)) {
      return '🏳'; // Default emoji if input is invalid
    }

    final int firstLetter = countryCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final int secondLetter = countryCode.codeUnitAt(1) - 0x41 + 0x1F1E6;

    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }

  /*static String countryCodeToEmoji(String countryCode) {
    if (countryCode.length != 2 ||
        !RegExp(r'^[A-Z]{2}$').hasMatch(countryCode)) {
      throw ArgumentError(
        'Invalid country code. It must be exactly two uppercase letters.',
      );
    }

    final int firstLetter = countryCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final int secondLetter = countryCode.codeUnitAt(1) - 0x41 + 0x1F1E6;
    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }*/

  static bool isLive = false;
  static String onbordingAfterSplash = 'onbording_after_splash';
  static String isShowCristTheme = 'isShowCristTheme';
  static String liveAdsJson = 'live_ads_json';
  static String iosLiveAdsJson = 'ios_live_ads_json';
  static String newIap = 'new_iap';

  static String testAdsJson = 'test_ads';
  static String youtubeVideoIdJson = 'youtube_video_id_json';
  static String isShowGuestMode = 'isShowGuestMode';
  static String isLoginAnonymous = 'isLoginAnonymous';
  static String splashAdShowAfterIAP = 'splashAdShowAfterIAP';
  static String isShowIntroAndIAP = 'isShowOnboardScreen';
  static String isShowOnboardScreenIOS = 'isShowOnboardScreenIOS';
  static String isShowIAPOnSplash = 'isShowIAPOnSplash';
  static String isShowIAPOnSplashIOS = 'isShowIAPOnSplashIOS';
  static String withoutIAPUsingFeatureCount = 'withoutIAPUsingFeatureCount';
  static String iapScreenIndex = 'iapScreenIndex';
  static String iosIapScreenIndex = 'iosIapScreenIndex';
  static String offerScreenBtnName = 'offer_screen_btn_name';
  static String iapScreenBtnName = 'iap_screen_btn_name';
  static String generateBackOfferCount = 'generate_back_offer_count';
  static String isOfferEveryTimeOnIAPBack = 'isOfferEveryTimeOnIAPBack';
  static String selectedTempleteIndex = 'selectedTempleteIndex';
  static String userSessionCount = 'userSessionCount';
  static String notificationTimeJson = 'notification_time_json';
}

const String youtubePlaceHolderId =
    'WOd_afWE3aA'; //How to create a new invoice ?

String androidId = 'com.invoice.maker';
String iosId = 'com.app.mintinvoices';
