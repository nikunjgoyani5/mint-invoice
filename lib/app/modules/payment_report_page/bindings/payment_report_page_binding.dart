import 'package:get/get.dart';

import '../controllers/payment_report_page_controller.dart';

class PaymentReportPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentReportPageController>(
      () => PaymentReportPageController(),
    );
  }
}
