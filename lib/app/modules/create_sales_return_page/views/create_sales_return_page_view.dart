import 'package:flutter_slidable/flutter_slidable.dart';
import '../../../service/money_formatter.dart';
import '../controllers/create_sales_return_page_controller.dart';
import '../../../../exports.dart';

part 'edit_sales_return_number_bottomsheet.dart';

class CreateSalesReturnPageView
    extends GetView<CreateSalesReturnPageController> {
  const CreateSalesReturnPageView({super.key});
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: false);
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: GetBuilder<CreateSalesReturnPageController>(initState: (i) async {
        if (controller.argData != null) {
          await controller.fetchInvoiceProducts(
              invoiceId: controller.argData?.salesName?.id ?? '');
          await controller.setSalesReturnData(pl);
        }
      }, builder: (ctrl) {
        return Scaffold(
          appBar: AppBar(
            shape: const Border(
                bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
            scrolledUnderElevation: 0,
            leading: InkWell(
              child: Center(child: Assets.icons.backArrow.svg()),
              onTap: () {
                Get.back();
              },
            ),
            title: Text(
              'Create Sales Return',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
            centerTitle: false,
            actions: [
              // GestureDetector(
              //   onTap: () {
              //     Get.dialog(
              //       HelpVideoDialog(
              //         videoId: firebaseRemoteConfigService
              //                 .getYouTubeVideoId()
              //                 .createNewPurchaseReturn ??
              //             youtubePlaceHolderId,
              //         subTitleText: 'How to create purchase return ?',
              //       ),
              //     );
              //   },
              //   child: Lottie.asset(AppAnimationJsonString.guidPlayButtonGreen,
              //       height: 50.h, width: 50.w),
              // ),
              Padding(
                padding: EdgeInsets.only(right: 20.w, left: 5.w),
                child: ElevatedButton(
                  onPressed: () {
                    if (controller.formKey.currentState!.validate()) {
                      controller.previewSalesReturn(pl);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    elevation: 0,
                    backgroundColor: AppColors().dynamicThemeColor,
                    minimumSize: Size(90.w, 35.h),
                  ),
                  child: Text('Preview',
                      style: TextStyles.semiBold(17.sp,
                          fontColor: AppColors.white)),
                ),
              ),
            ],
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.all(20.w),
                child: CommonButton(
                  onPressed: () {
                    appController.closeKeyboard();
                    if (controller.formKey.currentState!.validate()) {
                      if (controller.argData != null) {
                        controller.updateSalesReturn(pl);
                      } else {
                        controller.createSalesReturn(context, pl);
                      }
                    }
                  },
                  widget: Text(
                    (controller.argData != null) ? 'Update' : 'Save',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                ),
              ),
            ],
          ),
          body: Form(
            key: controller.formKey,
            child: ListView(
              padding: EdgeInsets.only(bottom: 20.sp),
              children: [
                Gap(15.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Sales Return Details',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.sp),
                GestureDetector(
                  onTap: controller.editSalesReturnNumber,
                  child: Container(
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
                                  'SRN${controller.salesReturnNumber}',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors().dynamicThemeColor,
                                      decoration: TextDecoration.underline),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                )),
                            Gap(3.sp),
                            Obx(
                              () => Row(
                                children: [
                                  Text(
                                    DateFormat('yMMMMd').format(
                                      controller.salesReturnDate ??
                                          DateTime.now(),
                                    ),
                                    style: TextStyles.medium(
                                      16.sp,
                                      fontColor: AppColors.grey929da9,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: controller.editSalesReturnNumber,
                          child: Text(
                            'Edit',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Gap(20.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Invoice Name',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: CommonTextField(
                    hintText: 'Search Invoice Name/Number',
                    onChanged: (p0) {
                      controller.isInvoiceSelected = false;
                      controller.update();
                      if (controller.selectedInvoiceId != null) {
                        controller.selectedInvoiceId = null;
                        controller.invoiceNameController.clear();
                        controller.selectedClientId = null;
                        controller.clientNameController.clear();
                        controller.isOpenAllProducts = false;
                        controller.filteredProduct.clear();
                      }
                    },
                    controller: controller.invoiceNameController,
                    validator: (val) =>
                        controller.validator(val, 'Invoice Name'),
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red),
                  ),
                ),
                if (controller.invoiceNameController.text.isNotEmpty &&
                    controller.isInvoiceSelected == false)
                  Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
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
                      constraints: const BoxConstraints(maxHeight: 350),
                      child: Scrollbar(
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: (controller.filteredInvoice
                                  .where((e) =>
                                      e.invoiceStatus?.toLowerCase() != 'draft')
                                  .toList())
                              .length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: () {
                                controller.product = null;

                                controller.selectedClientId = controller
                                    .filteredInvoice[index].client?.id;
                                controller.clientNameController.text =
                                    controller.filteredInvoice[index].client
                                            ?.name ??
                                        '';
                                controller.selectedInvoiceId =
                                    controller.filteredInvoice[index].id;
                                controller.invoiceNameController.text =
                                    controller.filteredInvoice[index]
                                            .invoiceNumber ??
                                        '';
                                controller.isInvoiceSelected = true;
                                controller.isClientSelected = true;
                                appController.closeKeyboard();
                                controller.update();
                                controller.fetchInvoiceProducts(
                                    invoiceId: controller.selectedInvoiceId);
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
                                      child: Assets.icons.person.svg(
                                          height: 20,
                                          width: 20,
                                          colorFilter: ColorFilter.mode(
                                            AppColors().dynamicThemeColor,
                                            BlendMode.srcIn,
                                          )),
                                    ),
                                    title: Text(
                                        controller.filteredInvoice[index]
                                                .invoiceNumber ??
                                            '',
                                        style: TextStyles.semiBold(16.sp)),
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

                /// === === CLIENT
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Client Name',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Row(
                    children: [
                      Expanded(
                        child: CommonTextField(
                          hintText: 'Search Client Name/Number',
                          onChanged: (p0) {
                            controller.isClientSelected = false;
                            controller.update();
                            if (controller.selectedClientId != null) {
                              controller.selectedClientId = null;
                              controller.clientNameController.clear();
                            }
                          },
                          readOnly: true,
                          controller: controller.clientNameController,
                          prefixIcon: SizedBox(
                            height: 18.sp,
                            width: 18.sp,
                            child: Center(
                              child: Assets.icons.person.svg(
                                  colorFilter: ColorFilter.mode(
                                AppColors().dynamicThemeColor,
                                BlendMode.srcIn,
                              )),
                            ),
                          ),
                          validator: (val) =>
                              controller.validator(val, 'Client'),
                          errorBorderSide:
                              const BorderSide(color: AppColors.red),
                          focusedErrorBorderSide:
                              const BorderSide(color: AppColors.red),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(20.sp),

                /// ##### SELECT PRODUCT ##### ///
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Select Return Product',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: CommonTextField(
                    controller: controller.productsController,
                    hintText: 'Search/Select Product',
                    onChanged: (p0) {
                      controller.isOpenAllProducts = false;
                      if (controller.selectedProductId != null) {
                        controller.selectedProductId = null;
                        controller.productsController.clear();
                      }
                      controller.update();
                    },
                    readOnly: true,
                    onTap: () {
                      controller.productsController.clear();
                      appController.closeKeyboard();
                      controller.isOpenAllProducts =
                          !controller.isOpenAllProducts;
                      controller.update();
                    },
                    suffixIcon: IconButton(
                      onPressed: () {
                        controller.productsController.clear();
                        appController.closeKeyboard();
                        controller.isOpenAllProducts =
                            !controller.isOpenAllProducts;
                        controller.update();
                      },
                      icon: Icon(
                        controller.isOpenAllProducts == true
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                      ),
                      color: AppColors.blueShade2nd,
                    ),
                    validator: (val) =>
                        controller.validator('Product', 'Product'),
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red),
                  ),
                ),

                if (controller.isOpenAllProducts == true ||
                    controller.productsController.text.isNotEmpty)
                  Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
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
                        child: ListView.separated(
                          separatorBuilder: (context, index) => Gap(10.h),
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: controller.filteredProduct.length,
                          itemBuilder: (BuildContext context, int index) {
                            return controller
                                        .filteredProduct[index].isSelected ==
                                    false
                                ? InkWell(
                                    onTap: () {
                                      controller.filteredProduct[index]
                                          .isSelected = true;
                                      controller.productsController.clear();
                                      appController.closeKeyboard();
                                      controller.calculateProductSubTotal();
                                      controller.isOpenAllProducts = false;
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
                                            child: Assets.icons.person.svg(
                                                height: 20,
                                                width: 20,
                                                colorFilter: ColorFilter.mode(
                                                  AppColors().dynamicThemeColor,
                                                  BlendMode.srcIn,
                                                )),
                                          ),
                                          title: Text(
                                              controller.filteredProduct[index]
                                                  .title!,
                                              style:
                                                  TextStyles.semiBold(16.sp)),
                                          subtitle: Text(
                                            controller.filteredProduct[index]
                                                .selectedQuantity!
                                                .toString(),
                                            style: TextStyles.semiBold(16.sp),
                                          ),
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

                /// ##### SELECTED PRODUCT LISTING ##### ///
                ReorderableListView.builder(
                  shrinkWrap: true,
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10),
                  physics: const NeverScrollableScrollPhysics(),
                  onReorder: (int oldIndex, int newIndex) {
                    controller.onProductsReorder(oldIndex, newIndex);
                  },
                  proxyDecorator: (child, index, animation) {
                    return Material(
                      borderRadius: BorderRadius.circular(10.r),
                      color: AppColors.transparent,
                      child: child,
                    );
                  },
                  itemCount: controller.filteredProduct.length,
                  itemBuilder: (BuildContext context, int index) {
                    num sellingPrice = controller
                            .filteredProduct[index].sellingPrice
                            ?.toDouble() ??
                        0;
                    return controller.filteredProduct[index].isSelected == false
                        ? SizedBox.shrink(
                            key: ValueKey(controller.filteredProduct[index].id),
                          )
                        : Slidable(
                            key: ValueKey(controller.filteredProduct[index].id),
                            endActionPane: ActionPane(
                              extentRatio: 0.22,
                              motion: const ScrollMotion(),
                              children: [
                                InkWell(
                                  onTap: () {
                                    controller.filteredProduct[index]
                                        .isSelected = false;
                                    controller.update();
                                    controller.calculateProductSubTotal();
                                  },
                                  child: Container(
                                    width: 60,
                                    margin: EdgeInsets.symmetric(vertical: 5.h),
                                    decoration: BoxDecoration(
                                      color: AppColors().dynamicThemeColor,
                                    ),
                                    child: Center(
                                      child: Container(
                                        height: 30,
                                        width: 30,
                                        decoration: BoxDecoration(
                                          color:
                                              AppColors.white.withOpacity(.15),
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
                              margin: EdgeInsets.only(bottom: 10.h),
                              decoration: BoxDecoration(
                                color: AppColors.f9f9f9,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: ListTile(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                                leading: Assets.icons.burgerIcon.svg(),
                                title: Text(
                                  controller.filteredProduct[index].title ?? '',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                                subtitle: Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        'Qty X Rate',
                                        style: TextStyles.semiBold(16.sp,
                                            fontColor: AppColors.grey929da9),
                                      ),
                                    ),
                                    Gap(30.w),
                                    Flexible(
                                      child: Text(
                                        '${controller.filteredProduct[index].selectedQuantity} X ${moneyFormatter(controller.filteredProduct[index].sellingPrice ?? 0)}',
                                        style: TextStyles.semiBold(16.sp,
                                            fontColor: AppColors.grey929da9),
                                      ),
                                    ),
                                  ],
                                ),
                                trailing: Text(
                                  moneyFormatter(controller
                                          .filteredProduct[index]
                                          .selectedQuantity! *
                                      sellingPrice),
                                  style: TextStyles.semiBold(16.sp),
                                ),
                              ),
                            ),
                          );
                  },
                ),
                if (controller.filteredProduct.any((e) => e.isSelected == true))
                  Container(
                    height: 55,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: AppColors.f9f9f9,
                        borderRadius: BorderRadius.circular(10.r)),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Product Subtotal',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(20.w),
                          Expanded(
                            child: Text(
                              '${appController.currencySymbolOnly}${moneyFormatter(controller.totalProductSubTotal)}',
                              style: TextStyles.bold(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                              maxLines: 2,
                              textAlign: TextAlign.end,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                /// ##### NOTES ##### ///
                Gap(20.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Add Note',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: CommonTextField(
                    controller: controller.addNoteEditingController,
                    hintText: 'Add Note',
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
