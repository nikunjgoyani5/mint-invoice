import 'package:get/get.dart';

import '../controllers/business_details_page_controller.dart';

class BusinessDetailsPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<BusinessDetailsPageController>(BusinessDetailsPageController());
  }
}
