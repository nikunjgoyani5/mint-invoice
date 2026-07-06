import 'package:get/get.dart';

import '../controllers/fourth_ips_screen_controllers.dart';

class FourthIapScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FourthIapScreenController>(
      () => FourthIapScreenController(),
    );
  }
}
