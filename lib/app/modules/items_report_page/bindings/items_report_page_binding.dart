import 'package:get/get.dart';

import '../controllers/items_report_page_controller.dart';

class ItemsReportPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemsReportPageController>(
      () => ItemsReportPageController(),
    );
  }
}
