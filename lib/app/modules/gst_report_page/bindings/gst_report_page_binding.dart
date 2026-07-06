import 'package:get/get.dart';

import '../controllers/gst_report_page_controller.dart';

class GstReportPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GstReportPageController>(
      () => GstReportPageController(),
    );
  }
}
