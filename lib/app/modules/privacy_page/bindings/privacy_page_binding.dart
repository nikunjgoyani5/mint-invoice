import 'package:get/get.dart';

import '../controllers/privacy_page_controller.dart';

class PrivacyPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<PrivacyPageController>(
      PrivacyPageController(),
    );
  }
}
