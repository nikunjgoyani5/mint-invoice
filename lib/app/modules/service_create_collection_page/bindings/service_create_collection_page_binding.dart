import 'package:get/get.dart';

import '../controllers/service_create_collection_page_controller.dart';

class ServiceCreateCollectionPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceCreateCollectionPageController>(
      () => ServiceCreateCollectionPageController(),
    );
  }
}
