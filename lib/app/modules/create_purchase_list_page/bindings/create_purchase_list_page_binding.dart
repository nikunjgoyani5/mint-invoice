import 'package:get/get.dart';

import '../controllers/create_purchase_list_page_controller.dart';

class CreatePurchaseListPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreatePurchaseListPageController>(
      () => CreatePurchaseListPageController(),
    );
  }
}
