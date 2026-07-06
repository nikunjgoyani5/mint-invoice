import 'package:get/get.dart';

import '../controllers/client_page_controller.dart';

class ClientPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientPageController>(
      () => ClientPageController(),
    );
  }
}
