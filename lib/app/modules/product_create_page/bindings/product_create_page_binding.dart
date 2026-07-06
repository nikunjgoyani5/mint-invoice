import 'package:get/get.dart';

import '../controllers/product_create_page_controller.dart';

class ProductCreatePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductCreatePageController>(
      () => ProductCreatePageController(),
    );
  }
}
