import 'pin_number_pad.dart';

import '../../../../exports.dart';
import '../controllers/pin_page_controller.dart';

class PinView extends GetView<PinController> {
  const PinView({super.key});

  @override
  Widget build(BuildContext context) {
    bool isSplash = Get.arguments ?? false;
    return GestureDetector(
      onTap: () => appController.closeKeyboard,

      /// == == == == == NEEL == == == == ==

      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
        ),
        body: GetBuilder<PinController>(builder: (ctrl) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        (controller.previousPin.isEmpty)
                            ? 'Set screen lock'
                            : 'Re-enter your PIN',
                        style: TextStyles.semiBold(
                          32.sp,
                          fontColor: AppColors.blueShade2nd,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        (controller.previousPin.isEmpty)
                            ? 'For Security, set PIN'
                            : '',
                        style: TextStyles.medium(
                          18.sp,
                          fontColor: AppColors.blueShade2nd,
                        ),
                      ),
                    ],
                  ),
                  Gap(70.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 7.w),
                        width: 28.w,
                        height: 28.h,
                        decoration: BoxDecoration(
                          color: (index < controller.enteredPin.length)
                              ? (controller.previousPin.isNotEmpty &&
                                      controller.enteredPin.length == 4 &&
                                      (controller.previousPin !=
                                          controller.enteredPin))
                                  ? AppColors.redE31D40
                                  : AppColors().dynamicThemeColor
                              : Colors.grey.shade300,
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ),
                  Gap(28.h),
                  Text(
                    (controller.previousPin.isEmpty)
                        ? 'PIN must be at lease 4 digits'
                        : (controller.previousPin.isNotEmpty &&
                                controller.enteredPin.length == 4 &&
                                (controller.previousPin !=
                                    controller.enteredPin))
                            ? 'Wrong Pin'
                            : '',
                    style: TextStyles.semiBold(
                      16.sp,
                      fontColor: (controller.previousPin.isEmpty)
                          ? AppColors.grey929da9
                          : (controller.previousPin != controller.enteredPin)
                              ? AppColors.redE31D40
                              : AppColors.white,
                    ),
                  ),
                  Gap(70.h),
                  PinNumberPad(),
                ],
              ),
            ),
          );
        }),
      ),

      /// == == == == == ORIGINAL == == == == ==
      // child: Scaffold(
      //   appBar: isSplash
      //       ? null
      //       : AppBar(
      //           scrolledUnderElevation: 0,
      //           title: Text(
      //             'Set New Pin',
      //             style: TextStyles.bold(20, fontColor: AppColors.blueShade2nd),
      //           ),
      //           leading: InkWell(
      //             child: Center(child: Assets.icons.backArrow.svg()),
      //             onTap: () {
      //               Get.back();
      //             },
      //           )),
      //   bottomNavigationBar: Padding(
      //     padding: EdgeInsets.all(20.w),
      //     child: CommonButton(
      //       onPressed: () {
      //         if (isSplash) {
      //           controller.pin == controller.pinController.text
      //               ? Get.offAllNamed(Routes.HOME_PAGE)
      //               : showSnackBar(
      //                   title: 'Security',
      //                   message: 'Invalid Pin',
      //                   bgColor: AppColors.red);
      //         } else {
      //           if (controller.pinController.text.length == 4) {
      //             if (controller.isPinEntered.value == true) {
      //               controller.pin == controller.pinController.text
      //                   ? controller.setPin()
      //                   : showSnackBar(
      //                       title: 'Security',
      //                       message: 'Pin does not match',
      //                       bgColor: AppColors.red);
      //             } else {
      //               controller.pin = controller.pinController.text;
      //               controller.pinController.clear();
      //               controller.isPinEntered.value = true;
      //             }
      //           }
      //         }
      //       },
      //       widget: Obx(() {
      //         return Text(
      //           controller.isPinEntered.value == true ? 'Set Pin' : 'Next',
      //           style: TextStyles.medium(
      //             22.sp,
      //             fontColor: AppColors.white,
      //           ),
      //         );
      //       }),
      //     ),
      //   ),
      //   body: Center(
      //     child: Column(
      //       mainAxisSize: MainAxisSize.min,
      //       children: [
      //         Obx(() {
      //           return Text(
      //             controller.isPinEntered.value == true
      //                 ? 'Confirm 4-digit pin'
      //                 : 'Enter 4-digit Pin',
      //             style: TextStyles.semiBold(
      //               21.sp,
      //               fontColor: AppColors.grey929da9,
      //             ),
      //           );
      //         }),
      //         Gap(40.h),
      //         Pinput(
      //           controller: controller.pinController,
      //           autofocus: true,
      //           focusNode: controller.pinFocusNode,
      //           onSubmitted: (value) {
      //             if (isSplash) {
      //               controller.pin == controller.pinController.text
      //                   ? Get.offAllNamed(Routes.HOME_PAGE)
      //                   : showSnackBar(
      //                       title: 'Security',
      //                       message: 'Invalid Pin',
      //                       bgColor: AppColors.red,
      //                     );
      //             } else {
      //               if (controller.pinController.text.length == 4) {
      //                 if (controller.isPinEntered.value == true) {
      //                   if (controller.pin == controller.pinController.text) {
      //                     controller.setPin();
      //                   } else {
      //                     showSnackBar(
      //                       title: 'Security',
      //                       message: 'Pin does not match',
      //                       bgColor: AppColors.red,
      //                     );
      //                   }
      //                 } else {
      //                   controller.pin = controller.pinController.text;
      //                   controller.pinController.clear();
      //                   controller.isPinEntered.value = true;
      //                 }
      //               }
      //             }
      //           },
      //           onCompleted: (value) async {
      //             if (isSplash) {
      //               if (controller.pin == controller.pinController.text) {
      //                 Get.offAllNamed(Routes.HOME_PAGE);
      //               } else {
      //                 showSnackBar(
      //                   title: 'Security',
      //                   message: 'Invalid Pin',
      //                   bgColor: AppColors.red,
      //                 );
      //                 Timer(const Duration(milliseconds: 100), () {
      //                   controller.pinFocusNode.requestFocus();
      //                 });
      //               }
      //             } else {
      //               if (controller.isPinEntered.value == true) {
      //                 if (controller.pin == controller.pinController.text) {
      //                   controller.setPin();
      //                 } else {
      //                   showSnackBar(
      //                     title: 'Security',
      //                     message: 'Pin does not match',
      //                     bgColor: AppColors.red,
      //                   );
      //                   Timer(const Duration(milliseconds: 100), () {
      //                     controller.pinFocusNode.requestFocus();
      //                   });
      //                 }
      //               } else {
      //                 controller.pin = controller.pinController.text;
      //                 controller.pinController.clear();
      //                 controller.isPinEntered.value = true;
      //                 Timer(const Duration(milliseconds: 100), () {
      //                   controller.pinFocusNode.requestFocus();
      //                 });
      //               }
      //             }
      //           },
      //           focusedPinTheme: PinTheme(
      //             height: 60.h,
      //             width: 60.w,
      //             decoration: BoxDecoration(
      //               color: AppColors().dynamicThemeColor,
      //               borderRadius: BorderRadius.circular(10.r),
      //             ),
      //             textStyle: TextStyles.medium(
      //               22.sp,
      //               fontColor: AppColors.white,
      //             ),
      //           ),
      //           submittedPinTheme: PinTheme(
      //             height: 60.h,
      //             width: 60.w,
      //             decoration: BoxDecoration(
      //               color: AppColors().dynamicThemeColor,
      //               borderRadius: BorderRadius.circular(10.r),
      //             ),
      //             textStyle: TextStyles.medium(
      //               22.sp,
      //               fontColor: AppColors.white,
      //             ),
      //           ),
      //           defaultPinTheme: PinTheme(
      //             height: 60.h,
      //             width: 60.w,
      //             decoration: BoxDecoration(
      //               color: AppColors.f9f9f9,
      //               borderRadius: BorderRadius.circular(10.r),
      //             ),
      //             textStyle: TextStyles.medium(
      //               22.sp,
      //               fontColor: AppColors.white,
      //             ),
      //           ),
      //         ),
      //         Gap(20.h),
      //         GetBuilder<PinController>(builder: (ctrl) {
      //           return (isSplash == true &&
      //                   controller.isBioMetricSupported == true)
      //               ? IconButton(
      //                   onPressed: () {
      //                     controller.authenticate();
      //                   },
      //                   icon: Icon(
      //                     Icons.fingerprint,
      //                     size: 60.sp,
      //                   ),
      //                 )
      //               : const SizedBox.shrink();
      //         })
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}
