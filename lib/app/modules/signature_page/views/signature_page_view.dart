import '../../../theme/common_widget/common_snack_bar.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

import '../../../../exports.dart';
import '../controllers/signature_page_controller.dart';

class SignaturePageView extends GetView<SignaturePageController> {
  const SignaturePageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GestureDetector(
      onTap: () {
        appController.closeKeyboard();
      },
      child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              child: Center(child: Assets.icons.backArrow.svg()),
              onTap: () {
                if (controller.data == 'Estimate') {
                  if (controller
                          .createEstimatePageController.isSavedSignature ==
                      true) {
                    Get.back();
                  } else {
                    Get.back();
                    controller.createEstimatePageController
                        .signatureImportPath = null;
                  }
                } else if (controller.data == 'Invoice') {
                  if (controller.createInvoicePageController.isSavedSignature ==
                      true) {
                    Get.back();
                  } else {
                    Get.back();
                    controller.createInvoicePageController.signatureImportPath =
                        null;
                  }
                } else {
                  Get.back();
                }
              },
            ),
            title: Text(
              'Signature',
              style: TextStyles.semiBold(20, fontColor: AppColors.blueShade2nd),
            ),
            actions: [
              ElevatedButton(
                onPressed: controller.importImage,
                style: ElevatedButton.styleFrom(
                    elevation: 0, backgroundColor: AppColors.white),
                child: Text('+ Import',
                    style: TextStyles.semiBold(14,
                        fontColor: AppColors().dynamicThemeColor)),
              ),
              IconButton(
                onPressed: () {
                  if (controller.isSignatureDraw == true) {
                    if (controller.signatureNameController.text.isEmpty) {
                      showSnackBar(
                        message: 'Please enter a signature name.',
                        bgColor: AppColors.red,
                        title: 'Signature',
                      );
                    } else {
                      controller.saveImage(pl);
                    }
                  } /*else if (controller.data == 'Estimate') {
                    if (controller.createEstimatePageController
                                .signatureImportPath !=
                            null &&
                        controller.createEstimatePageController
                                .isSavedSignature ==
                            false) {
                      controller.createEstimatePageController.isSavedSignature =
                          true;
                      // Get.back();
                      if (controller.signatureNameController.text.isEmpty) {
                        showSnackBar(
                          message: 'Please enter a signature name.',
                          bgColor: AppColors.red,
                          title: 'Signature',
                        );
                      } else {
                        controller.createSignature(
                            pl,
                            controller.createEstimatePageController
                                    .signatureImportPath ??
                                '');
                      }
                    } else {
                      Get.back();
                    }
                  } else if (controller.data == 'Invoice') {
                    if (controller.createInvoicePageController
                                .signatureImportPath !=
                            null &&
                        controller
                                .createInvoicePageController.isSavedSignature ==
                            false) {
                      controller.createInvoicePageController.isSavedSignature =
                          true;
                      // Get.back();
                      if (controller.signatureNameController.text.isEmpty) {
                        showSnackBar(
                          message: 'Please enter a signature name.',
                          bgColor: AppColors.red,
                          title: 'Signature',
                        );
                      } else {
                        controller.createSignature(
                            pl,
                            controller.createInvoicePageController
                                    .signatureImportPath ??
                                '');
                      }
                    } else {
                      Get.back();
                    }
                  } */
                  else {
                    if (controller.signatureNameController.text.isEmpty) {
                      showSnackBar(
                        message: 'Please enter a signature name.',
                        bgColor: AppColors.red,
                        title: 'Signature',
                      );
                    } else if (controller.importedSignaturePath == null &&
                        controller.isSignatureDraw == false) {
                      showSnackBar(
                          title: 'Signature',
                          message: 'Please Draw Signature.',
                          bgColor: AppColors.red);
                    } else {
                      controller.createSignature(
                          pl, controller.importedSignaturePath ?? '');
                    }
                  }
                },
                icon: Assets.icons.checkTick.svg(),
              )
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Your Name',
                    style: TextStyles.bold(16.sp),
                  ),
                ),
                Gap(12.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: CommonTextField(
                    hintText: 'Enter Your Name',
                    controller: controller.signatureNameController,
                    keyboardType: TextInputType.name,
                    inputFormatters: [appController.stringAndDigitTextFormat],
                  ),
                ),
                Padding(
                    padding: const EdgeInsets.all(20),
                    child: DottedBorder(
                      strokeWidth: 2,
                      dashPattern: const [5, 2],
                      color: AppColors.black.withOpacity(0.4),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height - 350.h,
                        child: GetBuilder<SignaturePageController>(
                            builder: (context) {
                          if (controller.data == 'Estimate') {
                            if (controller.importedSignaturePath == null) {
                              return SfSignaturePad(
                                key: controller.signatureGlobalKey,
                                backgroundColor: Colors.white,
                                strokeColor: Colors.black,
                                minimumStrokeWidth: controller.currentStroke,
                                maximumStrokeWidth: 10.0,
                                onDraw: (offset, time) {
                                  controller.isSignatureDraw = true;
                                },
                              );
                            } else {
                              return Image.file(
                                File(
                                  controller.importedSignaturePath!,
                                ),
                              );
                            }
                          } else if (controller.data == 'Invoice') {
                            if (controller.importedSignaturePath == null) {
                              return SfSignaturePad(
                                key: controller.signatureGlobalKey,
                                backgroundColor: Colors.white,
                                strokeColor: Colors.black,
                                minimumStrokeWidth: controller.currentStroke,
                                maximumStrokeWidth: 10.0,
                                onDraw: (offset, time) {
                                  controller.isSignatureDraw = true;
                                },
                              );
                            } else {
                              return Image.file(
                                File(
                                  controller.importedSignaturePath!,
                                ),
                              );
                            }
                          } else {
                            if (controller.importedSignaturePath == null) {
                              return SfSignaturePad(
                                key: controller.signatureGlobalKey,
                                backgroundColor: Colors.white,
                                strokeColor: Colors.black,
                                minimumStrokeWidth: controller.currentStroke,
                                maximumStrokeWidth: 10.0,
                                onDraw: (offset, time) {
                                  controller.isSignatureDraw = true;
                                },
                              );
                            } else {
                              return Image.file(
                                File(
                                  controller.importedSignaturePath!,
                                ),
                              );
                            }
                          }
                        }),
                      ),
                    )),
                Row(
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned(
                              left: 20.sp,
                              top: 23.sp,
                              child: Center(
                                  child: SizedBox(
                                      width: MediaQuery.of(context).size.width -
                                          90,
                                      child: Assets.icons.slideBar.svg()))),
                          Obx(() => Slider(
                                thumbColor: AppColors().dynamicThemeColor,
                                activeColor: Colors.transparent,
                                inactiveColor: Colors.transparent,
                                value: controller.currentStroke,
                                max: 20,
                                divisions: 10,
                                onChanged: (double value) {
                                  controller.currentStroke = value;
                                  controller.update();
                                },
                              )),
                        ],
                      ),
                    ),
                    Gap(10.sp),
                    GestureDetector(
                            onTap: () {
                              controller.handleClearButtonPressed();
                            },
                            child: Assets.icons.eraser.svg(color: Colors.grey))
                        .paddingOnly(bottom: 6),
                    Gap(20.sp)
                  ],
                )
              ],
            ),
          )),
    );
  }
}
