import 'package:get/get.dart';

import '../controllers/product_list_page_controller.dart';

class ProductListPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductListPageController>(
      () => ProductListPageController(),
    );
  }
}
