import 'package:get/get.dart';

import '../controllers/third_iap_screen_controller.dart';

class ThirdIapScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThirdIapScreenController>(
      () => ThirdIapScreenController(),
    );
  }
}
