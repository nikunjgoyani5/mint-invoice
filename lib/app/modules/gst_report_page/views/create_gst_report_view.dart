part of 'gst_report_page_view.dart';

class CreateGstReportView extends StatefulWidget {
  final GstReportData? argData;
  const CreateGstReportView({super.key, this.argData});

  @override
  State<CreateGstReportView> createState() => _CreateGstReportViewState();
}

class _CreateGstReportViewState extends State<CreateGstReportView> {
  GstReportPageController controller = Get.find();

  @override
  void initState() {
    if (widget.argData != null) {
      controller.setAllGstReportData(widget.argData!);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GstReportPageController>(builder: (controller) {
      return WillPopScope(
        onWillPop: () async {
          controller.onPressedCreateGstBack();
          return true;
        },
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
                onTap: controller.onPressedCreateGstBack,
                child: Center(child: Assets.icons.backArrow.svg())),
            title: Text(
              'Gst Report',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // TutorialVideoWidget(
              //   onTap: () {},
              //   text: 'How to create GST Report in Mint Invoice App?',
              // ),
              Padding(
                padding: EdgeInsets.all(20.sp),
                child: CommonButton(
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Export Report',
                        style: TextStyles.semiBold(20.sp,
                            fontColor: AppColors.white),
                      ),
                      Gap(20.h),
                      Assets.icons.nextArrow.svg()
                    ],
                  ),
                  onPressed: () async {
                    log('Download path: ${controller.saveLocalPath}');
                    if (controller.formKey.currentState!.validate()) {
                      if (widget.argData == null) {
                        controller.openExportReportBottomSheet(null);
                      } else {
                        controller
                            .openExportReportBottomSheet(widget.argData!.id);
                      }
                    }
                  },
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(10.h),
                Text(
                  'Gst Report Name',
                  style: TextStyles.bold(
                    16.sp,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ).paddingSymmetric(horizontal: 20.w),
                Gap(13.h),
                GestureDetector(
                  onTap: controller.openEditGstReportNameBottomSheet,
                  child: Container(
                    padding: EdgeInsets.only(left: 20.sp),
                    color: AppColors.f9f9f9,
                    height: 60,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Gst Report # ',
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ),
                            Text(
                              controller.gstReportNumber,
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors.black),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed:
                              controller.openEditGstReportNameBottomSheet,
                          child: Text(
                            'Edit',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Gap(20.h),
                Form(
                  key: controller.formKey,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'From Date',
                              style: TextStyles.bold(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ),
                            Gap(12.h),
                            CommonTextField(
                              controller: controller.gstFromDateController,
                              hintText: 'From Date',
                              readOnly: true,
                              onTap: controller.pickGstFromDate,
                              maxLines: 1,
                              suffixIcon: const Icon(
                                Icons.calendar_today,
                                color: AppColors.grey929da9,
                              ),
                              validator: (val) =>
                                  controller.validator(val, 'From Date'),
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                            ),
                          ],
                        ),
                      ),
                      Gap(10.w),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'To Date',
                              style: TextStyles.bold(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ),
                            Gap(12.h),
                            CommonTextField(
                              controller: controller.gstToDateController,
                              hintText: 'To Date',
                              readOnly: true,
                              onTap: controller.pickgstToDate,
                              maxLines: 1,
                              suffixIcon: const Icon(
                                Icons.calendar_today,
                                color: AppColors.grey929da9,
                              ),
                              validator: (val) =>
                                  controller.validator(val, 'To Date'),
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                            ),
                          ],
                        ),
                      )
                    ],
                  ).paddingSymmetric(horizontal: 20.w),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
