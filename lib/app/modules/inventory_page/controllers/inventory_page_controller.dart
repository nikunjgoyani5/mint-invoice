import '../../../utils/firebase_events.dart';
import 'package:get/get.dart';

class InventoryPageController extends GetxController {
  final count = 0.obs;

  void increment() => count.value++;

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('inventory_screen', {});
    super.onInit();
  }
}
