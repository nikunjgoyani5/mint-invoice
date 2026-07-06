import 'package:get/get.dart';

import '../controllers/service_create_page_controller.dart';

class ServiceCreatePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceCreatePageController>(
      () => ServiceCreatePageController(),
    );
  }
}
