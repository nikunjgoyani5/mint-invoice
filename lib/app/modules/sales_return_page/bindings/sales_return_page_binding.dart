import 'package:get/get.dart';

import '../controllers/sales_return_page_controller.dart';

class SalesReturnPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SalesReturnPageController>(
      () => SalesReturnPageController(),
    );
  }
}
