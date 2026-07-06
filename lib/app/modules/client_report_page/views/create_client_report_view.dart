part of 'client_report_page_view.dart';

class CreateClientReportView extends StatefulWidget {
  final ClientReportData? argData;

  const CreateClientReportView({super.key, this.argData});

  @override
  State<CreateClientReportView> createState() => _CreateClientReportViewState();
}

class _CreateClientReportViewState extends State<CreateClientReportView> {
  ClientReportPageController controller = Get.find();
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    if (widget.argData != null) {
      controller.setAllClientReportData(widget.argData!);
    }
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientReportPageController>(builder: (controller) {
      return GestureDetector(
        onTap: appController.closeKeyboard,
        child: WillPopScope(
          onWillPop: () async {
            controller.onPressedCreateClientBack();
            return true;
          },
          child: Scaffold(
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                  onTap: controller.onPressedCreateClientBack,
                  child: Center(child: Assets.icons.backArrow.svg())),
              title: Text(
                'Client Report',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              ),
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TutorialVideoWidget(
                //   onTap: () {},
                //   text: 'How to create Client Report in Mint Invoice App?',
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
                controller: scrollController,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(10.h),
                    Text(
                      'Client Report Name',
                      style: TextStyles.bold(
                        16.sp,
                        fontColor: AppColors.blueShade2nd,
                      ),
                    ).paddingSymmetric(horizontal: 20.w),
                    Gap(13.h),
                    GestureDetector(
                      onTap: controller.openEditClientReportNameBottomSheet,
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
                                  'Client Report # ',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors().dynamicThemeColor),
                                ),
                                Text(
                                  controller.clientReportNumber,
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors.black),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: controller
                                  .openEditClientReportNameBottomSheet,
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
                        validator: (val) =>
                            controller.validator('Client', 'Client'),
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
                                        bool isAvailableClient = controller
                                            .selectedClient
                                            .contains(controller
                                                .filteredClients[index]);
                                        if (!isAvailableClient) {
                                          controller.selectedClient.add(
                                              controller
                                                  .filteredClients[index]);
                                        }
                                        controller.update();
                                        setState(() {});
                                        controller.clientNameController.clear();
                                        controller.isclientSelected = true;
                                        appController.closeKeyboard();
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
                    Gap(20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomCheckbox(
                            size: 17.sp,
                            activeColor: AppColors().dynamicThemeColor,
                            value: controller.isSelectedClientNoSale,
                            onChanged: (value) {
                              controller.isSelectedClientNoSale = value;
                              controller.update();
                            },
                          ),
                          Gap(10.w),
                          Expanded(
                              child: Text(
                            'Include customer with no sales',
                            style: TextStyles.semiBold(16.sp),
                          ))
                        ],
                      ),
                    ),
                    if (controller.selectedClient.isNotEmpty) Gap(20.h),
                    ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      itemBuilder: (context, index) {
                        return Slidable(
                          dragStartBehavior: DragStartBehavior.start,
                          // key: const ValueKey(0),
                          endActionPane: ActionPane(
                            extentRatio: 0.21,
                            motion: const BehindMotion(),
                            children: [
                              InkWell(
                                onTap: () {
                                  controller.selectedClient
                                      .remove(controller.selectedClient[index]);
                                  controller.update();
                                },
                                child: Container(
                                  width: 80.w,
                                  decoration: BoxDecoration(
                                    color: AppColors().dynamicThemeColor,
                                  ),
                                  child: Center(
                                    child: Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                        color: AppColors.white.withOpacity(.15),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                          child: Assets.icons.delete.svg()),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.f9f9f9,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ListTile(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              title: Text(
                                controller.selectedClient[index].name!,
                                style: TextStyles.semiBold(16.sp),
                              ),
                              leading: Assets.icons.person.svg(),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => Gap(10.h),
                      itemCount: controller.selectedClient.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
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
                                controller: controller.clientFromDateController,
                                hintText: 'From Date',
                                readOnly: true,
                                onTap: controller.pickClientFromDate,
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
                                controller: controller.clientToDateController,
                                hintText: 'To Date',
                                readOnly: true,
                                onTap: controller.pickclientToDate,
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
                                title: 'Client Report',
                                message:
                                    'Please Select First From Date or To Date.',
                                bgColor: AppColors.red);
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
