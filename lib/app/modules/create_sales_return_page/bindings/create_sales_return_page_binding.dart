import 'package:get/get.dart';

import '../controllers/create_sales_return_page_controller.dart';

class CreateSalesReturnPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateSalesReturnPageController>(
      () => CreateSalesReturnPageController(),
    );
  }
}
