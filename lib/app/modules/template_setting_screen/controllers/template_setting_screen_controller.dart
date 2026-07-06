import 'package:get/get.dart';

import '../../../../exports.dart';
import '../../../service/storage/storage_service.dart';

class TemplateSettingScreenController extends GetxController {
  //TODO: Implement TemplateSettingScreenController

  RxInt selectedTemplateIndex =
      int.parse(StorageService.getSelectedTemplateId()).obs;

  RxList templatesList = [
    {'label': 'Clean', 'image': Assets.images.onTemplete3.path},
    {'label': 'Compact', 'image': Assets.images.onTemplete2.path},
    {'label': 'Classic', 'image': Assets.images.onTemplete1.path},
    {'label': 'Sharp', 'image': Assets.images.onTemplete4.path},
  ].obs;

  final count = 0.obs;

  void increment() => count.value++;
}
