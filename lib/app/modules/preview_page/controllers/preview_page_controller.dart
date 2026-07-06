// import 'package:carousel_slider/carousel_controller.dart';
import 'package:no_screenshot/no_screenshot.dart';

import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../utils/firebase_events.dart';

class PreviewPageController extends GetxController {
  NoScreenshot noScreenshot = NoScreenshot.instance;

  /*final CarouselSliderController carasolSliderController =
      CarouselSliderController();

  final _selectedInvoice = 0.obs;
  int get selectedInvoice => _selectedInvoice.value;
  set selectedInvoice(int value) => _selectedInvoice.value = value;

  final _invoiceTemplateList = <String>[
    'assets/images/Invoice bill.png',
    'assets/images/Invoice bill.png',
    'assets/images/Invoice bill.png',
    'assets/images/Invoice bill.png',
    'assets/images/Invoice bill.png',
  ].obs;
  List<String> get invoiceTemplateList => _invoiceTemplateList.value;
  set invoiceTemplateList(List<String> value) =>
      _invoiceTemplateList.value = value;

  final _invoiceTypeList = <String>[
    'Billbook',
    'Stylish',
    'Advance GST',
    'Modern',
    'Simple',
  ].obs;
  List<String> get invoiceTypeList => _invoiceTypeList.value;
  set invoiceTypeList(List<String> value) => _invoiceTypeList.value = value;

  final _invoiceColorsList = <Color>[
    AppColors.invoiceThemeGreen,
    AppColors.invoiceThemeBlueShade,
    AppColors.invoiceThemeYellow,
    AppColors.invoiceThemeRed,
    AppColors.invoiceThemeGreenLight,
    AppColors.invoiceThemeSky,
    AppColors.invoiceThemeGreenDark,
    AppColors.invoiceThemeBlue,
    AppColors.invoiceThemeOrangeDark,
    AppColors.invoiceThemeOrangeLight,
    AppColors.invoiceThemePurple,
    AppColors.invoiceThemeLightPurple,
    AppColors.invoiceThemePrpleBlue,
    AppColors.invoiceThemePinkLight,
    AppColors.invoiceThemeDarkBlue,
  ].obs;
  List<Color> get invoiceColorsList => _invoiceColorsList.value;
  set invoiceColorsList(List<Color> value) => _invoiceColorsList.value = value;

  final _selectedColor = 'AppColors.invoiceThemeGreen'.obs;
  get selectedColor => _selectedColor.value;
  set selectedColor(value) => _selectedColor.value = value;*/

  String arg = Get.arguments ?? '';

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('preview_screen', {});
    super.onInit();
    if (subActive != true) {
      noScreenshot.screenshotOff();
    } else {
      noScreenshot.screenshotOn();
    }
  }
}
