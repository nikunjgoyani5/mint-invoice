import 'package:get/get.dart';

import '../controllers/inventory_report_screen_controller.dart';

class InventoryReportScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InventoryReportScreenController>(
      () => InventoryReportScreenController(),
    );
  }
}
