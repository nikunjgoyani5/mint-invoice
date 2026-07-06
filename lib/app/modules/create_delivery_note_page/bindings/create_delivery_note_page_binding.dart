import 'package:get/get.dart';

import '../controllers/create_delivery_note_page_controller.dart';

class CreateDeliveryNotePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateDeliveryNotePageController>(
      () => CreateDeliveryNotePageController(),
    );
  }
}
