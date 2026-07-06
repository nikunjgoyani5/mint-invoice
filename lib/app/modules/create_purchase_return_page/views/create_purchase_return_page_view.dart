import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/firebase_config.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_app_dialog.dart';

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../../exports.dart';
import '../../../utils/animation_strings.dart';
import '../controllers/create_purchase_return_page_controller.dart';

part 'edit_purchase_return_number_bottomsheet.dart';

part 'purchase_return_discount_charges_view.dart';

class CreatePurchaseReturnPageView
    extends GetView<CreatePurchaseReturnPageController> {
  const CreatePurchaseReturnPageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: GetBuilder<CreatePurchaseReturnPageController>(initState: (state) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await controller.getAllPurchaseRecord(pl);

          if (controller.argData != null) {
            await controller.fetchPurchasesProducts(
                purchaseId: controller.argData?.purchaseName?.id ?? '');
            await controller.setPurchaseReturnData(pl);
          }
        });
      }, builder: (ctrl) {
        return Scaffold(
          appBar: AppBar(
            shape: const Border(
                bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
            scrolledUnderElevation: 0,
            leading: InkWell(
              child: Center(child: Assets.icons.backArrow.svg()),
              onTap: () async {
                await adService.showInterAds(() {
                  Get.back();
                }, AdsLabel.purchaseReturnIntrestitial);
              },
            ),
            title: Text(
              '${controller.argData != null ? 'Update' : 'Create'} Purchase Return',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
            centerTitle: false,
            actions: [
              GestureDetector(
                onTap: () {
                  Get.dialog(
                    HelpVideoDialog(
                      videoId: firebaseRemoteConfigService
                              .getYouTubeVideoId()
                              .createNewPurchaseReturn ??
                          youtubePlaceHolderId,
                      subTitleText: 'How to create purchase return ?',
                    ),
                  );
                },
                child: Lottie.asset(AppAnimationJsonString.guidPlayButtonGreen,
                    height: 50.h, width: 50.w),
              ),
              Padding(
                padding: EdgeInsets.only(right: 20.w, left: 5.w),
                child: ElevatedButton(
                  onPressed: () async {
                    await controller.previewPurchaseReturn(pl);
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
                  onPressed: () async {
                    appController.closeKeyboard();
                    if (controller.formKey.currentState!.validate()) {
                      if (controller.argData != null) {
                        await adService.showInterAds(() async {
                          await controller.updatePurchaseReturn(pl);
                        }, AdsLabel.purchaseReturnIntrestitial);
                      } else {
                        await adService.showInterAds(() async {
                          await controller.createPurchaseReturn(context, pl);
                        }, AdsLabel.purchaseReturnIntrestitial);
                      }
                    }
                  },
                  widget: Text(
                    controller.argData != null ? 'Update' : 'Save',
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
                Gap(
                  15.sp,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Purchase Return Details',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.sp),
                GestureDetector(
                  onTap: controller.editEstimateNumber,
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
                                  'PRN${controller.purchaseReturnNumber}',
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
                                      controller.purchaseReturnDate ??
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
                          onPressed: controller.editEstimateNumber,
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
                    'Purchase Name',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: CommonTextField(
                    hintText: 'Search Purchase Name/Number',
                    onChanged: (p0) {
                      controller.isPurchaseSelected = false;
                      controller.update();
                      if (controller.selectedPurchaseId != null) {
                        controller.selectedPurchaseId = null;
                        controller.purchaseNameController.clear();
                        controller.selectedSupplierId = null;
                        controller.supplierNameController.clear();
                        controller.isOpenAllProducts = false;
                        controller.filteredProduct.clear();
                      }
                    },
                    controller: controller.purchaseNameController,
                    validator: (val) =>
                        controller.validator(val, 'Purchase Name'),
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red),
                  ),
                ),
                if (controller.purchaseNameController.text.isNotEmpty &&
                    controller.isPurchaseSelected == false)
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
                          itemCount: (controller.filteredPurchase
                                  .where(
                                      (e) => e.status?.toLowerCase() != 'draft')
                                  .toList())
                              .length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: () {
                                controller.product = null;

                                controller.selectedSupplierId = controller
                                    .filteredPurchase[index].supplier?.id;
                                controller.supplierNameController.text =
                                    controller.filteredPurchase[index].supplier!
                                        .name!;
                                controller.selectedPurchaseId =
                                    controller.filteredPurchase[index].id;
                                controller.purchaseNameController.text =
                                    controller.filteredPurchase[index]
                                            .purchaseName ??
                                        '';
                                controller.isPurchaseSelected = true;
                                controller.isSupplierSelected = true;
                                appController.closeKeyboard();
                                controller.update();
                                controller.fetchPurchasesProducts(
                                    purchaseId: controller.selectedPurchaseId);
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
                                        controller.filteredPurchase[index]
                                                .purchaseName ??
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

                /// === === SUPPLIER
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Supplier Name',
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
                          hintText: 'Search Supplier Name/Number',
                          onChanged: (p0) {
                            controller.isSupplierSelected = false;
                            controller.update();
                            if (controller.selectedSupplierId != null) {
                              controller.selectedSupplierId = null;
                              controller.supplierNameController.clear();
                            }
                          },
                          readOnly: true,
                          // onTap: () {
                          //   controller.showSupplierSheet();
                          // },
                          controller: controller.supplierNameController,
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
                          // suffixIcon: Row(
                          //   mainAxisSize: MainAxisSize.min,
                          //   children: [
                          //     Container(
                          //       height: 60.h,
                          //       width: 3.w,
                          //       color: AppColors.white,
                          //     ),
                          //     Gap(8.w),
                          //     IconButton(
                          //       onPressed: () async {
                          //         await Get.to(() => CreateSupplierPageView(
                          //             fromAdd: true,
                          //             argData: SupplierData(
                          //               name: controller
                          //                   .supplierNameController.text,
                          //             )));
                          //         controller.supplierNameController.clear();
                          //         controller.update();
                          //       },
                          //       icon: Assets.icons.addFill.svg(),
                          //     ),
                          //     Gap(8.w),
                          //   ],
                          // ),
                          validator: (val) =>
                              controller.validator(val, 'Supplier'),
                          errorBorderSide:
                              const BorderSide(color: AppColors.red),
                          focusedErrorBorderSide:
                              const BorderSide(color: AppColors.red),
                        ),
                      ),
                      // Gap(3.sp),
                      // Container(
                      //   height: 55,
                      //   width: 80.sp,
                      //   decoration: BoxDecoration(
                      //     color: AppColors.f9f9f9,
                      //     borderRadius: BorderRadius.horizontal(
                      //         right: Radius.circular(10.r)),
                      //   ),
                      //   child: Center(
                      //     child: IconButton(
                      //       onPressed: () async {
                      //         await Get.to(
                      //           () => CreateSupplierPageView(
                      //             fromAdd: true,
                      //             argData: SupplierData(
                      //               name:
                      //                   controller.supplierNameController.text,
                      //             ),
                      //           ),
                      //         );
                      //       },
                      //       icon: Assets.icons.addFill.svg(),
                      //     ),
                      //   ),
                      // ),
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
                    num purchasePrice = 0.0;
                    purchasePrice = controller
                            .filteredProduct[index].purchasePrice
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
                                    Text(
                                      'Qty : ${controller.filteredProduct[index].selectedQuantity}',
                                      style: TextStyles.medium(14.sp,
                                          fontColor: AppColors.grey929da9),
                                    ),
                                    // Gap(30.w),
                                    // Text(
                                    //   '${controller.filteredProduct[index].selectedQuantity}',
                                    //   // '${controller.filteredProduct[index].selectedQuantity} X ${moneyFormatter(controller.filteredProduct[index].purchasePrice ?? 0)}',
                                    //   // '${controller.filteredProduct[index].selectedQuantity} X ${controller.filteredProduct[index].purchasePrice?.toStringAsFixed(2) ?? 0}',
                                    //   style: TextStyles.semiBold(16.sp,
                                    //       fontColor: AppColors.grey929da9),
                                    // ),
                                  ],
                                ),
                                trailing: Text(
                                  moneyFormatter(controller
                                          .filteredProduct[index]
                                          .selectedQuantity! *
                                      purchasePrice),
                                  // (controller.filteredProduct[index]
                                  //             .selectedQuantity! *
                                  //         purchasePrice)
                                  //     .toStringAsFixed(2),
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
                              // '${appController.currencySymbolOnly}${controller.totalProductSubTotal.toStringAsFixed(2)}',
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
                Gap(12.sp),
                // InkWell(
                //   onTap: () {
                //     showCustomizationBottomSheet(context,controller);
                //   },
                //   child: Row(
                //     mainAxisAlignment:
                //     MainAxisAlignment.end,
                //     children: [
                //       Icon(
                //         Icons.add,
                //         color:
                //         AppColors().dynamicThemeColor,
                //         size: 22.sp,
                //       ),
                //       Text(
                //         'Customize',
                //         style: TextStyles.medium(16.sp,
                //             fontColor: AppColors()
                //                 .dynamicThemeColor),
                //       ),
                //       Gap(10.w),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),
        );
      }),
    );
  }

  void showCustomizationBottomSheet(
      BuildContext context, CreatePurchaseReturnPageController controller) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Obx(
              () {
                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1.3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: controller.templateList.length,
                        itemBuilder: (context, index) {
                          return Obx(
                            () {
                              return GestureDetector(
                                onTap: () {
                                  if (index < 3) {
                                    controller.selectedTemplateId.value = index;
                                  }
                                },
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.asset(
                                        controller.templateList[index],
                                        fit: BoxFit.cover,
                                        width: 200,
                                        height: 800,
                                      ),
                                    ),
                                    controller.selectedTemplateId.value == index
                                        ? ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            child: Container(
                                              // width: 200,
                                              // height: 200,
                                              color: AppColors.darkGreen,
                                              child: const Icon(
                                                Icons.check,
                                                color: Colors.white,
                                              ),
                                            ),
                                          )
                                        : const SizedBox(),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Product and Service',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors.black)),
                          Switch(
                            activeColor: AppColors.grey929da9,
                            value: true,
                            onChanged: (value) {},
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Rate/Unit',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors.black)),
                          Switch(
                            activeColor: AppColors.grey929da9,
                            value: true,
                            onChanged: (value) {},
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Discount',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors.black)),
                          Switch(
                            activeColor: AppColors.grey929da9,
                            value: true,
                            onChanged: (value) {},
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('QTY',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors.black)),
                          Switch(
                            activeColor: AppColors.darkGreen,
                            value: controller.isCustomizeQty.value,
                            onChanged: (value) {
                              controller.isCustomizeQty.value = value;
                            },
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Tax',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors.black)),
                          Switch(
                            activeColor: AppColors.grey929da9,
                            value: true,
                            onChanged: (value) {},
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Amount',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors.black)),
                          Switch(
                            activeColor: AppColors.grey929da9,
                            value: true,
                            onChanged: (value) {},
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ));
      },
    );
  }
}
