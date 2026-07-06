import '../../../data/models/loss_report_model.dart';

import '../controllers/loss_report_page_controller.dart';

import '../../../../exports.dart';

class CreateLossReportView extends StatefulWidget {
  final LossReportData? argData;
  const CreateLossReportView({super.key, this.argData});

  @override
  State<CreateLossReportView> createState() => _CreateLossReportViewState();
}

class _CreateLossReportViewState extends State<CreateLossReportView> {
  LossReportPageController controller = Get.find();

  @override
  void initState() {
    if (widget.argData != null) {
      controller.setAllLossReportData(widget.argData!);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LossReportPageController>(builder: (controller) {
      return WillPopScope(
        onWillPop: () async {
          controller.onPressedCreateLossBack();
          return true;
        },
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
                onTap: controller.onPressedCreateLossBack,
                child: Center(child: Assets.icons.backArrow.svg())),
            title: Text(
              'Loss Report',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // TutorialVideoWidget(
              //   onTap: () {},
              //   text: 'How to create Loss Report in Mint Invoice App?',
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
          body: Form(
            key: controller.formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(10.h),
                  Text(
                    'Loss Report Name',
                    style: TextStyles.bold(
                      16.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ).paddingSymmetric(horizontal: 20.w),
                  Gap(13.h),
                  GestureDetector(
                    onTap: controller.openEditLossReportNameBottomSheet,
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
                                'Loss Report # ',
                                style: TextStyles.semiBold(16.sp,
                                    fontColor: AppColors().dynamicThemeColor),
                              ),
                              Text(
                                controller.lossReportNumber,
                                style: TextStyles.semiBold(16.sp,
                                    fontColor: AppColors.black),
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed:
                                controller.openEditLossReportNameBottomSheet,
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
                  Row(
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
                              controller: controller.lossFromDateController,
                              hintText: 'From Date',
                              readOnly: true,
                              onTap: controller.pickLossFromDate,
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
                              controller: controller.lossToDateController,
                              hintText: 'To Date',
                              readOnly: true,
                              onTap: controller.pickLossToDate,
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
                  Gap(20.sp),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Text(
                      'Report type',
                      style: TextStyles.bold(16.sp),
                    ),
                  ),
                  Gap(12.sp),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: CommonTextField(
                      readOnly: true,
                      controller: controller.reportTypeController,
                      hintText: 'Select Reports Type',
                      onTap: () {
                        setState(() {
                          controller.isOpenDropDown =
                              !controller.isOpenDropDown;
                        });
                      },
                      onChanged: (p0) {},
                      suffixIcon: Icon(
                        controller.isOpenDropDown == true
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                      ),
                      validator: (val) =>
                          controller.validator(val, 'Report Type'),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                  ),
                  if (controller.isOpenDropDown == true)
                    Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 10.h),
                      decoration: BoxDecoration(
                          color: AppColors.f9f9f9,
                          borderRadius: BorderRadius.circular(10.r),
                          boxShadow: const [
                            BoxShadow(
                                color: AppColors.f9f9f9,
                                spreadRadius: 2,
                                blurRadius: 2)
                          ]),
                      child: Container(
                        constraints: const BoxConstraints(maxHeight: 250),
                        child: Scrollbar(
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: controller.reportTypeList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    controller.reportTypeController.text =
                                        controller.reportTypeList[index];
                                    controller.isOpenDropDown = false;
                                  });
                                  appController.closeKeyboard();
                                  controller.update();
                                },
                                child: Container(
                                  margin: EdgeInsets.all(2.sp),
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(10),
                                  decoration: const BoxDecoration(
                                      color: AppColors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.f9f9f9,
                                          spreadRadius: 2,
                                          blurRadius: 2,
                                        )
                                      ]),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: ListTile(
                                      minTileHeight: 20,
                                      minVerticalPadding: 0.0,
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(
                                          controller.reportTypeList[index],
                                          style: TextStyles.semiBold(16.sp)),
                                      trailing:
                                          controller.reportTypeList[index] ==
                                                  controller
                                                      .reportTypeController.text
                                              ? Assets.icons.checked.svg()
                                              : null,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
