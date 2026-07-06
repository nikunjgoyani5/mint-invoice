import 'package:get/get.dart';

import '../controllers/new_iap_screen_controller.dart';

class NewIapScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewIapScreenController>(
      () => NewIapScreenController(),
    );
  }
}
