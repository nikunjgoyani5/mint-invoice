import 'package:get/get.dart';

import '../controllers/expense_page_controller.dart';

class ExpensePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExpensePageController>(
      () => ExpensePageController(),
    );
  }
}
