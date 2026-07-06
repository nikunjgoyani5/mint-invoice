import 'package:get/get.dart';

import '../controllers/quick_report_history_screen_controller.dart';

class QuickReportHistoryScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuickReportHistoryScreenController>(
      () => QuickReportHistoryScreenController(),
    );
  }
}
