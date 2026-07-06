import 'package:get/get.dart';

import '../../../../exports.dart';

class OnboardingController extends GetxController {
  PageController pageController = PageController();
  int selectedIndex = 0;
  int currentPage = 0;

  final List<Map<String, String>> templates = [
    {'label': 'Clean', 'image': Assets.images.onTemplete3.path},
    {'label': 'Compact', 'image': Assets.images.onTemplete2.path},
    {'label': 'Classic', 'image': Assets.images.onTemplete1.path},
    {'label': 'Sharp', 'image': Assets.images.onTemplete4.path},
  ];

  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    pageController.addListener(() {
      final page = pageController.page?.round() ?? 0;
      if (currentPage != page) {
        currentPage = page;
        update();
      }
    });
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void increment() => count.value++;
}
