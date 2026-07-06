import 'package:get/get.dart';

import '../controllers/payment_info_page_controller.dart';

class PaymentInfoPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentInfoPageController>(
      () => PaymentInfoPageController(),
    );
  }
}
