import 'package:get/get.dart';

import '../controllers/preview_page_controller.dart';

class PreviewPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PreviewPageController>(
      () => PreviewPageController(),
    );
  }
}
