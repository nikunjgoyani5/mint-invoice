import 'package:get/get.dart';

import '../controllers/pin_page_controller.dart';

class PinPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PinController>(
      () => PinController(),
    );
  }
}
