import 'dart:developer';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../main.dart';
import '../data/ads_service/ad_label.dart';
import '../data/ads_service/ads_service.dart';
import '../service/notification_services/local_notification_service.dart';

class AppLifecycleReactor {
  void listenToAppStateChanges() {
    AppStateEventNotifier.startListening();
    AppStateEventNotifier.appStateStream
        .forEach((state) => _onAppStateChanged(state));
  }

  Future<void> _onAppStateChanged(AppState appState) async {
    log('AppState is here :- $appState');
    if (appState == AppState.foreground) {
      log('this is forground');
      adService.showOpenAd(AdsLabel.backgroundOpenApp);
    } else if (appState == AppState.background) {
      log('this is background');
      if (subActive != true) {
        LocalNotificationService.showRandomExitNotification();
      }
      adService.loadOpenAd(AdsLabel.backgroundOpenApp);
    }
  }
}

AppLifecycleReactor appLifecycleReactor = AppLifecycleReactor();
