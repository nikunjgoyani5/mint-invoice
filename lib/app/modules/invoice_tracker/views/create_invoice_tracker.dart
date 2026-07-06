import '../../../../exports.dart';
import '../../../theme/common_widget/common_expantiontile.dart';
import '../../../theme/common_widget/common_switch_tile_view.dart';
import '../controllers/invoice_tracker_controller.dart';

class CreateInvoiceTracker extends GetView<InvoiceTrackerController> {
  const CreateInvoiceTracker({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              controller.clearValues();
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Create Invoice Tracker',
            style: TextStyles.semiBold(
              20.spMax,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
          actions: [
            // Padding(
            //   padding: EdgeInsets.only(right: 23.sp),
            //   child: InkWell(
            //     onTap: () {},
            //     child: Center(child: Assets.icons.scan.svg()),
            //   ),
            // ),
            Padding(
              padding: EdgeInsets.only(right: 23.sp),
              child: InkWell(
                onTap: () {},
                child: Center(child: Assets.icons.search.svg()),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(22.sp),
          child: GetBuilder<InvoiceTrackerController>(builder: (ctrl) {
            return CommonButton(
              onPressed: controller.nameController.text.isEmpty ||
                      controller.categoriesController.text ==
                          'Select Categories' ||
                      controller.dateController.text.isEmpty ||
                      controller.taxController.text.isEmpty ||
                      controller.amountController.text.isEmpty ||
                      controller.descriptionController.text.isEmpty ||
                      controller.photoController.text.isEmpty
                  ? null
                  : controller.saveInvoiceTracker,
              // onPressed: controller.saveInvoiceTracker,
              widget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Create',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                  Gap(20.h),
                  Assets.icons.nextArrow.svg()
                ],
              ),
            );
          }),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 21.5.sp),
          child: GetBuilder<InvoiceTrackerController>(builder: (ctrl) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(36.h),
                  Text(
                    'Invoice Tracker Number',
                    style: TextStyles.semiBold(
                      17.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                  Gap(13.h),
                  Container(
                    padding: EdgeInsets.only(left: 20.sp),
                    color: AppColors.f9f9f9,
                    height: 60,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(() => Text(
                                  'Invoice Tracker #${controller.invoiceNumber}',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors().dynamicThemeColor),
                                )),
                            Gap(3.sp),
                            Text(
                              controller.date,
                              // DateFormat('yMMMMd').format(
                              //     controller.date ?? DateTime.now()),
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors.grey929da9),
                            ),
                            // Obx(
                            //   () => Row(
                            //     children: [
                            //       Text(
                            //         controller.date,
                            //         // DateFormat('yMMMMd').format(
                            //         //     controller.date ?? DateTime.now()),
                            //         style: TextStyles.semiBold(16.sp,
                            //             fontColor: AppColors.grey929da9),
                            //       ),
                            //       // if (controller.dueDate != null) ...[
                            //       //   Text(
                            //       //     'asf',
                            //       //     // '- ${controller.dueDate!.difference(controller.date ?? DateTime.now()).inDays} day(s) to due',
                            //       //     style: TextStyles.semiBold(16.sp,
                            //       //         fontColor: AppColors.grey929da9),
                            //       //   )
                            //       // ]
                            //     ],
                            //   ),
                            // ),
                          ],
                        ),
                        TextButton(
                          onPressed: controller.editInvoiceNumber,
                          child: Text(
                            'Edit',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                        )
                      ],
                    ),
                  ),
                  Gap(20.h),
                  Text(
                    'Vendor Name',
                    style: TextStyles.semiBold(
                      17.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                  Gap(13.h),
                  CommonTextField(
                    hintText: 'Vendor Name',
                    controller: controller.nameController,
                    onChanged: (val) {
                      controller.update();
                    },
                  ),
                  Gap(20.h),
                  Text(
                    'Categories',
                    style: TextStyles.semiBold(
                      17.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                  Gap(13.h),
                  CommonDropDownWidget(
                    displayText: controller.categoriesController.text,
                    isOpenDropDown: false,
                    widget: Container(
                      constraints: const BoxConstraints(
                        minHeight: 100,
                        maxHeight: 200,
                      ),
                      // padding: EdgeInsets.all(5.sp),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.blueShade2nd.withOpacity(0.1),
                            blurRadius: 2.0,
                            spreadRadius: 1.0,
                            offset: const Offset(0.0, 2.0),
                          ),
                        ],
                      ),
                      child: Scrollbar(
                        interactive: true,
                        thickness: 5,
                        thumbVisibility: true,
                        scrollbarOrientation: ScrollbarOrientation.right,
                        child: SingleChildScrollView(
                          child: Column(
                            children: List.generate(
                              controller.categoriesList.length,
                              (i) => ListTile(
                                onTap: () {
                                  controller.categoriesController.text =
                                      controller.categoriesList[i];
                                  controller.update();
                                },
                                title: Text(
                                  controller.categoriesList[i],
                                  style: TextStyles.medium(
                                    18.sp,
                                    fontColor: AppColors().dynamicThemeColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Gap(20.h),
                  Text(
                    'Date',
                    style: TextStyles.semiBold(
                      17.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                  Gap(13.h),
                  CommonTextField(
                    controller: controller.dateController,
                    hintText: 'Select Date',
                    readOnly: true,
                    onTap: controller.pickInvoiceDate,
                    suffixIcon: const Icon(
                      Icons.calendar_today,
                      color: AppColors.grey929da9,
                    ),
                  ),
                  Gap(20.h),
                  Text(
                    'Paid',
                    style: TextStyles.semiBold(
                      17.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                  Gap(13.h),
                  commonSwitchTileView(
                    controller.isPaid ? 'Paid' : 'Unpaid',
                    controller.isPaid,
                    (newVal) {
                      controller.isPaid = newVal;
                      controller.update();
                    },
                  ),
                  Gap(20.h),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Tax',
                              style: TextStyles.bold(16.sp),
                            ),
                            Gap(10.sp),
                            CommonTextField(
                              controller: controller.taxController,
                              keyboardType: TextInputType.number,
                              hintText: 'Tax in Percentage',
                              onChanged: (val) {
                                controller.onChnagedTaxAmountPr(val);

                                controller.update();
                              },
                            ),
                          ],
                        ),
                      ),
                      Gap(12.sp),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Amount',
                              style: TextStyles.bold(16.sp),
                            ),
                            Gap(10.sp),
                            CommonTextField(
                              controller: controller.amountController,
                              keyboardType: TextInputType.number,
                              onTap: () {},
                              prefixIcon: Padding(
                                padding: EdgeInsets.only(left: 15.sp),
                                child: InkWell(
                                  onTap: () {
                                    showCurrencyPicker(
                                      context: context,
                                      showFlag: true,
                                      showCurrencyName: true,
                                      showCurrencyCode: true,
                                      onSelect: (Currency currency) {
                                        controller.currency = currency.symbol;
                                        controller.update();
                                        // controller.currency = currency;
                                      },
                                    );
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        controller.currency == ''
                                            ? '\$'
                                            : controller.currency,
                                        style: TextStyles.semiBold(
                                          23.86.sp,
                                          fontColor: AppColors.grey929da9,
                                        ),
                                      ),
                                      Gap(9.w),
                                      Assets.icons.dropdown.svg(),
                                    ],
                                  ),
                                ),
                              ),
                              hintText: 'Amount',
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (val) {
                                controller.update();
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Gap(20.h),
                  Text(
                    'Description',
                    style: TextStyles.semiBold(
                      17.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                  Gap(13.h),
                  CommonTextField(
                    controller: controller.descriptionController,
                    hintText: 'Description',
                    maxLines: 4,
                    onChanged: (val) {
                      controller.update();
                    },
                  ),
                  Gap(20.h),
                  Text(
                    'Add Photo',
                    style: TextStyles.semiBold(
                      17.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                  Gap(13.h),
                  GestureDetector(
                    onTap: () async {
                      controller.photoController.text =
                          (await FileService.pickFileBottomsheet()) ?? '';
                      controller.update();
                    },
                    child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15.sp),
                        height: 50,
                        width: Get.width,
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          color: AppColors.f9f9f9,
                          borderRadius: BorderRadius.all(
                            Radius.circular(10.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Assets.icons.attachPhoto.svg(
                                height: 18.sp,
                                width: 18.sp,
                                colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                            Gap(20.w),
                            (controller.photoController.text.isEmpty)
                                ? Text(
                                    'Attach photo',
                                    style: TextStyles.semiBold(16.sp,
                                        fontColor: AppColors.grey929da9),
                                  )
                                : Padding(
                                    padding: const EdgeInsets.all(3),
                                    child: SizedBox(
                                      width: 80,
                                      child: Image.file(
                                        File(
                                          controller.photoController.text
                                              .toString(),
                                        ),
                                      ),
                                    ),
                                  ),
                          ],
                        )),
                  ),
                  Gap(50.h),
                  // CommonButton(
                  //   onPressed: controller.nameController.text.isEmpty ||
                  //           controller.categoriesController.text ==
                  //               'Select Categories' ||
                  //           controller.dateController.text.isEmpty ||
                  //           controller.taxController.text.isEmpty ||
                  //           controller.amountController.text.isEmpty ||
                  //           controller.descriptionController.text.isEmpty ||
                  //           controller.photoController.text.isEmpty
                  //       ? null
                  //       : controller.saveInvoiceTracker,
                  //   // onPressed: controller.saveInvoiceTracker,
                  //   widget: Row(
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       Text(
                  //         'Create',
                  //         style: TextStyles.semiBold(20.sp,
                  //             fontColor: AppColors.white),
                  //       ),
                  //       Gap(20.h),
                  //       Assets.icons.nextArrow.svg()
                  //     ],
                  //   ),
                  // ),
                  // Gap(20.h),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
