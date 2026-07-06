import '../../exports.dart';

class TextStyles {
  static ThemeController themeController = Get.find<ThemeController>();
  static TextStyle bold(double fontSize,
      {Color? fontColor, TextDecoration? decoration, Color? decorationColor}) {
    return TextStyle(
        color: fontColor ??
            (!themeController.isDarkTheme
                ? AppColors.blueShade2nd
                : AppColors.white),
        fontSize: fontSize.sp,
        fontFamily: StorageService.getfontStyle(),
        fontWeight: FontWeight.w700,
        decoration: decoration,
        decorationStyle: TextDecorationStyle.solid,
        decorationColor: decorationColor ?? AppColors().dynamicThemeColor);
  }

  static TextStyle semiBold(double fontSize,
      {Color? fontColor, TextDecoration? decoration, Color? decorationColor}) {
    return TextStyle(
        color: fontColor ??
            (!themeController.isDarkTheme
                ? AppColors.blueShade2nd
                : AppColors.white),
        fontSize: fontSize.sp,
        fontFamily: StorageService.getfontStyle(),
        fontWeight: FontWeight.w600,
        decoration: decoration,
        decorationStyle: TextDecorationStyle.solid,
        decorationColor: decorationColor ?? AppColors().dynamicThemeColor);
  }

  static TextStyle medium(double fontSize,
      {Color? fontColor, Color? decorationColor, TextDecoration? decoration}) {
    return TextStyle(
        color: fontColor ??
            (!themeController.isDarkTheme
                ? AppColors.blueShade2nd
                : AppColors.white),
        fontSize: fontSize.sp,
        fontFamily: StorageService.getfontStyle(),
        fontWeight: FontWeight.w500,
        decoration: decoration,
        decorationColor: decorationColor);
  }

  static TextStyle regular(
    double fontSize, {
    Color? fontColor,
  }) {
    return TextStyle(
      color: fontColor ??
          (!themeController.isDarkTheme
              ? AppColors.blueShade2nd
              : AppColors.white),
      fontSize: fontSize.sp,
      fontFamily: StorageService.getfontStyle(),
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle light(
    double fontSize, {
    Color? fontColor,
  }) {
    return TextStyle(
      color: fontColor ??
          (!themeController.isDarkTheme
              ? AppColors.blueShade2nd
              : AppColors.white),
      fontSize: fontSize.sp,
      fontFamily: StorageService.getfontStyle(),
      fontWeight: FontWeight.w300,
    );
  }
}
