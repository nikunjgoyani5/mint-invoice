import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../../utils/firebase_events.dart';
import '../views/intro_screen_fifth_view.dart';
import '../views/intro_screen_forth_view.dart';
import '../views/intro_screen_one_view.dart';
import '../views/intro_screen_third_view.dart';
import '../views/intro_screen_two_view.dart';

class IntroScreenController extends GetxController {
  final PageController pageController = PageController();

  int activePage = 0;

  @override
  onReady() async {
    await RevenueCatService.getOfferings();
    super.onReady();
  }

  void onNextPage() {
    if (activePage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeIn,
      );
    }
  }

  Future<void> onSkipPage() async {
    FirebaseEvents.setFirebaseEvent('onboard_skip_button', {});
    StorageService.saveIsIntro(false);
    // Get.offAllNamed(Routes.NOTIFICATION_PAGE);
    // Get.offAllNamed(Routes.REGISTER_PAGE);
    if (subActive == false) {
      if (appController.iapScreenIndex == 0) {
        Get.toNamed(
          Routes.SUBSCRIPTION_PAGE,
        );
      } else if (appController.iapScreenIndex == 1) {
        await Get.toNamed(Routes.NEW_IAP_SCREEN, arguments: 'Intro');
      } else if (appController.iapScreenIndex == 2) {
        Get.toNamed(Routes.SECOUND_IAP_SCREEN, arguments: 'Intro');
      } else if (appController.iapScreenIndex == 3) {
        Get.toNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Intro');
      } else if (appController.iapScreenIndex == 4) {
        Get.toNamed(Routes.FORTH_IAP_SCREEN, arguments: 'Intro');
      } else {
        Get.toNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Intro');
      }
    } else {
      // if (appController.onbordingAfterSplash) {
      //   Get.offAllNamed(Routes.REGISTER_PAGE);
      // } else {
      if (StorageService.getIsBusinessCreated() == true) {
        Get.offAllNamed(Routes.HOME_PAGE);
      } else {
        Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
      }
      // }
    }
    pageController.jumpToPage(4);
  }

  final List<Widget> pages = [
    const IntroScreenThirdView(),
    const IntroScreenOneView(),
    const IntroScreenTwoView(),
    const IntroScreenForthView(),
    const IntroScreenFifthView(),
  ];

  List<Widget> buildIndicator() {
    final indicators = <Widget>[];

    for (var i = 0; i < pages.length; i++) {
      if (activePage == i) {
        indicators.add(indicatorsTrue());
      } else {
        indicators.add(indicatorsFalse());
      }
    }
    return indicators;
  }

  Widget indicatorsTrue() {
    final String color;
    if (activePage == 0) {
      color = '#ffe24e';
    } else if (activePage == 1) {
      color = '#a3e4f1';
    } else {
      color = '#31b77a';
    }

    return AnimatedContainer(
      duration: const Duration(microseconds: 300),
      height: 10,
      width: 10,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: AppColors().dynamicThemeColor,
      ),
    );
  }

  Widget indicatorsFalse() {
    return AnimatedContainer(
      duration: const Duration(microseconds: 300),
      height: 8,
      width: 8,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Colors.grey.shade100,
      ),
    );
  }

  Color hexToColor(String hex) {
    assert(RegExp(r'^#([0-9a-fA-F]{6})|([0-9a-fA-F]{8})$').hasMatch(hex));

    return Color(int.parse(hex.substring(1), radix: 16) +
        (hex.length == 7 ? 0xFF000000 : 0x00000000));
  }

  onPressedFinalContinue() async {
    FirebaseEvents.setFirebaseEvent('onboard_continue_event', {});

    StorageService.saveIsIntro(false);
    // Get.offAllNamed(Routes.NOTIFICATION_PAGE);
    // if (StorageService.getToken() == null) {
    if (subActive == false) {
      if (appController.iapScreenIndex == 0) {
        Get.toNamed(
          Routes.SUBSCRIPTION_PAGE,
        );
      } else if (appController.iapScreenIndex == 1) {
        await Get.toNamed(Routes.NEW_IAP_SCREEN, arguments: 'Intro');
      } else if (appController.iapScreenIndex == 2) {
        Get.toNamed(Routes.SECOUND_IAP_SCREEN, arguments: 'Intro');
      } else if (appController.iapScreenIndex == 3) {
        Get.toNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Intro');
      } else if (appController.iapScreenIndex == 4) {
        Get.toNamed(Routes.FORTH_IAP_SCREEN, arguments: 'Intro');
      } else {
        Get.toNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Intro');
      }
    } else {
      if (appController.onbordingAfterSplash) {
        Get.offAllNamed(Routes.REGISTER_PAGE);
      } else {
        if (StorageService.getIsBusinessCreated() == true) {
          Get.offAllNamed(Routes.HOME_PAGE);
        } else {
          Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
        }
      }
    }
    // Get.offAllNamed(Routes.REGISTER_PAGE);
    // } else {
    //   if (StorageService.getIsBusinessCreated() == true) {
    //     Get.offAllNamed(Routes.HOME_PAGE);
    //   } else {
    //     Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
    //   }
    // }
  }
}
