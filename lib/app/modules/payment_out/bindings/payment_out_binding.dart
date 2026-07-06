import 'package:get/get.dart';

import '../controllers/payment_out_controller.dart';

class PaymentOutBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentOutController>(
      () => PaymentOutController(),
    );
  }
}
