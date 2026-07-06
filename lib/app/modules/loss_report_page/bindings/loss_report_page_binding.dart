import 'package:get/get.dart';

import '../controllers/loss_report_page_controller.dart';

class LossReportPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LossReportPageController>(
      () => LossReportPageController(),
    );
  }
}
