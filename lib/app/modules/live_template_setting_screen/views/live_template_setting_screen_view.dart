import 'dart:convert';
import '../../../../exports.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../controllers/live_template_setting_screen_controller.dart';

class LiveTemplateSettingScreenView
    extends GetView<LiveTemplateSettingScreenController> {
  final LiveTemplateSettingScreenController tempController =
      Get.put(LiveTemplateSettingScreenController());

  final dynamic receivedData;

  LiveTemplateSettingScreenView({super.key, required this.receivedData});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Center(child: Assets.icons.backArrow.svg()),
        ),
        title: Text(
          'Preview',
          style:
              TextStyles.semiBold(20.spMax, fontColor: AppColors.blueShade2nd),
        ),
      ),
      body: GetBuilder<LiveTemplateSettingScreenController>(
        initState: (state) {
          tempController.selectedTemplateIndex =
              int.parse(StorageService.getSelectedTemplateId()).obs;
          tempController.checkDataType(pl, receivedData);
        },
        init: LiveTemplateSettingScreenController(),
        builder: (controller) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            children: [
              SizedBox(
                height: 37,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.templatesList.length,
                  itemBuilder: (context, index) => Obx(
                    () => GestureDetector(
                      onTap: () {
                        controller.selectedTemplateIndex.value = index;
                        controller.checkDataType(pl, receivedData);
                      },
                      child: Container(
                        height: 37,
                        width: 170.w,
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: controller.selectedTemplateIndex.value ==
                                      index
                                  ? AppColors.green
                                  : AppColors.webStock,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(59),
                            color: AppColors.white),
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            controller.selectedTemplateIndex.value == index
                                ? Container(
                                    height: 20,
                                    width: 20,
                                    decoration: const BoxDecoration(
                                        color: AppColors.green,
                                        shape: BoxShape.circle),
                                    alignment: Alignment.center,
                                    child: const Icon(
                                      Icons.check,
                                      color: AppColors.white,
                                      size: 18,
                                    ),
                                  )
                                : const SizedBox(),
                            controller.selectedTemplateIndex.value == index
                                ? Gap(6.w)
                                : const SizedBox(),
                            Text(
                              controller.templatesList[index],
                              style: TextStyles.semiBold(
                                16.sp,
                                fontColor:
                                    controller.selectedTemplateIndex.value ==
                                            index
                                        ? AppColors.green
                                        : AppColors.grey929da9,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  separatorBuilder: (context, index) => Gap(10.w),
                ),
              ),
              Gap(20.h),
              controller.pdfFile == null || controller.loader == true
                  ? Column(
                      children: [
                        SizedBox(
                          height: 300.h,
                        ),
                        const CircularProgressIndicator(),
                      ],
                    )
                  : Expanded(
                      child: SfPdfViewerTheme(
                        data: const SfPdfViewerThemeData(
                          backgroundColor: AppColors.white,
                        ),
                        child: SfPdfViewer.file(
                          controller.pdfFile!,
                          key: pdfViewerKey,
                        ),
                      ),
                    ),
              Gap(60.h),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: CommonButton(
          onPressed: () async {
            log('receivedData :- ${jsonEncode(receivedData)}');
            await controller.onTapSaveButton(pl, receivedData, context);
          },
          widget: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Save',
                style: TextStyles.semiBold(20.sp, fontColor: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
