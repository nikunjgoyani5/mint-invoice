import '../../../data/models/sales_report_model.dart';

import '../../../../exports.dart';
import '../controllers/sales_report_page_controller.dart';

class CreateSalesReportView extends StatefulWidget {
  final SalesReportData? argData;
  const CreateSalesReportView({super.key, this.argData});

  @override
  State<CreateSalesReportView> createState() => _CreateSalesReportViewState();
}

class _CreateSalesReportViewState extends State<CreateSalesReportView> {
  SalesReportPageController controller = Get.find();

  @override
  void initState() {
    if (widget.argData != null) {
      controller.setAllSalesReportData(widget.argData!);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SalesReportPageController>(builder: (controller) {
      return WillPopScope(
        onWillPop: () async {
          controller.onPressedCreateSalesBack();
          return true;
        },
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
                onTap: controller.onPressedCreateSalesBack,
                child: Center(child: Assets.icons.backArrow.svg())),
            title: Text(
              'Sales Report',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // TutorialVideoWidget(
              //   onTap: () {},
              //   text: 'How to create Sales Report in Mint Invoice App?',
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
                    // var status = await Permission.storage.request();
                    // if (status.isGranted) {
                    log('Download path: ${controller.saveLocalPath}');
                    if (controller.formKey.currentState!.validate()) {
                      if (widget.argData == null) {
                        controller.openExportReportBottomSheet(null);
                      } else {
                        controller
                            .openExportReportBottomSheet(widget.argData!.id);
                      }
                    }
                    // } else {
                    //   log('Permission denied');
                    // }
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
                    'Sales Report Name',
                    style: TextStyles.bold(
                      16.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ).paddingSymmetric(horizontal: 20.w),
                  Gap(13.h),
                  GestureDetector(
                    onTap: controller.openEditSalesReportNameBottomSheet,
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
                                'Sales Report # ',
                                style: TextStyles.semiBold(16.sp,
                                    fontColor: AppColors().dynamicThemeColor),
                              ),
                              Text(
                                controller.salesReportNumber,
                                style: TextStyles.semiBold(16.sp,
                                    fontColor: AppColors.black),
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed:
                                controller.openEditSalesReportNameBottomSheet,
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
                  // Gap(20.h),
                  // Text(
                  //   'Select Business',
                  //   style: TextStyles.bold(16.sp),
                  // ).paddingSymmetric(horizontal: 20.w),
                  // Gap(12.h),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  //   child: CommonTextField(
                  //     hintText: 'Search Business Name/Number',
                  //     onChanged: (p0) {
                  //       controller.isbusinessSelected = false;
                  //       controller.update();
                  //     },
                  //     controller: controller.businesssearchController,
                  //     prefixIcon: SizedBox(
                  //       height: 18.sp,
                  //       width: 18.sp,
                  //       child: Center(
                  //         child: Assets.icons.person.svg(),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // if (controller.businesssearchController.text.isNotEmpty &&
                  //     controller.isbusinessSelected == false)
                  //   Container(
                  //     margin:
                  //         EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  //     decoration: BoxDecoration(
                  //         color: AppColors.f9f9f9,
                  //         borderRadius: BorderRadius.circular(10.r),
                  //         boxShadow: const [
                  //           BoxShadow(
                  //               color: AppColors.f9f9f9,
                  //               spreadRadius: 2,
                  //               blurRadius: 2)
                  //         ]),
                  //     child: Container(
                  //       constraints: const BoxConstraints(maxHeight: 350),
                  //       child: Scrollbar(
                  //         child: ListView.builder(
                  //           padding: EdgeInsets.zero,
                  //           shrinkWrap: true,
                  //           itemCount: controller.filteredBusiness.length,
                  //           itemBuilder: (BuildContext context, int index) {
                  //             return InkWell(
                  //               onTap: () {
                  //                 bool isAlreadyAvailable = controller.selectedValue
                  //                     .contains(controller.filteredBusiness[index]);
                  //                 if (isAlreadyAvailable) {
                  //                   controller.selectedValue
                  //                       .remove(controller.filteredBusiness[index]);
                  //                 } else {
                  //                   controller.selectedValue
                  //                       .add(controller.filteredBusiness[index]);
                  //                 }
                  //                 appController.closeKeyboard();
                  //                 controller.businesssearchController.clear();
                  //                 controller.update();
                  //               },
                  //               child: Container(
                  //                 margin: EdgeInsets.all(2.sp),
                  //                 width: double.infinity,
                  //                 padding: const EdgeInsets.all(10),
                  //                 decoration: const BoxDecoration(
                  //                     color: AppColors.white,
                  //                     boxShadow: [
                  //                       BoxShadow(
                  //                         color: AppColors.f9f9f9,
                  //                         spreadRadius: 2,
                  //                         blurRadius: 2,
                  //                       )
                  //                     ]),
                  //                 child: Align(
                  //                   alignment: Alignment.centerLeft,
                  //                   child: ListTile(
                  //                     minTileHeight: 40,
                  //                     minVerticalPadding: 0.0,
                  //                     contentPadding: EdgeInsets.zero,
                  //                     leading: CircleAvatar(
                  //                       child: Assets.icons.person
                  //                           .svg(height: 20, width: 20),
                  //                     ),
                  //                     title: Text(
                  //                         controller.filteredBusiness[index],
                  //                         style: TextStyles.semiBold(16.sp)),
                  //                   ),
                  //                 ),
                  //               ),
                  //             );
                  //           },
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // Wrap(
                  //         children: controller.selectedValue
                  //             .map((item) => Container(
                  //                 padding: EdgeInsets.symmetric(
                  //                     horizontal: 10.w, vertical: 5.h),
                  //                 decoration: BoxDecoration(
                  //                     borderRadius: BorderRadius.circular(10.r),
                  //                     color: AppColors().dynamicThemeColor.withOpacity(0.15)),
                  //                 child: Row(
                  //                   children: [
                  //                     Text(
                  //                       item,
                  //                       style: TextStyles.semiBold(14.sp,
                  //                           fontColor: AppColors().dynamicThemeColor),
                  //                     ),
                  //                   ],
                  //                 )))
                  //             .toList()
                  //             .cast<Widget>())
                  //     .paddingSymmetric(horizontal: 20.w, vertical: 10.h),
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
                              controller: controller.salesFromDateController,
                              hintText: 'From Date',
                              readOnly: true,
                              maxLines: 1,
                              onTap: controller.pickSalesFromDate,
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
                              controller: controller.salesToDateController,
                              hintText: 'To Date',
                              readOnly: true,
                              maxLines: 1,
                              onTap: controller.pickSalesToDate,
                              suffixIcon: const Icon(
                                Icons.calendar_today,
                                color: AppColors.grey929da9,
                              ),
                              validator: (val) =>
                                  controller.validator(val, 'Due Date'),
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
                          controller.validator(val, 'Report type'),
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
