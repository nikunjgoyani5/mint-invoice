import 'package:get/get.dart';

import '../controllers/create_purchase_return_page_controller.dart';

class CreatePurchaseReturnPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreatePurchaseReturnPageController>(
      () => CreatePurchaseReturnPageController(),
    );
  }
}
