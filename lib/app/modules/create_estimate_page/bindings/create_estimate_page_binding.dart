import 'package:get/get.dart';

import '../controllers/create_estimate_page_controller.dart';

class CreateEstimatePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateEstimatePageController>(
      () => CreateEstimatePageController(),
    );
  }
}
