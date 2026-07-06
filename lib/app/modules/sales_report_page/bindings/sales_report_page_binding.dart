import 'package:get/get.dart';

import '../controllers/sales_report_page_controller.dart';

class SalesReportPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SalesReportPageController>(
      () => SalesReportPageController(),
    );
  }
}
