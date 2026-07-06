import 'package:get/get.dart';

import '../controllers/invoice_tracker_controller.dart';

class InvoiceTrackerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InvoiceTrackerController>(
      () => InvoiceTrackerController(),
    );
  }
}
