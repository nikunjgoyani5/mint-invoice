import 'package:get/get.dart';

import '../controllers/service_list_page_controller.dart';

class ServiceListPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceListPageController>(
      () => ServiceListPageController(),
    );
  }
}
