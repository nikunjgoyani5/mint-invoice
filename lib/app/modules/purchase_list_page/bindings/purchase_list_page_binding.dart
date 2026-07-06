import 'package:get/get.dart';

import '../controllers/purchase_list_page_controller.dart';

class PurchaseListPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PurchaseListPageController>(
      () => PurchaseListPageController(),
    );
  }
}
