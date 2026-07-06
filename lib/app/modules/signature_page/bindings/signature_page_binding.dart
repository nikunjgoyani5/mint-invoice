import 'package:get/get.dart';

import '../controllers/signature_page_controller.dart';

class SignaturePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SignaturePageController>(
      SignaturePageController(),
    );
  }
}
