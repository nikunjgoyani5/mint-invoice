import 'package:get/get.dart';

import '../controllers/create_purchase_record_page_controller.dart';

class CreatePurchaseRecordPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CreatePurchaseRecordPageController>(
      CreatePurchaseRecordPageController(),
    );
  }
}
