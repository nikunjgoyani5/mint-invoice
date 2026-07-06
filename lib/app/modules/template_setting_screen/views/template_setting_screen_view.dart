import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// ignore: depend_on_referenced_packages
import 'package:syncfusion_flutter_core/theme.dart';
import '../../../../exports.dart';
import '../controllers/template_setting_screen_controller.dart';

class TemplateSettingScreenView
    extends GetView<TemplateSettingScreenController> {
  const TemplateSettingScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
    return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Preview',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(20.sp),
              child: CommonButton(
                  onPressed: () {
                    StorageService.saveSelectedTempId(
                        controller.selectedTemplateIndex.value.toString());
                    Get.offAllNamed(Routes.FORTH_IAP_SCREEN,
                        arguments: 'Intro');
                  },
                  widget: Text(
                    'Continue',
                    style: TextStyles.bold(20.sp, fontColor: AppColors.white),
                  )),
            )
          ],
        ),
        body: GetBuilder<TemplateSettingScreenController>(
          init: TemplateSettingScreenController(),
          builder: (controller) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Select Templates That Suit\nYour Business',
                    style: TextStyles.bold(26.sp),
                    textAlign: TextAlign.center,
                  ),
                  Gap(5.h),
                  Text(
                    'Choose from professionally crafted\ntemplates that align with your brand.',
                    style: TextStyles.light(16.sp),
                    textAlign: TextAlign.center,
                  ),
                  Gap(50.h),
                  Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      itemCount: controller.templatesList.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                        mainAxisSpacing: 15,
                        crossAxisSpacing: 16,
                      ),
                      itemBuilder: (context, index) {
                        final isSelected =
                            controller.selectedTemplateIndex.value == index;
                        return GestureDetector(
                          onTap: () {
                            controller.selectedTemplateIndex.value = index;
                            controller.update();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: isSelected
                                  ? Border.all(color: Colors.green, width: 2)
                                  : Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.asset(
                                    controller.templatesList[index]['image']!,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Gap(10.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (isSelected)
                                      const Icon(Icons.check_circle,
                                          color: Colors.green, size: 18),
                                    if (isSelected) const SizedBox(width: 4),
                                    Text(
                                      controller.templatesList[index]['label']!,
                                      style: TextStyle(
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                                Gap(10.h),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              )),
        ));
  }
}
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// // ignore: depend_on_referenced_packages
// import 'package:syncfusion_flutter_core/theme.dart';
// import '../../../../exports.dart';
// import '../controllers/template_setting_screen_controller.dart';

// class TemplateSettingScreenView
//     extends GetView<TemplateSettingScreenController> {
//   const TemplateSettingScreenView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
//     return Scaffold(
//         appBar: AppBar(
//           scrolledUnderElevation: 0,
//           leading: InkWell(
//             onTap: () {
//               Get.back();
//             },
//             child: Center(child: Assets.icons.backArrow.svg()),
//           ),
//           title: Text(
//             'Preview',
//             style: TextStyles.semiBold(20.spMax,
//                 fontColor: AppColors.blueShade2nd),
//           ),
//         ),
//         body: GetBuilder<TemplateSettingScreenController>(
//           init: TemplateSettingScreenController(),
//           builder: (controller) => Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 18.0),
//             child: Column(
//               children: [
//                 SizedBox(
//                   height: 37,
//                   child: ListView.separated(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: controller.templatesList.length,
//                     itemBuilder: (context, index) => Obx(
//                       () => GestureDetector(
//                         onTap: () {
//                           controller.selectedTemplateIndex.value = index;
//                         },
//                         child: Container(
//                           height: 37,
//                           width: 140.w,
//                           decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: controller.selectedTemplateIndex.value ==
//                                         index
//                                     ? AppColors.green
//                                     : AppColors.webStock,
//                                 width: 1,
//                               ),
//                               borderRadius: BorderRadius.circular(59),
//                               color: AppColors.white),
//                           alignment: Alignment.center,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               controller.selectedTemplateIndex.value == index
//                                   ? Container(
//                                       height: 20,
//                                       width: 20,
//                                       decoration: const BoxDecoration(
//                                           color: AppColors.green,
//                                           shape: BoxShape.circle),
//                                       alignment: Alignment.center,
//                                       child: const Icon(
//                                         Icons.check,
//                                         color: AppColors.white,
//                                         size: 18,
//                                       ),
//                                     )
//                                   : const SizedBox(),
//                               controller.selectedTemplateIndex.value == index
//                                   ? Gap(6.w)
//                                   : const SizedBox(),
//                               Text(
//                                 controller.templatesList[index]['name'],
//                                 style: TextStyles.semiBold(
//                                   17,
//                                   fontColor:
//                                       controller.selectedTemplateIndex.value ==
//                                               index
//                                           ? AppColors.green
//                                           : AppColors.grey929da9,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     separatorBuilder: (context, index) => Gap(10.w),
//                   ),
//                 ),
//                 Gap(20.h),
//                 Expanded(
//                   child: Obx(
//                     () => SfPdfViewerTheme(
//                       data: const SfPdfViewerThemeData(
//                         backgroundColor: AppColors.white,
//                       ),
//                       child: SfPdfViewer.asset(
//                         controller.templatesList[
//                             controller.selectedTemplateIndex.value]['pdf'],
//                         key: pdfViewerKey,
//                       ),
//                     ),
//                   ),
//                 ),
//                 Gap(20.h),
//                 CommonButton(
//                   onPressed: () {
//                     StorageService.saveSelectedTempId(
//                         controller.selectedTemplateIndex.value.toString());
//                     Get.back();
//                   },
//                   widget: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         'Save',
//                         style: TextStyles.semiBold(20.sp,
//                             fontColor: AppColors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Gap(20.h),
//               ],
//             ),
//           ),
//         ));
//   }
// }
