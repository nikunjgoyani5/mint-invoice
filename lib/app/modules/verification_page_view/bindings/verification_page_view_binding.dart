import 'package:get/get.dart';

import '../controllers/verification_page_view_controller.dart';

class VerificationPageViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerificationPageViewController>(
      () => VerificationPageViewController(),
    );
  }
}
