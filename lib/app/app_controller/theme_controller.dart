import '../../exports.dart';

class ThemeController extends GetxController {
  final _currentTheme = ThemeMode.light.obs;
  ThemeMode get currentTheme => _currentTheme.value;
  set currentTheme(ThemeMode value) => _currentTheme.value = value;

  bool get isDarkTheme => currentTheme == ThemeMode.dark;

  // function to switch between themes
  void switchTheme() {
    currentTheme =
        currentTheme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}
