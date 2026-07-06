import 'package:get/get.dart';

import '../controllers/purchase_return_page_controller.dart';

class PurchaseReturnPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PurchaseReturnPageController>(
      () => PurchaseReturnPageController(),
    );
  }
}
