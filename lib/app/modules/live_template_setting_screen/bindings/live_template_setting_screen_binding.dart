import 'package:get/get.dart';

import '../controllers/live_template_setting_screen_controller.dart';

class LiveTemplateSettingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LiveTemplateSettingScreenController>(
      () => LiveTemplateSettingScreenController(),
    );
  }
}
