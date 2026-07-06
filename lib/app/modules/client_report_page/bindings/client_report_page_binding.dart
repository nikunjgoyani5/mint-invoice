import 'package:get/get.dart';

import '../controllers/client_report_page_controller.dart';

class ClientReportPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientReportPageController>(
      () => ClientReportPageController(),
    );
  }
}
