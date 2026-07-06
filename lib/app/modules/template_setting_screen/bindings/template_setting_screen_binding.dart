import 'package:get/get.dart';

import '../controllers/template_setting_screen_controller.dart';

class TemplateSettingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TemplateSettingScreenController>(
      () => TemplateSettingScreenController(),
    );
  }
}
