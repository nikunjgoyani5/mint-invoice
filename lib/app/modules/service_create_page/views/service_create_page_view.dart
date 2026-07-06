// ignore: library_prefixes
import 'package:cupertino_tabbar/cupertino_tabbar.dart' as CupertinoTabBar;

import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/firebase_config.dart';
import '../../../data/models/request/service_collection_response_model.dart';
import '../../../service/money_formatter.dart';
import '../../../service/two_decimal_input_formatter.dart';
import '../../../theme/common_widget/common_app_dialog.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../../../utils/animation_strings.dart';
import '../../../utils/app_image_viewer.dart';
import '../../product_create_page/controllers/product_create_page_controller.dart';
import '../../quick_report/controllers/quick_report_controller.dart';
import '../controllers/service_create_page_controller.dart';
import 'advanced_service_bottomsheet.dart';

part 'add_attribute_bottomsheet_view.dart';
part 'add_new_tax_bottomsheet_view.dart';
part 'gst_sheet.dart';
part 'purchase_price_tax_status_bottomsheet_view.dart';
part 'select_tax_bottomsheet_view.dart';
part 'selling_price_tax_status_bottomsheet_view.dart';
part 'service_select_collection_page_view.dart';

class ServiceCreatePageView extends GetView<ServiceCreatePageController> {
  const ServiceCreatePageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<ServiceCreatePageController>(builder: (controller) {
      return DefaultTabController(
        length: 3,
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: Scaffold(
            appBar: AppBar(
              shape: const Border(
                  bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
              scrolledUnderElevation: 0,
              leading: InkWell(
                onTap: () async {
                  await adService.showInterAds(() {
                    controller.onPressedBack();
                  }, AdsLabel.serviceIntrestitial);
                },
                child: Center(child: Assets.icons.backArrow.svg()),
              ),
              title: Text(
                (controller.data == null) ? 'Create Service' : 'Edit Service',
                style: TextStyles.semiBold(22.sp,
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
                                .createNewService ??
                            youtubePlaceHolderId,
                        subTitleText: 'How to create a new service ?',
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
                  //   text: 'How to create Service in Mint Invoice App?',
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
                              style: TextStyles.semiBold(20.sp,
                                  fontColor: AppColors.white),
                            ),
                            onPressed: () async {
                              if (controller
                                  .productNameController.text.isEmpty) {
                                controller.isNameEntered = false;
                                controller.update();
                              } else {
                                controller.isNameEntered = true;
                                controller.update();
                                if (controller.formKey.currentState!
                                    .validate()) {
                                  if (controller.data != null) {
                                    await adService.showInterAds(() async {
                                      await controller.updateService(pl);
                                    }, AdsLabel.serviceIntrestitial);
                                  } else {
                                    await adService.showInterAds(() async {
                                      controller.createService(pl);
                                    }, AdsLabel.serviceIntrestitial);
                                  }
                                }
                              }
                              /*if (controller.formKey.currentState!.validate()) {
                                if (controller.data != null) {
                                  controller.updateService(pl);
                                } else {
                                  controller.createService(pl);
                                }
                              }*/
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            body: SingleChildScrollView(
              child: Form(
                key: controller.formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Gap(10.h),
                          Text(
                            'Service Name',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          Container(
                            decoration: BoxDecoration(
                                color: AppColors.white,
                                border: Border.all(
                                  width: 1,
                                  color: (controller.isNameEntered)
                                      ? const Color(0xffD8DDE3)
                                      : AppColors.red,
                                ),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(8.r),
                                )),
                            child: Column(
                              children: [
                                const SizedBox(
                                  height: 5,
                                ),
                                CommonTextField(
                                  maxLines: 1,
                                  hintText: 'Name',
                                  borderColor: AppColors.transparent,
                                  controller: controller.productNameController,
                                  keyboardType: TextInputType.name,
                                  focusNode: controller.serviceNameFocusNode,
                                  /*validator: (val) =>
                                      controller.validator(val, 'Service Name'),*/
                                  errorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  focusedErrorBorderSide:
                                      const BorderSide(color: AppColors.red),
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
                                  '   Service Name is Required',
                                  style: TextStyles.medium(
                                    16.sp,
                                    fontColor: AppColors.red,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                      Gap(20.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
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
                                  maxLines: 1,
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
                                  maxLines: 1,
                                  hintText: 'Select Tax',
                                  controller: controller.selectTaxController,
                                  keyboardType: TextInputType.name,
                                  readOnly: true,
                                  onTap: controller.selectTax,
                                  suffixIcon: SizedBox(
                                      height: 15,
                                      width: 15,
                                      child: Center(
                                        child: Assets.icons.dropdown2.svg(
                                            width: 10.w,
                                            height: 10.h,
                                            colorFilter: const ColorFilter.mode(
                                              AppColors.grey929da9,
                                              BlendMode.srcIn,
                                            )),
                                      )),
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
                                controller.update();
                                await Get.bottomSheet(
                                    const AdvancedServiceBottomsheet(),
                                    isScrollControlled: true);
                                controller.productMethodValue = 0;
                                controller.update();
                              }
                            },
                            useShadow: false,
                          ),
                        ),
                      ),
                      // TabBar(
                      //     physics: const NeverScrollableScrollPhysics(),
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
                      //           const Text('Pricing'),
                      //         ],
                      //       ),
                      //       Row(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           controller.selectedTab == 1
                      //               ? Assets.icons.icCollectionSelected.svg()
                      //               : Assets.icons.icCollection.svg(),
                      //           Gap(10.h),
                      //           const Text('Collection'),
                      //         ],
                      //       ),
                      //       Row(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           controller.selectedTab == 2
                      //               ? Assets.icons.icProductMoreSelected.svg()
                      //               : Assets.icons.icProductMore.svg(),
                      //           Gap(10.h),
                      //           const Text('Other'),
                      //         ],
                      //       ),
                      //     ]),
                      // Gap(20.h),
                      // Expanded(
                      //     child: Padding(
                      //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //   child: TabBarView(
                      //     physics: const NeverScrollableScrollPhysics(),
                      //     children: [
                      //       // Pricing
                      //       ListView(
                      //         controller: controller.scrollController,
                      //         children: [
                      //           Gap(20.h),
                      //           // Selling price
                      //           Text(
                      //             'Selling Price',
                      //             style: TextStyles.semiBold(16.sp),
                      //           ),
                      //           Gap(12.h),
                      //           Row(
                      //             children: [
                      //               Expanded(
                      //                 child: CommonTextField(
                      //                   hintText: 'Selling Price',
                      //                   inputFormatters: [
                      //                     FilteringTextInputFormatter.allow(
                      //                         RegExp(r'^\d*\.?\d*')),
                      //                   ],
                      //                   keyboardType:
                      //                       const TextInputType.numberWithOptions(
                      //                     signed: true,
                      //                     decimal: true,
                      //                   ),
                      //                   controller:
                      //                       controller.sellingPriceController,
                      //                   onChanged: (val) {
                      //                     controller.calculateProductFinalAmount();
                      //                     controller
                      //                         .calculatebasePrice(TaxWith.withTax);
                      //                   },
                      //                   radius: BorderRadius.horizontal(
                      //                       left: Radius.circular(10.r)),
                      //                   validator: (val) => controller.validator(
                      //                       val, 'Selling Price'),
                      //                   focusedErrorBorderSide:
                      //                       const BorderSide(color: AppColors.red),
                      //                   errorBorderSide:
                      //                       const BorderSide(color: AppColors.red),
                      //                   suffixIcon: Padding(
                      //                     padding: const EdgeInsets.only(
                      //                         right: 6, top: 2, bottom: 2),
                      //                     child: DropdownButtonHideUnderline(
                      //                       child: DropdownButton2<Tax>(
                      //                         style: TextStyles.medium(14.sp,
                      //                             fontColor: AppColors.black),
                      //                         isExpanded: true,
                      //                         hint: Text(
                      //                           controller
                      //                               .sellingPriceTaxStatus.name,
                      //                           style: TextStyles.medium(14.sp,
                      //                               fontColor: AppColors.black),
                      //                         ),
                      //                         items: controller.taxWithWithoutList
                      //                             .map((Tax item) =>
                      //                                 DropdownMenuItem<Tax>(
                      //                                   value: item,
                      //                                   child: Text(item.name,
                      //                                       style: TextStyles.medium(
                      //                                           15.sp,
                      //                                           fontColor: AppColors
                      //                                               .black)),
                      //                                 ))
                      //                             .toList(),
                      //                         value:
                      //                             controller.sellingPriceTaxStatus,
                      //                         onChanged: (value) {
                      //                           controller.sellingPriceTaxStatus =
                      //                               value ?? Tax.withoutTax;
                      //                           controller
                      //                               .calculateProductFinalAmount();
                      //                           controller.update();
                      //                         },
                      //                         dropdownStyleData: DropdownStyleData(
                      //                           maxHeight: 400.h,
                      //                           width: 120.w,
                      //                           decoration: BoxDecoration(
                      //                             borderRadius:
                      //                                 BorderRadius.circular(8),
                      //                             color: AppColors.white,
                      //                             boxShadow: [
                      //                               BoxShadow(
                      //                                   color: AppColors.black
                      //                                       .withOpacity(0.05),
                      //                                   blurRadius: 5.4,
                      //                                   offset: const Offset(-4, 6),
                      //                                   spreadRadius: 0)
                      //                             ],
                      //                           ),
                      //                           elevation: 1,
                      //                           useRootNavigator: true,
                      //                           scrollbarTheme:
                      //                               const ScrollbarThemeData(
                      //                                   radius:
                      //                                       Radius.circular(40)),
                      //                         ),
                      //                         buttonStyleData: ButtonStyleData(
                      //                           height: 60.h,
                      //                           width: 120.w,
                      //                           padding: const EdgeInsets.only(
                      //                               left: 7, right: 9),
                      //                           decoration: BoxDecoration(
                      //                               color: AppColors.f9f9f9,
                      //                               borderRadius: BorderRadius.only(
                      //                                   topRight:
                      //                                       Radius.circular(10.r),
                      //                                   bottomRight:
                      //                                       Radius.circular(10.r))),
                      //                         ),
                      //                         iconStyleData: IconStyleData(
                      //                             icon: SizedBox(
                      //                                 height: 15,
                      //                                 width: 15,
                      //                                 child: Center(
                      //                                   child: Assets.icons.downMenu
                      //                                       .svg(
                      //                                           height: 16.h,
                      //                                           width: 16.w,
                      //                                           colorFilter:
                      //                                               const ColorFilter
                      //                                                   .mode(
                      //                                             AppColors
                      //                                                 .blueShade2nd,
                      //                                             BlendMode.srcIn,
                      //                                           )),
                      //                                 ))),
                      //                         menuItemStyleData:
                      //                             MenuItemStyleData(height: 40.h),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //           Gap(5.h),
                      //           if (controller.sellingPriceTaxStatus == Tax.withTax)
                      //             Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Gap(20.h),
                      //                 Text(
                      //                   'Tax Rate in Percentage (Selling)',
                      //                   style: TextStyles.semiBold(16.sp),
                      //                 ),
                      //                 Gap(12.h),
                      //                 CommonTextField(
                      //                   hintText: 'Select Tax',
                      //                   controller: controller.selectTaxController,
                      //                   keyboardType: TextInputType.name,
                      //                   readOnly: true,
                      //                   onTap: controller.selectTax,
                      //                   suffixIcon: SizedBox(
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
                      //                   validator: (val) => controller.validator(
                      //                       val, 'Selling Tax'),
                      //                   errorBorderSide:
                      //                       const BorderSide(color: AppColors.red),
                      //                   focusedErrorBorderSide:
                      //                       const BorderSide(color: AppColors.red),
                      //                 ),
                      //               ],
                      //             ),
                      //           // Add Purchase price Button
                      //           Visibility(
                      //             visible: !controller.isPurchasePriceShow,
                      //             child: Align(
                      //               alignment: Alignment.centerRight,
                      //               child: TextButton(
                      //                   onPressed: () {
                      //                     controller.isPurchasePriceShow = true;
                      //                     controller.update();
                      //                   },
                      //                   child: Row(
                      //                     mainAxisAlignment: MainAxisAlignment.end,
                      //                     mainAxisSize: MainAxisSize.min,
                      //                     children: [
                      //                       Icon(
                      //                         Icons.add,
                      //                         color: AppColors().dynamicThemeColor,
                      //                         size: 22.sp,
                      //                       ),
                      //                       Text(
                      //                         'Add Purchase Price',
                      //                         style: TextStyles.medium(16.sp,
                      //                             fontColor: AppColors().dynamicThemeColor),
                      //                       ),
                      //                     ],
                      //                   )),
                      //             ),
                      //           ),
                      //           // Purchase price
                      //           Visibility(
                      //             visible: controller.isPurchasePriceShow,
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Gap(20.h),
                      //                 Text(
                      //                   'Purchase Price',
                      //                   style: TextStyles.semiBold(16.sp),
                      //                 ),
                      //                 Gap(10.h),
                      //                 Row(
                      //                   children: [
                      //                     Expanded(
                      //                       child: CommonTextField(
                      //                         hintText:
                      //                             'Purchase Price from supplier',
                      //                         controller: controller
                      //                             .purchasePriceController,
                      //                         inputFormatters: [
                      //                           FilteringTextInputFormatter.allow(
                      //                               RegExp(r'^\d*\.?\d*')),
                      //                         ],
                      //                         keyboardType: const TextInputType
                      //                             .numberWithOptions(
                      //                           signed: true,
                      //                           decimal: true,
                      //                         ),
                      //                         onChanged: (val) {
                      //                           controller
                      //                               .calculatePurchaseBasePrice(
                      //                                   TaxWith.withTax);
                      //                         },
                      //                         validator: (val) {
                      //                           if (val!.isNotEmpty &&
                      //                               double.parse(val) == 0) {
                      //                             return 'Price can\'t be 0';
                      //                           }
                      //                           return Future.error(e);
                      //                         },
                      //                         errorBorderSide: const BorderSide(
                      //                             color: AppColors.red),
                      //                         focusedErrorBorderSide:
                      //                             const BorderSide(
                      //                                 color: AppColors.red),
                      //                         radius: BorderRadius.horizontal(
                      //                             left: Radius.circular(10.r)),
                      //                         suffixIcon: Padding(
                      //                           padding: const EdgeInsets.only(
                      //                               right: 2, top: 2, bottom: 2),
                      //                           child: DropdownButtonHideUnderline(
                      //                             child: DropdownButton2<Tax>(
                      //                               style: TextStyles.medium(14.sp,
                      //                                   fontColor: AppColors.black),
                      //                               isExpanded: true,
                      //                               hint: Text(
                      //                                 controller
                      //                                     .sellingPriceTaxStatus
                      //                                     .name,
                      //                                 style: TextStyles.medium(
                      //                                     14.sp,
                      //                                     fontColor:
                      //                                         AppColors.black),
                      //                               ),
                      //                               items: controller
                      //                                   .taxWithWithoutList
                      //                                   .map((Tax item) =>
                      //                                       DropdownMenuItem<Tax>(
                      //                                         value: item,
                      //                                         child: Text(item.name,
                      //                                             style: TextStyles.medium(
                      //                                                 15.sp,
                      //                                                 fontColor:
                      //                                                     AppColors
                      //                                                         .black)),
                      //                                       ))
                      //                                   .toList(),
                      //                               value: controller
                      //                                   .purchasePriceTaxStatus,
                      //                               onChanged: (value) {
                      //                                 controller
                      //                                         .purchasePriceTaxStatus =
                      //                                     value ?? Tax.withoutTax;
                      //                                 controller.update();
                      //                               },
                      //                               dropdownStyleData:
                      //                                   DropdownStyleData(
                      //                                 maxHeight: 400.h,
                      //                                 width: 120.w,
                      //                                 decoration: BoxDecoration(
                      //                                   borderRadius:
                      //                                       BorderRadius.circular(
                      //                                           8),
                      //                                   color: AppColors.white,
                      //                                   boxShadow: [
                      //                                     BoxShadow(
                      //                                         color: AppColors.black
                      //                                             .withOpacity(
                      //                                                 0.05),
                      //                                         blurRadius: 5.4,
                      //                                         offset: const Offset(
                      //                                             -4, 6),
                      //                                         spreadRadius: 0)
                      //                                   ],
                      //                                 ),
                      //                                 elevation: 1,
                      //                                 useRootNavigator: true,
                      //                                 scrollbarTheme:
                      //                                     const ScrollbarThemeData(
                      //                                         radius:
                      //                                             Radius.circular(
                      //                                                 40)),
                      //                               ),
                      //                               buttonStyleData:
                      //                                   ButtonStyleData(
                      //                                 height: 60.h,
                      //                                 width: 120.w,
                      //                                 padding:
                      //                                     const EdgeInsets.only(
                      //                                         left: 7, right: 10),
                      //                                 decoration: BoxDecoration(
                      //                                     color: AppColors.f9f9f9,
                      //                                     borderRadius:
                      //                                         BorderRadius.only(
                      //                                             topRight: Radius
                      //                                                 .circular(
                      //                                                     10.r),
                      //                                             bottomRight: Radius
                      //                                                 .circular(
                      //                                                     10.r))),
                      //                               ),
                      //                               iconStyleData: IconStyleData(
                      //                                   icon: SizedBox(
                      //                                       height: 15,
                      //                                       width: 15,
                      //                                       child: Center(
                      //                                         child: Assets
                      //                                             .icons.downMenu
                      //                                             .svg(
                      //                                                 height: 16.h,
                      //                                                 width: 16.w,
                      //                                                 colorFilter:
                      //                                                     const ColorFilter
                      //                                                         .mode(
                      //                                                   AppColors
                      //                                                       .blueShade2nd,
                      //                                                   BlendMode
                      //                                                       .srcIn,
                      //                                                 )),
                      //                                       ))),
                      //                               menuItemStyleData:
                      //                                   MenuItemStyleData(
                      //                                       height: 40.h),
                      //                             ),
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ],
                      //                 ),
                      //                 Gap(20.h),
                      //               ],
                      //             ),
                      //           ),
                      //           if (controller.purchasePriceTaxStatus ==
                      //               Tax.withTax)
                      //             Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Text(
                      //                   'Tax Rate in Percentage (Purchase)',
                      //                   style: TextStyles.semiBold(16.sp),
                      //                 ),
                      //                 Gap(12.h),
                      //                 CommonTextField(
                      //                   hintText: 'Select Tax',
                      //                   controller:
                      //                       controller.purchaseTaxController,
                      //                   keyboardType: TextInputType.name,
                      //                   readOnly: true,
                      //                   onTap: controller.selectPurchaseTax,
                      //                   suffixIcon: SizedBox(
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
                      //                   validator: (val) => controller.validator(
                      //                       val, 'Purchase Tax'),
                      //                   errorBorderSide:
                      //                       const BorderSide(color: AppColors.red),
                      //                   focusedErrorBorderSide:
                      //                       const BorderSide(color: AppColors.red),
                      //                 ),
                      //                 Gap(20.h),
                      //               ],
                      //             ),
                      //           // Quantity
                      //           Text(
                      //             'Quantity',
                      //             style: TextStyles.semiBold(16.sp),
                      //           ),
                      //           Gap(12.h),
                      //           CommonTextField(
                      //             hintText: 'Quantity',
                      //             controller: controller.productQuantityController,
                      //             inputFormatters: [
                      //               FilteringTextInputFormatter.allow(
                      //                   RegExp(r'[0-9]')),
                      //             ],
                      //             keyboardType:
                      //                 const TextInputType.numberWithOptions(
                      //               signed: true,
                      //               decimal: true,
                      //             ),
                      //             validator: (val) =>
                      //                 controller.validator(val, 'Quantity'),
                      //             focusedErrorBorderSide:
                      //                 const BorderSide(color: AppColors.red),
                      //             errorBorderSide:
                      //                 const BorderSide(color: AppColors.red),
                      //           ),
                      //           Gap(20.h),
                      //           // Discount
                      //           Row(
                      //             children: [
                      //               Expanded(
                      //                 child: Column(
                      //                   crossAxisAlignment:
                      //                       CrossAxisAlignment.start,
                      //                   mainAxisSize: MainAxisSize.min,
                      //                   children: [
                      //                     Text(
                      //                       'Discount %',
                      //                       style: TextStyles.semiBold(16.sp),
                      //                     ),
                      //                     Gap(12.sp),
                      //                     CommonTextField(
                      //                       hintText: 'Discount in percentages',
                      //                       controller: controller
                      //                           .discountPercentageController,
                      //                       inputFormatters: [
                      //                         FilteringTextInputFormatter.allow(
                      //                             RegExp(r'^\d*\.?\d*')),
                      //                       ],
                      //                       keyboardType: const TextInputType
                      //                           .numberWithOptions(
                      //                         signed: true,
                      //                         decimal: true,
                      //                       ),
                      //                       maxLines: 1,
                      //                       onChanged: (val) {
                      //                         controller.onChangeDiscount(
                      //                             'discount', val);
                      //                       },
                      //                     ),
                      //                   ],
                      //                 ),
                      //               ),
                      //               Gap(8.w),
                      //               Expanded(
                      //                 child: Column(
                      //                   crossAxisAlignment:
                      //                       CrossAxisAlignment.start,
                      //                   mainAxisSize: MainAxisSize.min,
                      //                   children: [
                      //                     Text(
                      //                       'Discount Amount ${appController.currencySymbol}',
                      //                       style: TextStyles.semiBold(16.sp),
                      //                     ),
                      //                     Gap(12.sp),
                      //                     CommonTextField(
                      //                       hintText: 'Flat Discount Amount',
                      //                       controller:
                      //                           controller.discountFlatController,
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
                      //                         if (double.parse(val) >=
                      //                             double.parse((controller
                      //                                     .sellingPriceController
                      //                                     .text
                      //                                     .isEmpty)
                      //                                 ? '0'
                      //                                 : controller
                      //                                     .sellingPriceController
                      //                                     .text)) {
                      //                           controller.discountFlatController
                      //                               .setText((controller
                      //                                       .sellingPriceController
                      //                                       .text
                      //                                       .isEmpty)
                      //                                   ? '0'
                      //                                   : controller
                      //                                       .sellingPriceController
                      //                                       .text);
                      //                           controller.onChangeDiscount(
                      //                               'flatDiscount',
                      //                               (controller
                      //                                       .sellingPriceController
                      //                                       .text
                      //                                       .isEmpty)
                      //                                   ? '0'
                      //                                   : controller
                      //                                       .sellingPriceController
                      //                                       .text);
                      //                         } else {
                      //                           controller.onChangeDiscount(
                      //                               'flatDiscount', val);
                      //                         }
                      //                       },
                      //                     ),
                      //                   ],
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //           Gap(20.h),
                      //         ],
                      //       ),
                      //       // Collection Tab
                      //       ListView(
                      //         controller: controller.scrollController,
                      //         children: [
                      //           Gap(20.h),
                      //           Text(
                      //             'Collection',
                      //             style: TextStyles.semiBold(16.sp),
                      //           ),
                      //           Gap(12.h),
                      //           CommonTextField(
                      //             hintText: 'Select Collection',
                      //             controller: controller.collectionController,
                      //             readOnly: true,
                      //             onTap: () {
                      //               Get.to(() =>
                      //                   const ServiceSelectCollectionPageView());
                      //             },
                      //             suffixIcon: SizedBox(
                      //                 height: 15,
                      //                 width: 15,
                      //                 child: Center(
                      //                   child: Assets.icons.rightMenu.svg(),
                      //                 )),
                      //           ),
                      //           Gap(20.h),
                      //         ],
                      //       ),
                      //       // Other Tab
                      //       ListView(
                      //         controller: controller.scrollController,
                      //         children: [
                      //           Gap(20.h),
                      //           Text(
                      //             'Description',
                      //             style: TextStyles.semiBold(16.sp),
                      //           ),
                      //           Gap(12.h),
                      //           CommonTextField(
                      //             hintText: 'Description',
                      //             controller: controller.descriptionController,
                      //             keyboardType: TextInputType.name,
                      //             maxLines: 3,
                      //           ),
                      //           Gap(20.h),
                      //           Text(
                      //             'Add Photo',
                      //             style: TextStyles.semiBold(16.sp),
                      //           ),
                      //           Gap(12.h),
                      //           CommonTextField(
                      //             hintText: 'Attached photo',
                      //             controller: controller.photoController,
                      //             readOnly: true,
                      //             maxLines: 1,
                      //             onTap: controller.addPhotoClicked,
                      //             prefixIcon: SizedBox(
                      //               height: 16,
                      //               width: 16,
                      //               child: Center(
                      //                 child: Assets.icons.attachPhoto.svg(),
                      //               ),
                      //             ),
                      //             suffixIcon:
                      //                 (controller.photoController.text.isNotEmpty)
                      //                     ? IconButton(
                      //                         onPressed: () {
                      //                           controller.photoController.clear();
                      //                         },
                      //                         iconSize: 22.sp,
                      //                         icon: const Icon(
                      //                           Icons.cancel,
                      //                           color: AppColors.red,
                      //                         ),
                      //                       )
                      //                     : const SizedBox.shrink(),
                      //           ),
                      //           Gap(20.h),
                      //         ],
                      //       ),
                      //     ],
                      //   ),
                      // )),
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
