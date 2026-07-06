import 'package:get/get.dart';

import '../controllers/create_collection_page_controller.dart';

class CreateCollectionPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateCollectionPageController>(
      () => CreateCollectionPageController(),
    );
  }
}
