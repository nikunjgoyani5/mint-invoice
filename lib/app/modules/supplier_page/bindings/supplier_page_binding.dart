import 'package:get/get.dart';

import '../controllers/supplier_page_controller.dart';

class SupplierPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SupplierPageController>(
      () => SupplierPageController(),
    );
  }
}
