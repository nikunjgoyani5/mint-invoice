import 'package:get/get.dart';

import '../controllers/create_invoice_page_controller.dart';

class CreateInvoicePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateInvoicePageController>(
      () => CreateInvoicePageController(),
    );
  }
}
