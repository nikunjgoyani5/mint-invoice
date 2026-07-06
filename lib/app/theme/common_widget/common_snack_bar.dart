import '../../../exports.dart';

showSnackBar(
    {required String title,
    required String message,
    Color? bgColor,
    TextStyle? titleStyle,
    TextStyle? messageStyle}) {
  return Get.snackbar(
    title,
    message,
    titleText: Text(
      title,
      style: titleStyle ?? TextStyles.regular(16.sp, fontColor: Colors.white),
    ),
    messageText: Text(
      message,
      style: messageStyle ?? TextStyles.regular(14.sp, fontColor: Colors.white),
    ),
    icon: const Icon(Icons.info, color: Colors.white),
    mainButton: TextButton(
        onPressed: () {
          Get.back();
        },
        child: Text(
          'Dismiss',
          style: TextStyles.regular(15.sp, fontColor: Colors.white),
        )),
    snackPosition: SnackPosition.TOP,
    backgroundColor: bgColor ?? Colors.green,
    borderRadius: 20,
    margin: const EdgeInsets.all(15),
    colorText: Colors.white,
    duration: const Duration(seconds: 4),
    isDismissible: true,
    forwardAnimationCurve: Curves.easeOutBack,
  );
}
