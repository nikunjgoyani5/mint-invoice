part of 'payment_report_page_view.dart';

class CreatePaymentReportView extends StatefulWidget {
  final PaymentReportData? argData;
  const CreatePaymentReportView({super.key, this.argData});

  @override
  State<CreatePaymentReportView> createState() =>
      _CreatePaymentReportViewState();
}

class _CreatePaymentReportViewState extends State<CreatePaymentReportView> {
  PaymentReportPageController controller = Get.find();

  @override
  void initState() {
    if (widget.argData != null) {
      controller.setAllPaymentReportData(widget.argData!);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentReportPageController>(builder: (controller) {
      return GestureDetector(
        onTap: appController.closeKeyboard,
        child: WillPopScope(
          onWillPop: () async {
            controller.onPressedCreatePaymentBack();
            return true;
          },
          child: Scaffold(
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                  onTap: controller.onPressedCreatePaymentBack,
                  child: Center(child: Assets.icons.backArrow.svg())),
              title: Text(
                'Payment Report',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              ),
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TutorialVideoWidget(
                //   onTap: () {},
                //   text: 'How to create Payment Report in Mint Invoice App?',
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
                      'Payment Report Name',
                      style: TextStyles.bold(
                        16.sp,
                        fontColor: AppColors.blueShade2nd,
                      ),
                    ).paddingSymmetric(horizontal: 20.w),
                    Gap(13.h),
                    GestureDetector(
                      onTap: controller.openEditPaymentReportNameBottomSheet,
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
                                  'Payment Report # ',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors().dynamicThemeColor),
                                ),
                                Text(
                                  controller.paymentReportNumber,
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors.black),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: controller
                                  .openEditPaymentReportNameBottomSheet,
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
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Text(
                        'Client Name',
                        style: TextStyles.bold(16.sp),
                      ),
                    ),
                    Gap(12.sp),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: CommonTextField(
                        hintText: 'Search Client Name/Number',
                        maxLength: 35,
                        onChanged: (p0) {
                          controller.isclientSelected = false;
                          controller.update();
                          if (controller.selectedClientId != null) {
                            controller.selectedClientId = null;
                            controller.clientNameController.clear();
                          }
                        },
                        readOnly: true,
                        onTap: () {
                          controller.openClientSheet();
                        },
                        controller: controller.clientNameController,
                        prefixIcon: SizedBox(
                          height: 18.sp,
                          width: 18.sp,
                          child: Center(
                            child: Assets.icons.person.svg(),
                          ),
                        ),
                        validator: (val) => controller.validator(val, 'Client'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                      ),
                    ),
                    if (controller.clientNameController.text.isNotEmpty &&
                        controller.isclientSelected == false)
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
                        child: Column(
                          children: [
                            Container(
                              constraints: const BoxConstraints(maxHeight: 350),
                              child: Scrollbar(
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  itemCount: controller.filteredClients.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return InkWell(
                                      onTap: () {
                                        controller.selectedClientId = controller
                                            .filteredClients[index].id;
                                        controller.clientNameController.text =
                                            controller.filteredClients[index]
                                                    .name ??
                                                '';
                                        controller.isclientSelected = true;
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
                                            minTileHeight: 40,
                                            minVerticalPadding: 0.0,
                                            contentPadding: EdgeInsets.zero,
                                            leading: CircleAvatar(
                                              child: Assets.icons.person
                                                  .svg(height: 20, width: 20),
                                            ),
                                            title: Text(
                                                controller
                                                        .filteredClients[index]
                                                        .name ??
                                                    '',
                                                style:
                                                    TextStyles.semiBold(16.sp)),
                                            subtitle: Text(
                                                controller
                                                        .filteredClients[index]
                                                        .mobileNumber ??
                                                    '',
                                                style:
                                                    TextStyles.semiBold(16.sp)),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Gap(20.sp),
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
                                controller:
                                    controller.paymentFromDateController,
                                hintText: 'From Date',
                                readOnly: true,
                                onTap: controller.pickPaymentFromDate,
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
                                controller: controller.paymentToDateController,
                                hintText: 'To Date',
                                readOnly: true,
                                onTap: controller.pickpaymentToDate,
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
                          /*if (controller.reportTypeList.isEmpty) {
                            showSnackBar(
                                title: 'Payment Report',
                                message:
                                    'Please Select First From Date or To Date.');
                          } else {*/
                          setState(() {
                            controller.isOpenDropDown =
                                !controller.isOpenDropDown;
                          });
                          // }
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
                                                        .reportTypeController
                                                        .text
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
                    Gap(20.sp),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Text(
                        'Invoice Status',
                        style: TextStyles.bold(16.sp),
                      ),
                    ),
                    Gap(12.sp),

                    /// == == == == == NEEL == == == == ==
                    SizedBox(
                      height: 25.h,
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.sp),
                          child: Row(
                            children: [
                              CustomCheckbox(
                                size: 18.sp,
                                value: (controller.invoiceStatusList
                                    .every((e) => e['status'] == true)),
                                activeColor: AppColors().dynamicThemeColor,
                                onChanged: (val) {
                                  setState(() {
                                    for (int i = 0;
                                        i < controller.invoiceStatusList.length;
                                        i++) {
                                      controller.invoiceStatusList[i]
                                          ['status'] = val;
                                    }
                                  });
                                },
                              ),
                              Gap(10.w),
                              InkWell(
                                onTap: () {
                                  if (controller.invoiceStatusList
                                          .any((e) => e['status']) ==
                                      true) {
                                    if (controller.invoiceStatusList
                                            .every((e) => e['status']) ==
                                        true) {
                                      for (var item
                                          in controller.invoiceStatusList) {
                                        item['status'] = false;
                                      }
                                    } else {
                                      for (var item
                                          in controller.invoiceStatusList) {
                                        item['status'] = true;
                                      }
                                    }
                                  } else {
                                    for (var item
                                        in controller.invoiceStatusList) {
                                      item['status'] = true;
                                    }
                                  }
                                  setState(() {});
                                },
                                child: Text(
                                  'All',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                              ),
                              Gap(15.w),
                              ListView.separated(
                                shrinkWrap: true,
                                separatorBuilder: (context, index) => Gap(15.w),
                                scrollDirection: Axis.horizontal,
                                itemCount: controller.invoiceStatusList.length,
                                itemBuilder: (context, i) {
                                  return Row(
                                    children: [
                                      CustomCheckbox(
                                        size: 18.sp,
                                        value: controller.invoiceStatusList[i]
                                            ['status'],
                                        activeColor:
                                            AppColors().dynamicThemeColor,
                                        onChanged: (val) {
                                          setState(() {
                                            controller.invoiceStatusList[i]
                                                ['status'] = val;
                                          });
                                        },
                                      ),
                                      Gap(10.w),
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            controller.invoiceStatusList[i]
                                                    ['status'] =
                                                !controller.invoiceStatusList[i]
                                                    ['status'];
                                          });
                                        },
                                        child: Text(
                                          controller.invoiceStatusList[i]
                                              ['name'],
                                          style: TextStyles.semiBold(16.sp),
                                        ),
                                      )
                                    ],
                                  );
                                },
                              ),
                            ],
                          )),
                    )

                    /// == == == == == ORIGINAL == == == == ==
                    // SizedBox(
                    //   height: 25.h,
                    //   child: Padding(
                    //       padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //       child: Row(
                    //         children: [
                    //           ListView.separated(
                    //             shrinkWrap: true,
                    //             separatorBuilder: (context, index) => Gap(15.w),
                    //             scrollDirection: Axis.horizontal,
                    //             itemCount: controller.invoiceStatusList.length,
                    //             itemBuilder: (context, i) {
                    //               return Row(
                    //                 children: [
                    //                   CustomCheckbox(
                    //                     size: 18.sp,
                    //                     value: (controller.invoiceStatusList[i]
                    //                                 ['name'] ==
                    //                             'All')
                    //                         ? (controller.invoiceStatusList
                    //                             .every(
                    //                                 (e) => e['status'] == true))
                    //                         : controller.invoiceStatusList[i]
                    //                             ['status'],
                    //                     activeColor: AppColors().dynamicThemeColor,
                    //                     onChanged: (val) {
                    //                       if (val == true) {
                    //                         if (controller.invoiceStatusList[i]
                    //                                 ['name'] ==
                    //                             'All') {
                    //                           for (var element in controller
                    //                               .invoiceStatusList) {
                    //                             setState(() {
                    //                               element['status'] = true;
                    //                             });
                    //                           }
                    //                         } else {
                    //                           setState(() {
                    //                             controller.invoiceStatusList[i]
                    //                                 ['status'] = true;
                    //                           });
                    //                         }
                    //                       } else {
                    //                         if (controller.invoiceStatusList[i]
                    //                                 ['name'] ==
                    //                             'All') {
                    //                           for (var element in controller
                    //                               .invoiceStatusList) {
                    //                             setState(() {
                    //                               element['status'] = false;
                    //                             });
                    //                           }
                    //                         } else {
                    //                           setState(() {
                    //                             controller.invoiceStatusList[i]
                    //                                 ['status'] = false;
                    //                           });
                    //                         }
                    //                       }
                    //                     },
                    //                   ),
                    //                   Gap(10.w),
                    //                   Text(
                    //                     controller.invoiceStatusList[i]['name'],
                    //                     style: TextStyles.semiBold(16.sp),
                    //                   )
                    //                 ],
                    //               );
                    //             },
                    //           ),
                    //         ],
                    //       )),
                    // )
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
