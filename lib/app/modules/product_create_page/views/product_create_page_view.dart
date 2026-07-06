// ignore: library_prefixes
import 'package:cupertino_tabbar/cupertino_tabbar.dart' as CupertinoTabBar;
import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/firebase_config.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/product_collection_response_model.dart';
import '../../../service/money_formatter.dart';
import '../../../service/two_decimal_input_formatter.dart';
import '../../../theme/common_widget/common_app_dialog.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../../../utils/animation_strings.dart';
import '../../../utils/app_image_viewer.dart';
import '../../../utils/firebase_events.dart';
import '../../product_list_page/views/batch/create_batch_view.dart';
import '../../quick_report/controllers/quick_report_controller.dart';
import '../controllers/product_create_page_controller.dart';
import 'advanced_product_bottomsheet.dart';

part 'add_attribute_bottomsheet_view.dart';
part 'add_new_tax_bottomsheet_view.dart';
part 'gst_sheet.dart';
part 'product_collection_selection_view.dart';
part 'purchase_price_tax_status_bottomsheet_view.dart';
part 'quantity_expiry_date_sheet.dart';
part 'select_purchase_tax_bottomsheet.dart';
part 'select_tax_bottomsheet_view.dart';
part 'selling_price_tax_status_bottomsheet_view.dart';

class ProductCreatePageView extends GetView<ProductCreatePageController> {
  const ProductCreatePageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<ProductCreatePageController>(builder: (controller) {
      return DefaultTabController(
        length: 2,
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
            // controller.onPressedBack();
          },
          child: Scaffold(
            appBar: AppBar(
              shape: const Border(
                  bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
              scrolledUnderElevation: 0,
              leading: InkWell(
                onTap: () async {
                  await adService.showInterAds(() async {
                    await controller.onPressedBack();
                  }, AdsLabel.productIntrestitial);
                },
                child: Center(child: Assets.icons.backArrow.svg()),
              ),
              title: Text(
                (controller.data == null) ? 'Create Product' : 'Edit Product',
                style: TextStyles.semiBold(20.spMax,
                    fontColor: AppColors.blueShade2nd),
              ),
              centerTitle: false,
              actions: [
                InkWell(
                  onTap: () {
                    Get.dialog(
                      HelpVideoDialog(
                        videoId: firebaseRemoteConfigService
                                .getYouTubeVideoId()
                                .createNewProduct ??
                            youtubePlaceHolderId,
                        subTitleText: 'How to create a new product ?',
                      ),
                    );
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 20.w, left: 5.w),
                    child: Lottie.asset(
                        AppAnimationJsonString.guidPlayButtonGreen,
                        height: 50.h,
                        width: 50.w),
                  ),
                )
              ],
            ),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.grey929da9.withOpacity(0.04),
                    offset: const Offset(0, -4),
                    blurRadius: 4.3,
                    spreadRadius: 0,
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // TutorialVideoWidget(
                  //   onTap: () {},
                  //   text: 'How to create Product in Mint Invoice App?',
                  // ),
                  Padding(
                    padding: EdgeInsets.all(20.h),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${appController.currencySymbol} ${moneyFormatter(controller.finalTotalAmount)}',
                                // '${appController.currencySymbol} ${controller.finalTotalAmount.toStringAsFixed(2)}',
                                style: TextStyles.semiBold(16.sp,
                                    fontColor: AppColors.black),
                                maxLines: 1,
                                textAlign: TextAlign.end,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                'Final Total Amount',
                                style: TextStyles.medium(14.sp),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 50.w,
                        ),
                        SizedBox(
                          width: 120,
                          child: CommonButton(
                            widget: Text(
                              (controller.data == null) ? 'Create' : 'Update',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors.white),
                            ),
                            onPressed: () async {
                              FirebaseEvents.setFirebaseEvent(
                                  'create_product_create_button_event', {});
                              if (controller.productNameController.text
                                  .trim()
                                  .isEmpty) {
                                controller.productNameController.clear();
                                controller.isNameEntered = false;
                                controller.update();
                              } else {
                                controller.isNameEntered = true;
                                controller.update();
                                if (controller.formKey.currentState!
                                    .validate()) {
                                  if (controller.data != null) {
                                    await adService.showInterAds(() async {
                                      await controller.updateProduct(pl);
                                    }, AdsLabel.productIntrestitial);
                                  } else {
                                    await adService.showInterAds(() async {
                                      await controller.createProduct(pl);
                                    }, AdsLabel.productIntrestitial);
                                  }
                                } /*else {
                                  controller.tabController.animateTo(0);
                                }*/
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            backgroundColor: AppColors.white,
            body: SingleChildScrollView(
              child: Form(
                key: controller.formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Gap(10),
                      Text(
                        'Product Name',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(12.sp),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          border: Border.all(
                            width: 1,
                            color: (controller.isNameEntered)
                                ? const Color(0xffD8DDE3)
                                : AppColors.red,
                            // color: Color(0xffD8DDE3),
                          ),
                          borderRadius: BorderRadius.all(
                            Radius.circular(8.r),
                          ),
                        ),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 5,
                            ),
                            CommonTextField(
                              hintText: 'Name',
                              maxLines: 1,
                              controller: controller.productNameController,
                              focusNode: controller.productNameFocusNode,
                              keyboardType: TextInputType.name,
                              /*validator: (val) =>
                                  controller.validator(val, 'Product Name'),*/
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              inputFormatters: [
                                appController.stringAndDigitTextFormat
                              ],
                              borderColor: AppColors.transparent,
                            ),
                            const Divider(
                              indent: 20,
                              endIndent: 20,
                              color: Color(0xffEFF1F3),
                              height: 2,
                            ),
                            CommonTextField(
                              hintText: 'Details(e.g. Completed on 1/12)',
                              controller: controller.descriptionController,
                              // keyboardType: TextInputType.name,
                              borderColor: AppColors.transparent,
                              onChanged: (val) {
                                // controller.onChnagedVal();
                              },
                              maxLines: 3,
                              textInputAction: TextInputAction.newline,
                              keyboardType: TextInputType.multiline,
                            ),
                          ],
                        ),
                      ),
                      if (controller.isNameEntered == false)
                        Column(
                          children: [
                            Gap(6.h),
                            Text(
                              '   Product Name is Required',
                              style: TextStyles.medium(
                                16.sp,
                                fontColor: AppColors.red,
                              ),
                            ),
                          ],
                        ),
                      Gap(20.sp),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Selling Price',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                                Gap(12.sp),
                                CommonTextField(
                                  hintText: 'Selling Price',
                                  controller: controller.sellingPriceController,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'^\d*\.?\d*')),
                                  ],
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    signed: true,
                                    decimal: true,
                                  ),
                                  onChanged: (val) {
                                    if (val.startsWith('.') ||
                                        val.startsWith('0')) {
                                      controller.sellingPriceController.clear();
                                    }
                                    controller.calculateProductFinalAmount();
                                    // controller.onChnagedVal();
                                    controller
                                        .calculatebasePrice(TaxWith.withTax);
                                  },
                                  maxLines: 1,
                                  radius:
                                      BorderRadius.all(Radius.circular(7.r)),
                                  validator: (val) => controller.validator(
                                      val, 'Selling Price'),
                                  focusedErrorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  errorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                ),
                              ],
                            ),
                          ),
                          const Gap(4),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tax',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                                Gap(12.sp),
                                CommonTextField(
                                  hintText: 'Select Tax',
                                  controller: controller.sellingTaxController,
                                  keyboardType: TextInputType.name,
                                  readOnly: true,
                                  onTap: controller.selectTax,
                                  maxLines: 1,
                                  suffixIcon: SizedBox(
                                    height: 15,
                                    width: 15,
                                    child: Assets.icons.dropdown2.svg(
                                      width: 10.w,
                                      height: 10.h,
                                      fit: BoxFit.scaleDown,
                                      colorFilter: const ColorFilter.mode(
                                        AppColors.grey929da9,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                  /*validator: (val) =>
                                      controller.validator(val, 'Selling Tax'),*/
                                  errorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  focusedErrorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Gap(20.sp),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Units',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                                Gap(12.sp),
                                CommonTextField(
                                  hintText: 'Select Unit',
                                  controller: controller.productUnitController,
                                  readOnly: true,
                                  maxLines: 1,
                                  onTap: controller.onPressedProductUnit,
                                  keyboardType: TextInputType.number,
                                  focusedErrorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  errorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  suffixIcon: SizedBox(
                                    height: 14.h,
                                    width: 14.w,
                                    child: Assets.icons.dropdown2.svg(
                                      width: 10.w,
                                      height: 10.h,
                                      fit: BoxFit.scaleDown,
                                      colorFilter: const ColorFilter.mode(
                                        AppColors.grey929da9,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Gap(4),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Quantity',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                                Gap(12.sp),
                                CommonTextField(
                                  hintText: 'Product Quantity',
                                  maxLines: 1,
                                  onTap: () {
                                    if (controller.data != null) {
                                      appController.closeKeyboard();
                                      Get.to(
                                        () => CreateBatchView(
                                          product: controller.data,
                                          isUpdate: false,
                                          fromSelection: true,
                                          val: 0,
                                          page: 'Product Create',
                                        ),
                                      );
                                    }
                                  },
                                  controller: controller.productQtyController,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'[0-9]')),
                                  ],
                                  validator: (val) =>
                                      controller.validator(val, 'Quantity'),
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    signed: true,
                                    decimal: true,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Gap(20.h),
                      Text(
                        'Discount',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(12.sp),
                      CommonTextField(
                        hintText: (controller.selectedDiscountType ==
                                DiscountWith.inAmount)
                            ? '0${appController.currencySymbolOnly}'
                            : '0%',
                        controller: (controller.selectedDiscountType ==
                                DiscountWith.inAmount)
                            ? controller.discountFlatController
                            : controller.discountPercentageController,
                        inputFormatters: [
                          TwoDecimalInputFormatter(),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(
                          signed: true,
                          decimal: true,
                        ),
                        maxLines: 1,
                        onChanged: (val) {
                          if (controller.selectedDiscountType ==
                              DiscountWith.inAmount) {
                            if (double.parse(val.isEmpty ? '0' : val) >
                                double.parse((controller
                                        .sellingPriceController.text.isEmpty)
                                    ? '0'
                                    : controller.sellingPriceController.text)) {
                              controller.discountFlatController.setText(
                                  (controller
                                          .sellingPriceController.text.isEmpty)
                                      ? '0'
                                      : controller.sellingPriceController.text);
                              controller.onChangeDiscount(
                                  'flatDiscount',
                                  (controller
                                          .sellingPriceController.text.isEmpty)
                                      ? '0'
                                      : controller.sellingPriceController.text);
                            } else {
                              controller.onChangeDiscount('flatDiscount', val);
                            }
                          } else {
                            controller.onChangeDiscount('discountPr', val);
                          }
                        },
                        suffixIcon: SizedBox(
                          height: 35.h,
                          width: 120.w,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: CupertinoTabBar.CupertinoTabBar(
                              outerVerticalPadding: 0,
                              innerHorizontalPadding: 20,
                              borderRadius: BorderRadius.circular(7.r),
                              const Color(0xffEBEBEB),
                              AppColors.white,
                              [
                                Text(
                                  '%',
                                  style: TextStyles.semiBold(
                                    18.sp,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                Text(
                                  appController.currencySymbolOnly,
                                  style: TextStyles.semiBold(
                                    18.sp,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                              controller.discountTabbarValue,
                              (int index) {
                                if (index == 0) {
                                  controller.selectedDiscountType =
                                      DiscountWith.inPurcentage;
                                  controller.discountPercentageController
                                      .clear();

                                  controller.onChangeDiscount(
                                    'discountPr',
                                    controller.discountPercentageController.text
                                            .isEmpty
                                        ? '0'
                                        : controller
                                            .discountPercentageController.text,
                                  );
                                  controller.update();
                                } else if (index == 1) {
                                  controller.selectedDiscountType =
                                      DiscountWith.inAmount;
                                  controller.discountFlatController.clear();
                                  controller.onChangeDiscount(
                                    'flatDiscount',
                                    controller
                                            .discountFlatController.text.isEmpty
                                        ? '0'
                                        : controller
                                            .discountFlatController.text,
                                  );
                                  controller.update();
                                }
                                controller.discountValue = index;
                                controller.update();
                              },
                              useShadow: false,
                            ),
                          ),
                        ),
                      ),
                      Gap(30.h),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 1),
                          height: 50.h,
                          width: 250.w,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            border: Border.all(
                                width: 1, color: const Color(0xffD8DDE3)),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: CupertinoTabBar.CupertinoTabBar(
                            innerHorizontalPadding: 20,
                            outerVerticalPadding: 2,
                            outerHorizontalPadding: 2,
                            borderRadius: BorderRadius.circular(7.r),
                            AppColors.white,
                            AppColors().dynamicThemeColor,
                            [
                              Text(
                                'Simple',
                                style: TextStyles.semiBold(
                                  18.sp,
                                  fontColor:
                                      (controller.productMethodTabbarValue() ==
                                              0)
                                          ? Colors.white
                                          : null,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                'Advance',
                                style: TextStyles.semiBold(
                                  18.sp,
                                  fontColor:
                                      (controller.productMethodTabbarValue() ==
                                              1)
                                          ? Colors.white
                                          : null,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                            controller.productMethodTabbarValue,
                            (int index) async {
                              if (index == 0) {
                                controller.productMethodValue = index;
                                controller.update();
                              } else if (index == 1) {
                                controller.productMethodValue = index;
                                controller.productMethodValue = 1;
                                controller.update();
                                await Get.bottomSheet(
                                    const AdvancedProductBottomsheet(),
                                    isScrollControlled: true);
                                if (controller
                                        .purchasePriceController.text.isEmpty &&
                                    controller
                                        .purchaseTaxController.text.isEmpty &&
                                    controller
                                        .expiryDateController.text.isEmpty &&
                                    controller.photoController.text.isEmpty &&
                                    controller.skuController.text.isEmpty &&
                                    controller.hsnController.text.isEmpty) {
                                  controller.productMethodValue = 0;
                                } else {
                                  controller.productMethodValue = 1;
                                }

                                controller.update();
                              }
                            },
                            useShadow: false,
                          ),

                          // Row(
                          //   children: [
                          //     GestureDetector(
                          //       onTap: () {},
                          //       child: Container(
                          //         width: 115.w,
                          //         alignment: Alignment.center,
                          //         decoration: BoxDecoration(
                          //             color: controller.isSelectedMethod == 0
                          //                 ? AppColors().dynamicThemeColor
                          //                 : null,
                          //             borderRadius:
                          //                 BorderRadius.circular(10.r)),
                          //         child: Text(
                          //           'Simple',
                          //           style: TextStyles.semiBold(
                          //             18.sp,
                          //             fontColor:
                          //                 controller.isSelectedMethod == 0
                          //                     ? AppColors.white
                          //                     : null,
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //     const Spacer(),
                          //     GestureDetector(
                          //       onTap: () async {
                          //         controller.isSelectedMethod = 1;
                          //         controller.update();
                          //         await Get.bottomSheet(
                          //             const AdvancedProductBottomsheet(),
                          //             isScrollControlled: true);
                          //         controller.isSelectedMethod = 0;
                          //         controller.update();
                          //       },
                          //       child: Container(
                          //         width: 115.w,
                          //         alignment: Alignment.center,
                          //         decoration: BoxDecoration(
                          //           color: controller.isSelectedMethod == 1
                          //               ? AppColors().dynamicThemeColor
                          //               : null,
                          //           borderRadius: BorderRadius.circular(10.r),
                          //         ),
                          //         child: Text(
                          //           'Advance',
                          //           style: TextStyles.semiBold(
                          //             18.sp,
                          //             fontColor:
                          //                 controller.isSelectedMethod == 1
                          //                     ? AppColors.white
                          //                     : null,
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        ),
                      )

                      // TabBar(
                      //     controller: controller.tabController,
                      //     labelColor: AppColors().dynamicThemeColor,
                      //     indicatorColor: AppColors().dynamicThemeColor,
                      //     labelPadding: EdgeInsets.only(bottom: 11.sp, top: 5.sp),
                      //     onTap: (value) {
                      //       controller.selectedTab = value;
                      //       controller.update();
                      //     },
                      //     tabs: [
                      //       Row(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           controller.selectedTab == 0
                      //               ? Assets.icons.icPricingSelected.svg()
                      //               : Assets.icons.icPricing.svg(),
                      //           Gap(10.h),
                      //           Text(
                      //             'Pricing',
                      //             style: TextStyles.medium(18.sp,
                      //                 fontColor: controller.selectedTab == 0
                      //                     ? AppColors().dynamicThemeColor
                      //                     : AppColors.grey929da9),
                      //           ),
                      //         ],
                      //       ),
                      //       Row(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           controller.selectedTab == 1
                      //               ? Assets.icons.icCollectionSelected.svg()
                      //               : Assets.icons.icCollection.svg(),
                      //           Gap(10.h),
                      //           Text(
                      //             'Collection',
                      //             style: TextStyles.medium(18.sp,
                      //                 fontColor: controller.selectedTab == 1
                      //                     ? AppColors().dynamicThemeColor
                      //                     : AppColors.grey929da9),
                      //           ),
                      //         ],
                      //       ),
                      //       Row(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           controller.selectedTab == 2
                      //               ? Assets.icons.icProductMoreSelected.svg()
                      //               : Assets.icons.icProductMore.svg(),
                      //           Gap(10.h),
                      //           Text(
                      //             'Other',
                      //             style: TextStyles.medium(18.sp,
                      //                 fontColor: controller.selectedTab == 2
                      //                     ? AppColors().dynamicThemeColor
                      //                     : AppColors.grey929da9),
                      //           ),
                      //         ],
                      //       ),
                      //     ]),
                      // Expanded(
                      //   child: Padding(
                      //     padding: EdgeInsets.symmetric(
                      //         vertical: 15.h, horizontal: 20.w),
                      //     child: TabBarView(
                      //         controller: controller.tabController,
                      //         physics: const NeverScrollableScrollPhysics(),
                      //         children: [
                      //           // Pricing
                      //           ListView(
                      //             controller: controller.scrollController,
                      //             children: [
                      //               // Selling prices
                      //               Gap(20.sp),
                      //               Text(
                      //                 'Selling Price',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               Row(
                      //                 children: [
                      //                   Expanded(
                      //                     child: CommonTextField(
                      //                       // height: 60.h,
                      //                       hintText: 'Selling Price',
                      //                       controller:
                      //                           controller.sellingPriceController,
                      //                       inputFormatters: [
                      //                         FilteringTextInputFormatter.allow(
                      //                             RegExp(r'^\d*\.?\d*')),
                      //                       ],
                      //                       keyboardType: const TextInputType
                      //                           .numberWithOptions(
                      //                         signed: true,
                      //                         decimal: true,
                      //                       ),
                      //                       onChanged: (val) {
                      //                         controller
                      //                             .calculateProductFinalAmount();
                      //                         // controller.onChnagedVal();
                      //                         controller.calculatebasePrice(
                      //                             TaxWith.withTax);
                      //                       },
                      //                       radius: BorderRadius.horizontal(
                      //                           left: Radius.circular(10.r)),
                      //                       validator: (val) => controller
                      //                           .validator(val, 'Selling Price'),
                      //                       focusedErrorBorderSide:
                      //                           const BorderSide(
                      //                               color: AppColors.red),
                      //                       errorBorderSide: const BorderSide(
                      //                           color: AppColors.red),
                      //                       suffixIcon: Padding(
                      //                         padding: const EdgeInsets.only(
                      //                             right: 6, top: 2, bottom: 2),
                      //                         child: DropdownButtonHideUnderline(
                      //                           child: DropdownButton2<TaxWith>(
                      //                             style: TextStyles.medium(14.sp,
                      //                                 fontColor: AppColors.black),
                      //                             isExpanded: true,
                      //                             hint: Text(
                      //                               controller
                      //                                   .sellingPriceTaxStatus
                      //                                   .name,
                      //                               style: TextStyles.medium(
                      //                                   14.sp,
                      //                                   fontColor:
                      //                                       AppColors.black),
                      //                             ),
                      //                             items: controller
                      //                                 .taxWithWithoutList
                      //                                 .map((TaxWith item) =>
                      //                                     DropdownMenuItem<
                      //                                         TaxWith>(
                      //                                       value: item,
                      //                                       child: Text(item.name,
                      //                                           style: TextStyles.medium(
                      //                                               15.sp,
                      //                                               fontColor:
                      //                                                   AppColors
                      //                                                       .black)),
                      //                                     ))
                      //                                 .toList(),
                      //                             value: controller
                      //                                 .sellingPriceTaxStatus,
                      //                             onChanged: (value) {
                      //                               controller
                      //                                       .sellingPriceTaxStatus =
                      //                                   value ??
                      //                                       TaxWith.withoutTax;
                      //                               controller
                      //                                   .calculateProductFinalAmount();
                      //                               controller.update();
                      //                             },
                      //                             dropdownStyleData:
                      //                                 DropdownStyleData(
                      //                               maxHeight: 400.h,
                      //                               width: 120.w,
                      //                               decoration: BoxDecoration(
                      //                                 borderRadius:
                      //                                     BorderRadius.circular(
                      //                                         8),
                      //                                 color: AppColors.white,
                      //                                 boxShadow: [
                      //                                   BoxShadow(
                      //                                       color: AppColors.black
                      //                                           .withOpacity(
                      //                                               0.05),
                      //                                       blurRadius: 5.4,
                      //                                       offset: const Offset(
                      //                                           -4, 6),
                      //                                       spreadRadius: 0)
                      //                                 ],
                      //                               ),
                      //                               elevation: 1,
                      //                               useRootNavigator: true,
                      //                               scrollbarTheme:
                      //                                   const ScrollbarThemeData(
                      //                                       radius:
                      //                                           Radius.circular(
                      //                                               40)),
                      //                             ),
                      //                             buttonStyleData:
                      //                                 ButtonStyleData(
                      //                               height: 60.h,
                      //                               width: 120.w,
                      //                               padding:
                      //                                   const EdgeInsets.only(
                      //                                       left: 7, right: 9),
                      //                               decoration: BoxDecoration(
                      //                                   color: AppColors.f9f9f9,
                      //                                   borderRadius:
                      //                                       BorderRadius.only(
                      //                                           topRight: Radius
                      //                                               .circular(
                      //                                                   10.r),
                      //                                           bottomRight: Radius
                      //                                               .circular(
                      //                                                   10.r))),
                      //                             ),
                      //                             iconStyleData: IconStyleData(
                      //                                 icon: SizedBox(
                      //                                     height: 15,
                      //                                     width: 15,
                      //                                     child: Center(
                      //                                       child: Assets
                      //                                           .icons.downMenu
                      //                                           .svg(
                      //                                               height: 16.h,
                      //                                               width: 16.w,
                      //                                               colorFilter:
                      //                                                   const ColorFilter
                      //                                                       .mode(
                      //                                                 AppColors
                      //                                                     .blueShade2nd,
                      //                                                 BlendMode
                      //                                                     .srcIn,
                      //                                               )),
                      //                                     ))),
                      //                             menuItemStyleData:
                      //                                 MenuItemStyleData(
                      //                                     height: 40.h),
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //               // Selling Tax rate in percentage
                      //               if (controller.sellingPriceTaxStatus ==
                      //                   TaxWith.withTax)
                      //                 Column(
                      //                   crossAxisAlignment:
                      //                       CrossAxisAlignment.start,
                      //                   children: [
                      //                     Gap(20.sp),
                      //                     Text(
                      //                       'Tax Rate in Percentage (Selling)',
                      //                       style: TextStyles.semiBold(16.sp),
                      //                     ),
                      //                     Gap(12.sp),
                      //                     CommonTextField(
                      //                       hintText: 'Select Tax',
                      //                       controller:
                      //                           controller.sellingTaxController,
                      //                       keyboardType: TextInputType.name,
                      //                       readOnly: true,
                      //                       onTap: controller.selectTax,
                      //                       suffixIcon: SizedBox(
                      //                           height: 15,
                      //                           width: 15,
                      //                           child: Center(
                      //                             child: Assets.icons.downMenu
                      //                                 .svg(
                      //                                     width: 16.w,
                      //                                     height: 16.h,
                      //                                     colorFilter:
                      //                                         const ColorFilter
                      //                                             .mode(
                      //                                       AppColors
                      //                                           .blueShade2nd,
                      //                                       BlendMode.srcIn,
                      //                                     )),
                      //                           )),
                      //                       validator: (val) => controller
                      //                           .validator(val, 'Selling Tax'),
                      //                       errorBorderSide: const BorderSide(
                      //                           color: AppColors.red),
                      //                       focusedErrorBorderSide:
                      //                           const BorderSide(
                      //                               color: AppColors.red),
                      //                     ),
                      //                   ],
                      //                 ),

                      //               Visibility(
                      //                 visible: !controller.isPurchasePriceShow,
                      //                 child: Align(
                      //                   alignment: Alignment.centerRight,
                      //                   child: TextButton(
                      //                       onPressed: () {
                      //                         controller.isPurchasePriceShow =
                      //                             true;
                      //                         controller.update();
                      //                       },
                      //                       child: Row(
                      //                         mainAxisAlignment:
                      //                             MainAxisAlignment.end,
                      //                         mainAxisSize: MainAxisSize.min,
                      //                         children: [
                      //                           Icon(
                      //                             Icons.add,
                      //                             color: AppColors().dynamicThemeColor,
                      //                             size: 22.sp,
                      //                           ),
                      //                           Text(
                      //                             'Add a Purchase Price',
                      //                             style: TextStyles.medium(15.sp,
                      //                                 fontColor: AppColors().dynamicThemeColor),
                      //                           ),
                      //                         ],
                      //                       )),
                      //                 ),
                      //               ),
                      //               // Purchase price
                      //               Visibility(
                      //                 visible: controller.isPurchasePriceShow,
                      //                 child: Column(
                      //                   children: [
                      //                     Gap(20.sp),
                      //                     Row(
                      //                       children: [
                      //                         Text(
                      //                           'Purchase Price',
                      //                           style: TextStyles.semiBold(16.sp),
                      //                         ),
                      //                         Gap(3.sp),
                      //                         JustTheTooltip(
                      //                             triggerMode:
                      //                                 TooltipTriggerMode.tap,
                      //                             shadow: BoxShadow(
                      //                               color: AppColors.grey929da9
                      //                                   .withOpacity(0.5),
                      //                               spreadRadius: 2,
                      //                               blurRadius: 2,
                      //                             ),
                      //                             preferredDirection:
                      //                                 AxisDirection.up,
                      //                             backgroundColor:
                      //                                 AppColors.white,
                      //                             borderRadius:
                      //                                 BorderRadius.circular(10),
                      //                             margin:
                      //                                 const EdgeInsets.symmetric(
                      //                                     horizontal: 50),
                      //                             content: Padding(
                      //                               padding:
                      //                                   const EdgeInsets.all(10),
                      //                               child: Text(
                      //                                 'Purchase price will not reflect in the invoice, It is there only to keep a track record of items cost to the vendor.',
                      //                                 style: TextStyles.semiBold(
                      //                                     12,
                      //                                     fontColor: AppColors
                      //                                         .grey929da9),
                      //                                 textAlign: TextAlign.center,
                      //                               ),
                      //                             ),
                      //                             child: Assets.icons.info.svg())
                      //                       ],
                      //                     ),
                      //                     Gap(12.sp),
                      //                     Row(
                      //                       children: [
                      //                         Expanded(
                      //                           child: CommonTextField(
                      //                             hintText:
                      //                                 'Purchase Price from supplier',
                      //                             controller: controller
                      //                                 .purchasePriceController,
                      //                             inputFormatters: [
                      //                               FilteringTextInputFormatter
                      //                                   .allow(RegExp(
                      //                                       r'^\d*\.?\d*')),
                      //                             ],
                      //                             validator: (val) {
                      //                               if (val!.isNotEmpty &&
                      //                                   double.parse(val) == 0) {
                      //                                 return 'Price can\'t be 0';
                      //                               }
                      //                               return Future.error(e);
                      //                             },
                      //                             errorBorderSide:
                      //                                 const BorderSide(
                      //                                     color: AppColors.red),
                      //                             focusedErrorBorderSide:
                      //                                 const BorderSide(
                      //                                     color: AppColors.red),
                      //                             keyboardType:
                      //                                 const TextInputType
                      //                                     .numberWithOptions(
                      //                               signed: true,
                      //                               decimal: true,
                      //                             ),
                      //                             onChanged: (val) {
                      //                               // controller.onChnagedVal();
                      //                               controller
                      //                                   .calculatePurchaseBasePrice(
                      //                                       controller
                      //                                           .purchasePriceTaxStatus);
                      //                             },
                      //                             radius: BorderRadius.horizontal(
                      //                                 left:
                      //                                     Radius.circular(10.r)),
                      //                             suffixIcon: Padding(
                      //                               padding:
                      //                                   const EdgeInsets.only(
                      //                                       right: 6,
                      //                                       top: 2,
                      //                                       bottom: 2),
                      //                               child:
                      //                                   DropdownButtonHideUnderline(
                      //                                 child: DropdownButton2<
                      //                                     TaxWith>(
                      //                                   style: TextStyles.medium(
                      //                                       14.sp,
                      //                                       fontColor:
                      //                                           AppColors.black),
                      //                                   isExpanded: true,
                      //                                   hint: Text(
                      //                                     controller
                      //                                         .purchasePriceTaxStatus
                      //                                         .name,
                      //                                     style:
                      //                                         TextStyles.medium(
                      //                                             14.sp,
                      //                                             fontColor:
                      //                                                 AppColors
                      //                                                     .black),
                      //                                   ),
                      //                                   items: controller
                      //                                       .taxWithWithoutList
                      //                                       .map((TaxWith item) =>
                      //                                           DropdownMenuItem<
                      //                                               TaxWith>(
                      //                                             value: item,
                      //                                             child: Text(
                      //                                                 item.name,
                      //                                                 style: TextStyles.medium(
                      //                                                     15.sp,
                      //                                                     fontColor:
                      //                                                         AppColors.black)),
                      //                                           ))
                      //                                       .toList(),
                      //                                   value: controller
                      //                                       .purchasePriceTaxStatus,
                      //                                   onChanged: (value) {
                      //                                     controller
                      //                                             .purchasePriceTaxStatus =
                      //                                         value ??
                      //                                             TaxWith
                      //                                                 .withoutTax;
                      //                                     controller
                      //                                         .calculatePurchaseBasePrice(
                      //                                             controller
                      //                                                 .purchasePriceTaxStatus);
                      //                                     controller.update();
                      //                                   },
                      //                                   dropdownStyleData:
                      //                                       DropdownStyleData(
                      //                                     maxHeight: 400.h,
                      //                                     width: 120.w,
                      //                                     decoration: BoxDecoration(
                      //                                         borderRadius:
                      //                                             BorderRadius
                      //                                                 .circular(
                      //                                                     8),
                      //                                         color:
                      //                                             AppColors.white,
                      //                                         boxShadow: [
                      //                                           BoxShadow(
                      //                                               color: AppColors
                      //                                                   .black
                      //                                                   .withOpacity(
                      //                                                       0.05),
                      //                                               blurRadius:
                      //                                                   5.4,
                      //                                               offset:
                      //                                                   const Offset(
                      //                                                       -4,
                      //                                                       6),
                      //                                               spreadRadius:
                      //                                                   0)
                      //                                         ]),
                      //                                     elevation: 1,
                      //                                     useRootNavigator: true,
                      //                                     scrollbarTheme:
                      //                                         const ScrollbarThemeData(
                      //                                             radius: Radius
                      //                                                 .circular(
                      //                                                     40)),
                      //                                   ),
                      //                                   buttonStyleData: ButtonStyleData(
                      //                                       height: 60.h,
                      //                                       width: 120.w,
                      //                                       padding:
                      //                                           const EdgeInsets
                      //                                               .only(
                      //                                               left: 7,
                      //                                               right: 10),
                      //                                       decoration: BoxDecoration(
                      //                                           color: AppColors
                      //                                               .f9f9f9,
                      //                                           borderRadius: BorderRadius.only(
                      //                                               topRight: Radius
                      //                                                   .circular(
                      //                                                       10.r),
                      //                                               bottomRight: Radius
                      //                                                   .circular(
                      //                                                       10.r)))),
                      //                                   iconStyleData:
                      //                                       IconStyleData(
                      //                                           icon: SizedBox(
                      //                                               height: 15,
                      //                                               width: 15,
                      //                                               child: Center(
                      //                                                 child: Assets
                      //                                                     .icons
                      //                                                     .downMenu
                      //                                                     .svg(
                      //                                                         height:
                      //                                                             16.h,
                      //                                                         width: 16.w,
                      //                                                         colorFilter: const ColorFilter.mode(
                      //                                                           AppColors.blueShade2nd,
                      //                                                           BlendMode.srcIn,
                      //                                                         )),
                      //                                               ))),
                      //                                   menuItemStyleData:
                      //                                       MenuItemStyleData(
                      //                                           height: 40.h),
                      //                                 ),
                      //                               ),
                      //                             ),
                      //                           ),
                      //                         ),
                      //                       ],
                      //                     ),
                      //                     Gap(20.sp),
                      //                   ],
                      //                 ),
                      //               ),
                      //               // Purchase Tax rate in percentage
                      //               if (controller.purchasePriceTaxStatus ==
                      //                   TaxWith.withTax)
                      //                 Column(
                      //                   crossAxisAlignment:
                      //                       CrossAxisAlignment.start,
                      //                   children: [
                      //                     Text(
                      //                       'Tax Rate in Percentage (Purchase)',
                      //                       style: TextStyles.semiBold(16.sp),
                      //                     ),
                      //                     Gap(12.sp),
                      //                     CommonTextField(
                      //                       hintText: 'Select Tax',
                      //                       controller:
                      //                           controller.purchaseTaxController,
                      //                       keyboardType: TextInputType.name,
                      //                       onChanged: (val) {
                      //                         // controller.onChnagedVal();
                      //                       },
                      //                       readOnly: true,
                      //                       onTap: controller.selectPurchaseTax,
                      //                       suffixIcon: SizedBox(
                      //                           height: 15,
                      //                           width: 15,
                      //                           child: Center(
                      //                             child: Assets.icons.downMenu
                      //                                 .svg(
                      //                                     width: 16.w,
                      //                                     height: 16.h,
                      //                                     colorFilter:
                      //                                         const ColorFilter
                      //                                             .mode(
                      //                                       AppColors
                      //                                           .blueShade2nd,
                      //                                       BlendMode.srcIn,
                      //                                     )),
                      //                           )),
                      //                       validator: (val) => controller
                      //                           .validator(val, 'Purchase Tax'),
                      //                       errorBorderSide: const BorderSide(
                      //                           color: AppColors.red),
                      //                       focusedErrorBorderSide:
                      //                           const BorderSide(
                      //                               color: AppColors.red),
                      //                     ),
                      //                     Gap(20.sp),
                      //                   ],
                      //                 ),
                      //               // Product Quantity
                      //               Text(
                      //                 'Product Quantity',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               CommonTextField(
                      //                 hintText: 'Product Quantity',
                      //                 controller:
                      //                     controller.productQuantityController,
                      //                 readOnly: true,
                      //                 onTap: controller.data != null
                      //                     ? () {
                      //                         appController.closeKeyboard();
                      //                         Get.to(() => CreateBatchView(
                      //                               product: controller.data,
                      //                               isUpdate: false,
                      //                               fromSelection: true,
                      //                               val: 0,
                      //                               page: 'Product',
                      //                             ));
                      //                       }
                      //                     : controller.onPressedProductQuantity,
                      //                 onChanged: (val) {
                      //                   controller.calculateProductFinalAmount();
                      //                   // controller.onChnagedVal();
                      //                 },
                      //                 keyboardType: TextInputType.number,
                      //                 validator: (val) =>
                      //                     controller.validator(val, 'Quantity'),
                      //                 focusedErrorBorderSide:
                      //                     const BorderSide(color: AppColors.red),
                      //                 errorBorderSide:
                      //                     const BorderSide(color: AppColors.red),
                      //               ),
                      //               Gap(20.sp),
                      //               Text(
                      //                 'Units',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               CommonTextField(
                      //                 hintText: 'Select Unit',
                      //                 controller:
                      //                     controller.productUnitController,
                      //                 readOnly: true,
                      //                 onTap: controller.onPressedProductUnit,
                      //                 keyboardType: TextInputType.number,
                      //                 focusedErrorBorderSide:
                      //                     const BorderSide(color: AppColors.red),
                      //                 errorBorderSide:
                      //                     const BorderSide(color: AppColors.red),
                      //                 suffixIcon: Padding(
                      //                   padding: const EdgeInsets.all(17),
                      //                   child: SizedBox(
                      //                       height: 15,
                      //                       width: 15,
                      //                       child: Center(
                      //                         child: Assets.icons.downMenu.svg(
                      //                             width: 16.w,
                      //                             height: 16.h,
                      //                             colorFilter:
                      //                                 const ColorFilter.mode(
                      //                               AppColors.blueShade2nd,
                      //                               BlendMode.srcIn,
                      //                             )),
                      //                       )),
                      //                 ),
                      //               ),
                      //               Gap(20.sp),
                      //               Row(
                      //                 children: [
                      //                   Expanded(
                      //                     child: Column(
                      //                       crossAxisAlignment:
                      //                           CrossAxisAlignment.start,
                      //                       mainAxisSize: MainAxisSize.min,
                      //                       children: [
                      //                         Text(
                      //                           'Discount %',
                      //                           style: TextStyles.semiBold(16.sp),
                      //                         ),
                      //                         Gap(12.sp),
                      //                         CommonTextField(
                      //                           hintText:
                      //                               'Discount in percentages',
                      //                           controller: controller
                      //                               .discountPercentageController,
                      //                           inputFormatters: [
                      //                             FilteringTextInputFormatter
                      //                                 .allow(
                      //                                     RegExp(r'^\d*\.?\d*')),
                      //                           ],
                      //                           keyboardType: const TextInputType
                      //                               .numberWithOptions(
                      //                             signed: true,
                      //                             decimal: true,
                      //                           ),
                      //                           maxLines: 1,
                      //                           onChanged: (val) {
                      //                             controller.onChangeDiscount(
                      //                                 'discountPr', val);
                      //                           },
                      //                         ),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                   const Gap(8),
                      //                   Expanded(
                      //                     child: Column(
                      //                       crossAxisAlignment:
                      //                           CrossAxisAlignment.start,
                      //                       mainAxisSize: MainAxisSize.min,
                      //                       children: [
                      //                         Text(
                      //                           'Discount Amount ${appController.currencySymbol}',
                      //                           style: TextStyles.semiBold(16.sp),
                      //                         ),
                      //                         Gap(12.sp),
                      //                         CommonTextField(
                      //                           hintText: 'Flat Discount Amount',
                      //                           controller: controller
                      //                               .discountFlatController,
                      //                           inputFormatters: [
                      //                             FilteringTextInputFormatter
                      //                                 .allow(
                      //                                     RegExp(r'^\d*\.?\d*')),
                      //                           ],
                      //                           maxLines: 1,
                      //                           keyboardType: const TextInputType
                      //                               .numberWithOptions(
                      //                             signed: true,
                      //                             decimal: true,
                      //                           ),
                      //                           onChanged: (val) {
                      //                             if (double.parse(val) >=
                      //                                 double.parse((controller
                      //                                         .sellingPriceController
                      //                                         .text
                      //                                         .isEmpty)
                      //                                     ? '0'
                      //                                     : controller
                      //                                         .sellingPriceController
                      //                                         .text)) {
                      //                               controller
                      //                                   .discountFlatController
                      //                                   .setText((controller
                      //                                           .sellingPriceController
                      //                                           .text
                      //                                           .isEmpty)
                      //                                       ? '0'
                      //                                       : controller
                      //                                           .sellingPriceController
                      //                                           .text);
                      //                               controller.onChangeDiscount(
                      //                                   'flatDiscount',
                      //                                   (controller
                      //                                           .sellingPriceController
                      //                                           .text
                      //                                           .isEmpty)
                      //                                       ? '0'
                      //                                       : controller
                      //                                           .sellingPriceController
                      //                                           .text);
                      //                             } else {
                      //                               controller.onChangeDiscount(
                      //                                   'flatDiscount', val);
                      //                             }
                      //                           },
                      //                         ),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //               Gap(20.sp),
                      //             ],
                      //           ),
                      //           // Collection
                      //           ListView(
                      //             controller: controller.scrollController,
                      //             children: [
                      //               Gap(20.sp),
                      //               Text(
                      //                 'Collection',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               CommonTextField(
                      //                 hintText: 'Select Collection',
                      //                 controller: controller.collectionController,
                      //                 readOnly: true,
                      //                 onTap: () {
                      //                   Get.to(
                      //                     () =>
                      //                         const ProductSelectCollectionPageView(),
                      //                   );
                      //                 },
                      //                 suffixIcon: SizedBox(
                      //                     height: 15,
                      //                     width: 15,
                      //                     child: Center(
                      //                       child: Assets.icons.rightMenu.svg(),
                      //                     )),
                      //               ),
                      //               Gap(10.sp),
                      //               ListView.separated(
                      //                 itemBuilder: (context, index) {
                      //                   return Container(
                      //                       padding: EdgeInsets.symmetric(
                      //                           horizontal: 10.sp,
                      //                           vertical: 2.sp),
                      //                       decoration: BoxDecoration(
                      //                         color: AppColors.f9f9f9,
                      //                         borderRadius:
                      //                             BorderRadius.circular(10.r),
                      //                       ),
                      //                       child: Row(
                      //                         children: [
                      //                           InkWell(
                      //                             onTap: () {
                      //                               controller
                      //                                   .attributesControllerList
                      //                                   .remove(controller
                      //                                           .attributesControllerList[
                      //                                       index]);
                      //                               controller.update();
                      //                             },
                      //                             child: Assets.icons.closeRounded
                      //                                 .svg(height: 20, width: 20),
                      //                           ),
                      //                           Gap(10.w),
                      //                           Expanded(
                      //                             child: CommonTextField(
                      //                               hintText: 'Enter Attribute',
                      //                               controller: controller
                      //                                   .attributesControllerList[
                      //                                       index]
                      //                                   .label,
                      //                               focusNode: controller
                      //                                       .attributeFocusNode[
                      //                                   index],
                      //                             ),
                      //                           ),
                      //                           Expanded(
                      //                               child: CommonTextField(
                      //                             hintText: 'Enter Value',
                      //                             controller: controller
                      //                                 .attributesControllerList[
                      //                                     index]
                      //                                 .value,
                      //                           )),
                      //                         ],
                      //                       ));
                      //                   // Slidable(
                      //                   //   key: const ValueKey(0),
                      //                   //   endActionPane: ActionPane(
                      //                   //     extentRatio: 0.2,
                      //                   //     motion: const BehindMotion(),
                      //                   //     children: [
                      //                   //       InkWell(
                      //                   //         onTap: () => controller
                      //                   //             .onAttributeDeletePressed(index),
                      //                   //         child: Container(
                      //                   //           width: 60,
                      //                   //           decoration: BoxDecoration(
                      //                   //             color: AppColors().dynamicThemeColor,
                      //                   //             borderRadius: BorderRadius.horizontal(
                      //                   //                 right: Radius.circular(10.r)),
                      //                   //           ),
                      //                   //           child: Center(
                      //                   //             child: Container(
                      //                   //               height: 30,
                      //                   //               width: 30,
                      //                   //               decoration: BoxDecoration(
                      //                   //                 color: AppColors.white
                      //                   //                     .withOpacity(.15),
                      //                   //                 shape: BoxShape.circle,
                      //                   //               ),
                      //                   //               child: Center(
                      //                   //                   child:
                      //                   //                       Assets.icons.delete.svg()),
                      //                   //             ),
                      //                   //           ),
                      //                   //         ),
                      //                   //       ),
                      //                   //     ],
                      //                   //   ),

                      //                   //   // The child of the Slidable is what the user sees when the
                      //                   //   // component is not dragged.
                      //                   //   child: ListTile(
                      //                   //     shape: RoundedRectangleBorder(
                      //                   //         borderRadius: BorderRadius.circular(10)),
                      //                   //     tileColor: AppColors.f9f9f9,
                      //                   //     title: Text(
                      //                   //       controller.appliedAttributes[index].label!,
                      //                   //       style: TextStyles.semiBold(16.sp),
                      //                   //     ),
                      //                   //     trailing: Text(
                      //                   //       controller.appliedAttributes[index].value!,
                      //                   //       style: TextStyles.semiBold(16.sp),
                      //                   //     ),
                      //                   //   ),
                      //                   // );
                      //                 },
                      //                 separatorBuilder: (context, index) =>
                      //                     const Gap(10),
                      //                 itemCount: controller
                      //                     .attributesControllerList.length,
                      //                 shrinkWrap: true,
                      //                 physics:
                      //                     const NeverScrollableScrollPhysics(),
                      //               ),
                      //               // Attributes
                      //               Row(
                      //                 mainAxisAlignment: MainAxisAlignment.end,
                      //                 children: [
                      //                   TextButton.icon(
                      //                     onPressed: controller.addAttribute,
                      //                     icon:
                      //                         Assets.icons.add.svg(height: 14.sp),
                      //                     label: Text(
                      //                       'Add Attribute',
                      //                       style: TextStyles.semiBold(
                      //                         16.sp,
                      //                         fontColor: AppColors().dynamicThemeColor,
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //             ],
                      //           ),
                      //           // Other
                      //           ListView(
                      //             controller: controller.scrollController,
                      //             children: [
                      //               // Add Photo
                      //               Gap(20.sp),
                      //               Text(
                      //                 'Add Photo',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               CommonTextField(
                      //                 hintText: 'Attached photo',
                      //                 controller: controller.photoController,
                      //                 readOnly: true,
                      //                 maxLines: 1,
                      //                 onTap: controller.addPhotoClicked,
                      //                 prefixIcon: SizedBox(
                      //                   height: 16,
                      //                   width: 16,
                      //                   child: Center(
                      //                     child: Assets.icons.attachPhoto.svg(),
                      //                   ),
                      //                 ),
                      //                 suffixIcon: (controller
                      //                         .photoController.text.isNotEmpty)
                      //                     ? IconButton(
                      //                         onPressed: () {
                      //                           controller.photoController
                      //                               .clear();
                      //                         },
                      //                         iconSize: 22.sp,
                      //                         icon: const Icon(
                      //                           Icons.cancel,
                      //                           color: AppColors.red,
                      //                         ),
                      //                       )
                      //                     : const SizedBox.shrink(),
                      //               ),
                      //               // Description
                      //               Gap(20.sp),
                      //               Text(
                      //                 'Description',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               CommonTextField(
                      //                 hintText: 'Description',
                      //                 controller:
                      //                     controller.descriptionController,
                      //                 keyboardType: TextInputType.name,
                      //                 onChanged: (val) {
                      //                   // controller.onChnagedVal();
                      //                 },
                      //                 maxLines: 3,
                      //               ),
                      //               Gap(20.sp),
                      //               Text(
                      //                 'SKU',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               CommonTextField(
                      //                 hintText: 'Enter SKU Number',
                      //                 controller: controller.skuController,
                      //                 keyboardType: TextInputType.text,
                      //                 onChanged: (val) {
                      //                   // controller.onChnagedVal();
                      //                 },
                      //               ),
                      //               Gap(20.sp),
                      //               Text(
                      //                 'HSN Code',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               CommonTextField(
                      //                 hintText: 'Select/Enter HSN Code ',
                      //                 controller: controller.hsnController,
                      //                 onChanged: (val) {
                      //                   // controller.onChnagedVal();
                      //                 },
                      //                 keyboardType: TextInputType.number,
                      //               ),
                      //               Gap(20.sp),
                      //               Text(
                      //                 'Track Quantity',
                      //                 style: TextStyles.semiBold(16.sp),
                      //               ),
                      //               Gap(12.sp),
                      //               CommonTextField(
                      //                 hintText: 'Track Quantity',
                      //                 readOnly: true,
                      //                 onTap: () {
                      //                   controller.trackQuantity =
                      //                       !controller.trackQuantity;
                      //                   controller.update();
                      //                 },
                      //                 controller:
                      //                     controller.trackQuantityController,
                      //                 keyboardType: TextInputType.number,
                      //                 suffixIcon: CustomCupertinoSwitch(
                      //                   value: controller.trackQuantity,
                      //                   onChanged: (value) {
                      //                     controller.trackQuantity = value;
                      //                     controller.update();
                      //                   },
                      //                 ),
                      //               ),
                      //             ],
                      //           )
                      //         ]),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
