import 'package:get/get.dart';

import '../controllers/secound_iap_screen_controller.dart';

class SecoundIapScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SecoundIapScreenController>(
      () => SecoundIapScreenController(),
    );
  }
}
