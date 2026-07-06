part of 'items_report_page_view.dart';

class CreateItemsReportView extends StatefulWidget {
  final ItemReportData? argData;

  const CreateItemsReportView({super.key, this.argData});

  @override
  State<CreateItemsReportView> createState() => _CreateItemsReportViewState();
}

class _CreateItemsReportViewState extends State<CreateItemsReportView> {
  ItemsReportPageController controller = Get.find();

  @override
  void initState() {
    if (widget.argData != null) {
      controller.setAllItemsReportData(widget.argData!);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemsReportPageController>(builder: (controller) {
      return WillPopScope(
        onWillPop: () async {
          controller.onPressedCreateItemBack();
          return true;
        },
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: Scaffold(
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                  onTap: controller.onPressedCreateItemBack,
                  child: Center(child: Assets.icons.backArrow.svg())),
              title: Text(
                'Items Report',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              ),
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TutorialVideoWidget(
                //   onTap: () {},
                //   text: 'How to create Item Report in Mint Invoice App?',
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
                      if (controller.formKey.currentState!.validate()) {
                        log('Download path: ${controller.saveLocalPath}');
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
                      'Items Report Name',
                      style: TextStyles.bold(
                        16.sp,
                        fontColor: AppColors.blueShade2nd,
                      ),
                    ).paddingSymmetric(horizontal: 20.w),
                    Gap(13.h),
                    GestureDetector(
                      onTap: controller.openEditItemReportNameBottomSheet,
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
                                  'Items Report # ',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors().dynamicThemeColor),
                                ),
                                Text(
                                  controller.itemsReportNumber,
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors.black),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed:
                                  controller.openEditItemReportNameBottomSheet,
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
                        readOnly: true,
                        onTap: () {
                          controller.openClientSheet();
                        },
                        onChanged: (p0) {
                          controller.isclientSelected = false;
                          controller.update();
                          if (controller.selectedClientId != null) {
                            controller.selectedClientId = null;
                            controller.clientNameController.clear();
                          }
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
                                        controller.selectedProducts.clear();
                                        controller.selectedClientId = controller
                                            .filteredClients[index].id;
                                        controller.isclientSelected = true;
                                        controller.clientNameController.text =
                                            controller.filteredClients[index]
                                                    .name ??
                                                '';
                                        controller.update();
                                        setState(() {});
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
                                                    .name!,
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
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Text(
                        'Item Name',
                        style: TextStyles.bold(16.sp),
                      ),
                    ),
                    Gap(12.sp),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: CommonTextField(
                        controller: controller.productsController,
                        hintText: 'Search/Select Item',
                        onChanged: (p0) {
                          controller.isOpenAllProducts = false;
                          if (controller.selectedProductId != null) {
                            controller.selectedProductId = null;
                            controller.productsController.clear();
                          }
                          controller.update();
                        },
                        validator: (val) =>
                            controller.validator('Item', 'Item'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                      ),
                    ),
                    if (controller.productsController.text.isNotEmpty)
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
                                blurRadius: 2,
                              )
                            ]),
                        child: Container(
                          constraints: const BoxConstraints(maxHeight: 260),
                          child: Scrollbar(
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              itemCount: controller.filteredProduct.length,
                              itemBuilder: (BuildContext context, int index) {
                                return controller.selectedProducts.contains(
                                            controller
                                                .filteredProduct[index]) ==
                                        false
                                    ? InkWell(
                                        onTap: () {
                                          controller.selectedClient.clear();
                                          controller.selectedClientId = null;
                                          controller.clientNameController
                                              .clear();
                                          controller.selectedProducts.contains(
                                                  controller
                                                      .filteredProduct[index])
                                              ? controller.selectedProducts
                                                  .remove(controller
                                                      .filteredProduct[index])
                                              : controller.selectedProducts.add(
                                                  controller
                                                      .filteredProduct[index]);
                                          controller.productsController.clear();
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
                                                child: Assets.icons.inventory
                                                    .svg(height: 20, width: 20),
                                              ),
                                              title: Text(
                                                  controller
                                                      .filteredProduct[index]
                                                      .title!,
                                                  style: TextStyles.semiBold(
                                                      16.sp)),
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink();
                              },
                            ),
                          ),
                        ),
                      ),
                    Gap(5.sp),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Wrap(
                        direction: Axis.horizontal,
                        children: controller.selectedProducts
                            .map((i) => Container(
                                  height: 40.h,
                                  alignment: Alignment.center,
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 5.sp, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: AppColors()
                                        .dynamicThemeColor
                                        .withOpacity(.20),
                                    borderRadius: BorderRadius.circular(15.r),
                                  ),
                                  padding: EdgeInsets.all(10.sp),
                                  constraints: BoxConstraints(
                                    maxWidth: 120.w,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          controller.selectedProducts.remove(i);
                                          appController.closeKeyboard();
                                          controller.update();
                                        },
                                        child: Assets.icons.close.svg(
                                            color:
                                                AppColors().dynamicThemeColor),
                                      ),
                                      SizedBox(width: 8.sp),
                                      Expanded(
                                        child: Text(
                                          i.title!,
                                          style: TextStyles.semiBold(16.sp,
                                              fontColor: AppColors()
                                                  .dynamicThemeColor),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                    Gap(10.sp),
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
                                controller: controller.itemsFromDateController,
                                hintText: 'From Date',
                                readOnly: true,
                                onTap: controller.pickItemFromDate,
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
                                controller: controller.itemsToDateController,
                                hintText: 'To Date',
                                readOnly: true,
                                onTap: controller.pickitemsToDate,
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
                                title: 'Item Report',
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
