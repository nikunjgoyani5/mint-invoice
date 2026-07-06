import 'package:get/get.dart';

import '../controllers/quick_report_draft_screen_controller.dart';

class QuickReportDraftScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuickReportDraftScreenController>(
      () => QuickReportDraftScreenController(),
    );
  }
}
