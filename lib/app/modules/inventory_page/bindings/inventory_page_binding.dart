import 'package:get/get.dart';

import '../controllers/inventory_page_controller.dart';

class InventoryPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InventoryPageController>(
      () => InventoryPageController(),
    );
  }
}
