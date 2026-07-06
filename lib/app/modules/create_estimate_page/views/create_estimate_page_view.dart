import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/firebase_config.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import 'package:dotted_line/dotted_line.dart';

import '../../../../exports.dart';
import '../../../service/two_decimal_input_formatter.dart';
import '../../../theme/common_widget/common_app_dialog.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/signature_list_bottomsheet.dart';
import '../../../utils/animation_strings.dart';
import '../../../utils/app_image_viewer.dart';
import '../../../utils/firebase_events.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../product_list_page/views/product_details_view.dart';
import '../../service_create_page/views/service_details_view.dart';
import '../controllers/create_estimate_page_controller.dart';

part 'edit_business_info_page_view.dart';
part 'edit_estimate_number_bottomsheet.dart';
part 'estimate_discount_charges_view.dart';

class CreateEstimatePageView extends GetView<CreateEstimatePageController> {
  const CreateEstimatePageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<CreateEstimatePageController>(initState: (state) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (controller.argData != null) {
          controller.setAllEstimateData(pl);
        }
      });
    }, builder: (controller) {
      return GestureDetector(
        onTap: appController.closeKeyboard,
        child: WillPopScope(
          onWillPop: () {
            return controller.showDraftBottomsheet(pl, context);
          },
          child: Scaffold(
              bottomNavigationBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // TutorialVideoWidget(
                  //   onTap: () {},
                  //   text: 'How to create Estimate in Mint Invoice App?',
                  // ),
                  Row(
                    children: [
                      Expanded(
                          child: InkWell(
                        // onTap: controller.makeInvoicePaidUnPaid,
                        child: Container(
                            height: 60,
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            color: AppColors.blueShade2nd,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  // '${appController.currencySymbol} ${moneyFormatter(controller.discountAndChargeValue['grandTotalAmount'] ?? 0)}',
                                  '${appController.currencySymbol} ${(controller.discountAndChargeValue['grandTotalAmount'] == 0.00 || controller.discountAndChargeValue['grandTotalAmount'] == -0.00) ? '0.00' : controller.discountAndChargeValue['grandTotalAmount']?.toStringAsFixed(2) ?? '0.00'}',
                                  style: TextStyles.semiBold(18.sp,
                                      fontColor: AppColors.white),
                                  maxLines: 1,
                                  textAlign: TextAlign.end,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'Final Total Amount',
                                  style: TextStyles.regular(14.sp,
                                      fontColor: AppColors.white),
                                ),
                              ],
                            )),
                      )),
                      Expanded(
                          child: InkWell(
                        onTap: () async {
                          FirebaseEvents.setFirebaseEvent(
                              'generate_estimate', {});
                          var totalBalance = controller
                              .discountAndChargeValue['grandTotalAmount'];
                          HapticFeedback.selectionClick();
                          if (controller.formKey.currentState!.validate()) {
                            if (controller.argData == null) {
                              if (totalBalance is num && totalBalance < 0) {
                                showSnackBar(
                                  title: 'Estimate',
                                  message: 'Balance amount cannot be negative!',
                                  bgColor: AppColors.red,
                                );
                              } else {
                                String? formattedBalance =
                                    totalBalance?.toStringAsFixed(2);
                                log('Balance is valid: $formattedBalance');
                                await adService.showInterAds(() async {
                                  await controller.onPressedGenerateEstimate(
                                      context, pl);
                                }, AdsLabel.estimateIntrestitial);
                              }
                            } else {
                              if (totalBalance is num && totalBalance < 0) {
                                showSnackBar(
                                  title: 'Estimate',
                                  message: 'Balance amount cannot be negative!',
                                  bgColor: AppColors.red,
                                );
                              } else {
                                String? formattedBalance =
                                    totalBalance?.toStringAsFixed(2);
                                log('Balance is valid: $formattedBalance');
                                await adService.showInterAds(() async {
                                  await controller.updateEstimate(pl, context);
                                }, AdsLabel.estimateIntrestitial);
                              }
                            }
                          }
                        },
                        child: Container(
                          height: 60,
                          color: AppColors().dynamicThemeColor,
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  (controller.argData == null)
                                      ? 'Generate'
                                      : controller.estimateStatus == 'Draft'
                                          ? 'Generate'
                                          : 'Update',
                                  style: TextStyles.semiBold(20.sp,
                                      fontColor: AppColors.white),
                                ),
                                Gap(20.sp),
                                Assets.icons.nextArrow.svg()
                              ],
                            ),
                          ),
                        ),
                      )),
                    ],
                  ),
                  Platform.isIOS
                      ? SizedBox(
                          height: 25.h,
                        )
                      : const SizedBox.shrink()
                ],
              ),
              appBar: AppBar(
                scrolledUnderElevation: 0,
                leading: InkWell(
                  child: Center(child: Assets.icons.backArrow.svg()),
                  onTap: () async {
                    HapticFeedback.selectionClick();
                    (controller.estimateStatus == 'Draft' ||
                            controller.estimateStatus == null)
                        ? controller.showDraftBottomsheet(pl, context)
                        : await adService.showInterAds(() {
                            Get.back();
                          }, AdsLabel.estimateIntrestitial);
                  },
                ),
                centerTitle: false,
                title: Text(
                  (controller.argData == null)
                      ? 'Create Estimate'
                      : 'Update Estimate',
                  style: TextStyles.semiBold(22.sp,
                      fontColor: AppColors.blueShade2nd),
                ),
                actions: [
                  GestureDetector(
                    onTap: () {
                      Get.dialog(
                        HelpVideoDialog(
                          videoId: firebaseRemoteConfigService
                                  .getYouTubeVideoId()
                                  .createNewEstimate ??
                              youtubePlaceHolderId,
                          subTitleText: 'How to create a new estimate ?',
                        ),
                      );
                    },
                    child: Lottie.asset(
                        AppAnimationJsonString.guidPlayButtonGreen,
                        height: 50.h,
                        width: 50.w),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 20.w, left: 5.w),
                    child: ElevatedButton(
                      onPressed: () async {
                        FirebaseEvents.setFirebaseEvent('preview_estimate', {});
                        await controller.previewEstimate(pl);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        elevation: 0,
                        backgroundColor: AppColors().dynamicThemeColor,
                        minimumSize: Size(90.w, 35.h),
                        // fixedSize: Size(90.w, 25.h)
                      ),
                      child: Text('Preview',
                          style: TextStyles.semiBold(17.sp,
                              fontColor: AppColors.white)),
                    ),
                  ),
                ],
                shape: const Border(
                    bottom:
                        BorderSide(color: AppColors.appbarBorder, width: 3)),
              ),
              body: Form(
                key: controller.formKey,
                child: ListView(
                  controller: controller.scrollController,
                  padding: EdgeInsets.only(bottom: 20.sp),
                  children: [
                    Gap(20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Text(
                        'Estimate Details',
                        style: TextStyles.bold(16.sp),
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
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Obx(() => Text(
                                        '${controller.estimateNumberPrefix}${controller.estimateNumber}',
                                        style: TextStyles.semiBold(
                                          16.sp,
                                          fontColor:
                                              AppColors().dynamicThemeColor,
                                          decoration: TextDecoration.underline,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      )),
                                  Gap(3.sp),
                                  Obx(() => Row(children: [
                                        Text(
                                          DateFormat('yMMMMd').format(
                                              controller.estimateDate ??
                                                  DateTime.now()),
                                          style: TextStyles.semiBold(16.sp,
                                              fontColor: AppColors.grey929da9),
                                        ),
                                        if (controller.dueDate != null) ...[
                                          Text(
                                            '- ${controller.dueDate!.difference(controller.estimateDate ?? DateTime.now()).inDays} day(s) to due',
                                            // '-${(controller.dueDate ?? DateTime.now()).difference(DateTime.now()).inDays} day(s) to due',
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor:
                                                    AppColors.grey929da9),
                                          )
                                        ]
                                      ])),
                                ],
                              ),
                            ),
                            // TextButton(
                            //   onPressed: controller.pickDueDate,
                            //   child: Assets.icons.icCalender
                            //       .svg(height: 30.h, width: 30.w),
                            // )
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
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //   child: Text(
                    //     'Business Info',
                    //     style: TextStyles.bold(16.sp),
                    //   ),
                    // ),
                    // Gap(12.sp),
                    // Container(
                    //   padding:
                    //       EdgeInsets.only(left: 20.sp, top: 5.sp, bottom: 5.sp),
                    //   color: AppColors.f9f9f9,
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       Expanded(
                    //         child: Column(
                    //           mainAxisAlignment: MainAxisAlignment.center,
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           children: [
                    //             Text(
                    //               appController.selectedBusiness == null
                    //                   ? 'Business Name'
                    //                   : appController.selectedBusiness!.name!,
                    //               style: TextStyles.semiBold(16.sp,
                    //                   fontColor: AppColors().dynamicThemeColor),
                    //             ),
                    //             Gap(3.sp),
                    //             Text(
                    //               appController.selectedBusiness == null
                    //                   ? 'Business Address'
                    //                   : appController
                    //                       .selectedBusiness!.address!.street!,
                    //               style: TextStyles.semiBold(16.sp,
                    //                   fontColor: AppColors.grey929da9),
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //       TextButton(
                    //         onPressed: controller.editBusinessInfo,
                    //         child: Text(
                    //           'Edit',
                    //           style: TextStyles.semiBold(16.sp,
                    //               fontColor: AppColors().dynamicThemeColor),
                    //         ),
                    //       )
                    //     ],
                    //   ),
                    // ),
                    // Gap(20.sp),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Text(
                        'Client Name',
                        style: TextStyles.bold(16.sp),
                      ),
                    ),
                    Gap(12.sp),
                    (controller.selectedClientId == null)
                        ? Container(
                            color: AppColors.f9f9f9,
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: CommonButton(
                              radius: 50.r,
                              onPressed: () {
                                controller.showClientDialog(/*context*/);
                              },
                              widget: Row(
                                children: [
                                  Gap(10.w),
                                  Icon(
                                    Icons.add,
                                    color: AppColors.white,
                                    size: 25.sp,
                                  ),
                                  Gap(10.w),
                                  Text(
                                    'Add Client',
                                    style: TextStyles.semiBold(18.sp,
                                        fontColor: AppColors.white),
                                  ),
                                ],
                              ),
                            ).paddingOnly(right: 250.w, left: 20.w),
                          )
                        : Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CommonTextField(
                                    validator: (val) => controller
                                        .requireValidation(val, 'Client'),
                                    errorBorderSide:
                                        const BorderSide(color: AppColors.red),
                                    focusedErrorBorderSide:
                                        const BorderSide(color: AppColors.red),
                                    hintText: 'Search Client Name/Number',
                                    readOnly: true,
                                    onTap: () {
                                      controller.showClientDialog(/*context*/);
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
                                        child: Assets.icons.person.svg(
                                            colorFilter: ColorFilter.mode(
                                          AppColors().dynamicThemeColor,
                                          BlendMode.srcIn,
                                        )),
                                      ),
                                    ),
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
                                //         controller.emailController.clear();
                                //         controller.phoneNumberController.clear();
                                //         controller.streetAddressController.clear();
                                //         controller.cityController.clear();
                                //         controller.stateController.clear();
                                //         controller.gstNumberController.clear();
                                //         controller.postalCodeController.clear();
                                //         controller.countryController.clear();
                                //         await Get.to(() =>
                                //             AddClientPageView(controller: controller));
                                //       },
                                //       icon: Assets.icons.addFill.svg(),
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),

                    // if (controller.clientNameController.text.isNotEmpty &&
                    //     controller.isclientSelected == false)
                    //   Container(
                    //     margin: EdgeInsets.symmetric(
                    //         horizontal: 20.w, vertical: 10.h),
                    //     decoration: BoxDecoration(
                    //         color: AppColors.f9f9f9,
                    //         borderRadius: BorderRadius.circular(10.r),
                    //         boxShadow:  [
                    //           BoxShadow(
                    //               color: AppColors.f9f9f9,
                    //               spreadRadius: 2,
                    //               blurRadius: 2)
                    //         ]),
                    //     child: Column(
                    //       children: [
                    //         // InkWell(
                    //         //   onTap: controller.filteredClients.isEmpty
                    //         //       ? () async {
                    //         //           controller.emailController.clear();
                    //         //           controller.phoneNumberController.clear();
                    //         //           controller.streetAddressController.clear();
                    //         //           controller.cityController.clear();
                    //         //           controller.stateController.clear();
                    //         //           controller.gstNumberController.clear();
                    //         //           controller.postalCodeController.clear();
                    //         //           controller.countryController.clear();
                    //         //           await Get.to(() => AddClientPageView(
                    //         //               controller: controller));
                    //         //         }
                    //         //       : null,
                    //         //   child: Container(
                    //         //     height: 50,
                    //         //     width: Get.width,
                    //         //     margin: EdgeInsets.only(bottom: 2.sp),
                    //         //     padding:  EdgeInsets.all(10),
                    //         //     decoration: BoxDecoration(
                    //         //       color: controller.filteredClients.isEmpty
                    //         //           ? AppColors().dynamicThemeColor.withOpacity(.1)
                    //         //           : AppColors.white,
                    //         //       borderRadius: BorderRadius.only(
                    //         //         topLeft: Radius.circular(10.r),
                    //         //         topRight: Radius.circular(10.r),
                    //         //         bottomLeft: controller.filteredClients.isEmpty
                    //         //             ? Radius.circular(10.r)
                    //         //             : Radius.circular(0.r),
                    //         //         bottomRight:
                    //         //             controller.filteredClients.isEmpty
                    //         //                 ? Radius.circular(10.r)
                    //         //                 : Radius.circular(0.r),
                    //         //       ),
                    //         //     ),
                    //         //     child: Align(
                    //         //       alignment: Alignment.centerLeft,
                    //         //       child: Row(
                    //         //         children: [
                    //         //           Assets.icons.personAdd
                    //         //               .svg(height: 20, width: 20),
                    //         //            Gap(10),
                    //         //           FittedBox(
                    //         //             fit: BoxFit.fitHeight,
                    //         //             child: Text(
                    //         //               'Add details for ${controller.clientNameController.text}',
                    //         //               style: TextStyles.semiBold(16.sp,
                    //         //                   fontColor: controller
                    //         //                           .filteredClients.isEmpty
                    //         //                       ? AppColors().dynamicThemeColor
                    //         //                       : AppColors.blueShade2nd),
                    //         //             ),
                    //         //           ),
                    //         //           Gap(10.h)
                    //         //         ],
                    //         //       ),
                    //         //     ),
                    //         //   ),
                    //         // ),

                    //         Container(
                    //           constraints:  BoxConstraints(maxHeight: 350),
                    //           child: Scrollbar(
                    //             child: ListView.separated(
                    //               padding: EdgeInsets.zero,
                    //               shrinkWrap: true,
                    //               separatorBuilder:
                    //                   (BuildContext context, int index) =>
                    //                       Gap(1.sp),
                    //               itemCount: controller.filteredClients.length,
                    //               itemBuilder: (BuildContext context, int index) {
                    //                 return InkWell(
                    //                   onTap: () {
                    //                     controller.selectedClientId =
                    //                         controller.filteredClients[index].id!;
                    //                     controller.clientNameController.text =
                    //                         controller.filteredClients[index]
                    //                                 .name ??
                    //                             '';
                    //                     controller.isclientSelected = true;
                    //                     controller.update();
                    //                     appController.closeKeyboard();
                    //                   },
                    //                   child: Container(
                    //                     // margin: EdgeInsets.all(2.sp),
                    //                     width: double.infinity,
                    //                     padding:  EdgeInsets.all(10),
                    //                     decoration:  BoxDecoration(
                    //                         color: AppColors.white,
                    //                         boxShadow: [
                    //                           BoxShadow(
                    //                             color: AppColors.f9f9f9,
                    //                             spreadRadius: 2,
                    //                             blurRadius: 2,
                    //                           )
                    //                         ]),
                    //                     child: Align(
                    //                       alignment: Alignment.centerLeft,
                    //                       child: ListTile(
                    //                         minTileHeight: 40,
                    //                         minVerticalPadding: 0.0,
                    //                         contentPadding: EdgeInsets.zero,
                    //                         leading: CircleAvatar(
                    //                           radius: 20.r,
                    //                           backgroundColor: getRandomColor(),
                    //                           child: Text(
                    //                             appController.getFirstLetter(
                    //                               controller
                    //                                   .filteredClients[index]
                    //                                   .name!,
                    //                             ),
                    //                             style: TextStyles.semiBold(
                    //                               16.sp,
                    //                               fontColor: AppColors.white,
                    //                             ),
                    //                           ),
                    //                           // child: Assets.icons.person
                    //                           //     .svg(height: 20, width: 20),
                    //                         ),
                    //                         title: Text(
                    //                           controller
                    //                               .filteredClients[index].name!,
                    //                           style: TextStyles.semiBold(
                    //                             18.sp,
                    //                             fontColor: AppColors.black,
                    //                           ),
                    //                         ),
                    //                         subtitle: controller
                    //                                     .filteredClients[index]
                    //                                     .mobileNumber !=
                    //                                 null
                    //                             ? Text(
                    //                                 controller
                    //                                         .filteredClients[
                    //                                             index]
                    //                                         .mobileNumber ??
                    //                                     '',
                    //                                 style: TextStyles.medium(
                    //                                   14.sp,
                    //                                   fontColor:
                    //                                       AppColors.grey616161,
                    //                                 ),
                    //                               )
                    //                             :  SizedBox.shrink(),
                    //                       ),
                    //                     ),
                    //                   ),
                    //                 );
                    //               },
                    //             ),
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),

                    Gap(20.sp),
                    if (controller.selectedProducts.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.sp),
                        child: Text(
                          'Add Product',
                          style: TextStyles.bold(16.sp),
                        ),
                      ),
                    if (controller.selectedProducts.isEmpty) Gap(12.sp),
                    if (controller.selectedProducts.isEmpty)
                      Container(
                        color: AppColors.f9f9f9,
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: CommonButton(
                          radius: 50.r,
                          onPressed: () {
                            controller.setProduct();
                            Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                                arguments: 'Estimate');
                          },
                          widget: Row(
                            children: [
                              Gap(10.w),
                              Icon(
                                Icons.add,
                                color: AppColors.white,
                                size: 23.sp,
                              ),
                              Gap(10.w),
                              Text(
                                'Add Product',
                                style: TextStyles.semiBold(18.sp,
                                    fontColor: AppColors.white),
                              ),
                            ],
                          ),
                        ).paddingOnly(right: 250.w, left: 20.w),
                      ),

                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //   child: Row(
                    //     children: [
                    //       Expanded(
                    //         child: CommonTextField(
                    //           hintText: (controller.selectedProducts.isEmpty)
                    //               ? 'Add Product'
                    //               : 'Products (${controller.selectedProducts.length})',
                    //           controller: controller.productController,
                    //           readOnly: true,
                    //           onTap: () {
                    //             controller.setProduct();
                    //             Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                    //                 arguments: 'Estimate');
                    //           },
                    //           validator: (val) =>
                    //               controller.productServiceValidation(),
                    //           errorBorderSide:
                    //               const BorderSide(color: AppColors.red),
                    //           focusedErrorBorderSide:
                    //               const BorderSide(color: AppColors.red),
                    //           suffixIcon: Row(
                    //             mainAxisSize: MainAxisSize.min,
                    //             children: [
                    //               Container(
                    //                 height: 60.h,
                    //                 width: 3.w,
                    //                 color: AppColors.white,
                    //               ),
                    //               Gap(8.w),
                    //               IconButton(
                    //                 onPressed: () {
                    //                   controller.setProduct();
                    //                   Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                    //                       arguments: 'Estimate');
                    //                 },
                    //                 icon: CircleAvatar(
                    //                   radius: 10,
                    //                   backgroundColor:
                    //                       AppColors().dynamicThemeColor,
                    //                   child: const Icon(
                    //                     Icons.add,
                    //                     color: AppColors.white,
                    //                     size: 18,
                    //                   ),
                    //                 ),
                    //               ),
                    //               Gap(8.w),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //       // Expanded(
                    //       //     child: Container(
                    //       //   height: 55,
                    //       //   width: Get.width,
                    //       //   decoration: BoxDecoration(
                    //       //     color: AppColors.f9f9f9,
                    //       //     borderRadius: BorderRadius.horizontal(
                    //       //         left: Radius.circular(10.r)),
                    //       //   ),
                    //       //   child: Row(
                    //       //     children: [
                    //       //       Gap(20.sp),
                    //       //       Text(
                    //       //         (controller.selectedProducts.isEmpty)
                    //       //             ? 'Add Product'
                    //       //             : 'Products (${controller.selectedProducts.length})',
                    //       //         style: TextStyles.semiBold(16.sp,
                    //       //             fontColor: AppColors.grey929da9),
                    //       //       ),
                    //       //     ],
                    //       //   ),
                    //       // )),
                    //       // Gap(3.sp),
                    //       // Container(
                    //       //   height: 55,
                    //       //   width: 80.sp,
                    //       //   decoration: BoxDecoration(
                    //       //     color: AppColors.f9f9f9,
                    //       //     borderRadius: BorderRadius.horizontal(
                    //       //         right: Radius.circular(10.r)),
                    //       //   ),
                    //       //   child: Center(
                    //       //     child: IconButton(
                    //       //       onPressed: () {
                    //       //         controller.setProduct();
                    //       //         Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                    //       //             arguments: 'Estimate');
                    //       //       },
                    //       //       icon: Assets.icons.addFill.svg(),
                    //       //     ),
                    //       //   ),
                    //       // ),
                    //     ],
                    //   ),
                    // ),

                    if (controller.selectedProducts.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 7.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {
                                controller.isOpenProduct =
                                    !controller.isOpenProduct;
                                controller.update();
                              },
                              child: Row(
                                children: [
                                  Text(
                                    'Add Product',
                                    style: TextStyles.bold(16.sp,
                                        fontColor: AppColors.black),
                                  ),
                                  Icon(
                                    (controller.isOpenProduct)
                                        ? Icons.keyboard_arrow_down
                                        : Icons.keyboard_arrow_up,
                                    color: AppColors.black,
                                  )
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                controller.setProduct();
                                Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                                    arguments: 'Estimate');
                              },
                              child: Container(
                                height: 35.h,
                                width: 100.w,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppColors().dynamicThemeColor),
                                    borderRadius: BorderRadius.circular(5.r)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: AppColors().dynamicThemeColor,
                                      size: 20.sp,
                                    ),
                                    Gap(5.w),
                                    Text(
                                      'Item',
                                      style: TextStyles.semiBold(16.sp,
                                          fontColor:
                                              AppColors().dynamicThemeColor),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    if (controller.isOpenProduct &&
                        controller.selectedProducts.isNotEmpty)
                      Column(
                        children: [
                          ReorderableListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.sp, vertical: 10),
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
                            itemCount: controller.selectedProducts.length,
                            itemBuilder: (BuildContext context, int index) {
                              num price = 0.0;
                              price = double.parse(controller
                                      .selectedProducts[index].sellingPrice
                                      ?.toString() ??
                                  '0');

                              double tax = 0.0;
                              if (controller.selectedProducts[index].taxes !=
                                  null) {
                                for (var element in controller
                                    .selectedProducts[index].taxes!) {
                                  tax += element.value ?? 0.0;
                                }
                              }

                              bool isDiscountTypePercentage = false;
                              double discount = 0.0;
                              num discountPr = 0.0;
                              if (controller.selectedProducts[index].discount !=
                                  null) {
                                if (controller.selectedProducts[index].discount!
                                        .type ==
                                    'percentage') {
                                  isDiscountTypePercentage = true;
                                  discountPr = controller
                                          .selectedProducts[index]
                                          .discount
                                          ?.value ??
                                      0.0;
                                  discount = ((double.parse(controller
                                              .selectedProducts[index].basePrice
                                              .toString()) +
                                          (double.parse(controller
                                                  .selectedProducts[index]
                                                  .basePrice
                                                  .toString()) *
                                              (tax / 100))) *
                                      double.parse(controller
                                              .selectedProducts[index]
                                              .discount
                                              ?.value
                                              ?.toString() ??
                                          '0.0') /
                                      100);
                                } else {
                                  isDiscountTypePercentage = false;
                                  discount = double.parse(controller
                                          .selectedProducts[index]
                                          .discount
                                          ?.discountAmount
                                          ?.toString() ??
                                      '0.0');
                                }
                              }
                              return GestureDetector(
                                key: ValueKey(
                                    controller.selectedProducts[index].id),
                                onTap: () {
                                  if (appController.businessProducts.any((e) =>
                                      e.id ==
                                      controller.selectedProducts[index].id)) {
                                    Get.to(
                                      () => ProductDetailsView(
                                        product:
                                            controller.selectedProducts[index],
                                        page: 'Estimate',
                                      ),
                                    );
                                  } else {
                                    appController
                                        .showToast('Product is deleted');
                                  }
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(vertical: 5.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.f9f9f9,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Row(
                                    children: [
                                      const Gap(10),
                                      Assets.icons.burgerIcon.svg(),
                                      const Gap(10),
                                      Expanded(
                                        flex: 2,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 28.h,
                                              width: 90.w,
                                              decoration: BoxDecoration(
                                                color: AppColors()
                                                    .dynamicThemeColor
                                                    .withOpacity(0.2),
                                                borderRadius: BorderRadius.only(
                                                  bottomRight:
                                                      Radius.circular(10.r),
                                                  bottomLeft:
                                                      Radius.circular(10.r),
                                                ),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  '${controller.selectedProducts[index].quantity?.toInt() ?? 0} ${controller.selectedProducts[index].unit?.symbol ?? 'PCS'}',
                                                  style: TextStyles.semiBold(
                                                    15.sp,
                                                    fontColor: AppColors()
                                                        .dynamicThemeColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Gap(5.h),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 10.w),
                                              child: Text(
                                                controller
                                                        .selectedProducts[index]
                                                        .title ??
                                                    '',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ),
                                            Gap(2.h),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 5.w),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex: 2,
                                                    child: Text(
                                                      'Qty X Rate',
                                                      style: TextStyles.medium(
                                                          14.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      '${controller.selectedProducts[index].selectedQuantity} X ${moneyFormatter(double.parse(controller.selectedProducts[index].basePrice?.toString() ?? '0.0'))}',
                                                      style: TextStyles.medium(
                                                          14.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            if (tax != 0.0)
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    left: 5.w, top: 2.h),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: Text(
                                                        'Tax',
                                                        style: TextStyles.medium(
                                                            14.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 3,
                                                      child: Text(
                                                        '$tax% = ${((double.parse(controller.selectedProducts[index].basePrice.toString()) * (tax / 100)) * double.parse(controller.selectedProducts[index].selectedQuantity?.toString() ?? '0')).toStringAsFixed(2)}',
                                                        style: TextStyles.medium(
                                                            14.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            if (discount != 0.0)
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    left: 5.w, top: 2.h),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: Text(
                                                        'Discount',
                                                        style: TextStyles.medium(
                                                            14.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      ),
                                                    ),
                                                    if (isDiscountTypePercentage)
                                                      Expanded(
                                                        flex: 3,
                                                        child: Text(
                                                          '$discountPr% = ${(discount * double.parse(controller.selectedProducts[index].selectedQuantity?.toString() ?? '0')).toStringAsFixed(2)}',
                                                          style: TextStyles.medium(
                                                              14.sp,
                                                              fontColor: AppColors
                                                                  .grey929da9),
                                                        ),
                                                      ),
                                                    if (!isDiscountTypePercentage)
                                                      Expanded(
                                                        flex: 3,
                                                        child: Text(
                                                          (discount *
                                                                  double.parse(controller
                                                                          .selectedProducts[
                                                                              index]
                                                                          .selectedQuantity
                                                                          ?.toString() ??
                                                                      '0'))
                                                              .toStringAsFixed(
                                                                  2),
                                                          style: TextStyles.medium(
                                                              14.sp,
                                                              fontColor: AppColors
                                                                  .grey929da9),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            Gap(5.h),
                                          ],
                                        ),
                                      ),
                                      // Gap(10.w),
                                      // Expanded(
                                      //   child: Text(
                                      //     moneyFormatter((controller
                                      //             .selectedProducts[index]
                                      //             .selectedQuantity! *
                                      //         double.parse(price.toString()))),
                                      //     // (controller.selectedProducts[index]
                                      //     //             .selectedQuantity! *
                                      //     //         double.parse(
                                      //     //             price.toString()))
                                      //     // .toStringAsFixed(2),
                                      //     style: TextStyles.bold(16.sp,
                                      //         fontColor: AppColors.black),
                                      //     maxLines: 2,
                                      //     textAlign: TextAlign.end,
                                      //     overflow: TextOverflow.ellipsis,
                                      //   ),
                                      // ),
                                      // Gap(12.w),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Gap(15.h),
                                            Text(
                                              '${appController.currencySymbolOnly} ${moneyFormatter((controller.selectedProducts[index].selectedQuantity! * double.parse(price.toString())))}',
                                              style: TextStyles.bold(16.sp,
                                                  fontColor: AppColors.black),
                                              maxLines: 2,
                                              textAlign: TextAlign.end,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Gap(15.h),
                                            QtyButton(
                                              width: 120.w,
                                              height: 40.h,
                                              onQtyTap: () {
                                                if (appController
                                                    .businessProducts
                                                    .any((e) =>
                                                        e.id ==
                                                        controller
                                                            .selectedProducts[
                                                                index]
                                                            .id)) {
                                                  controller
                                                      .openProductQtySheet(
                                                    index: index,
                                                    product: controller
                                                            .selectedProducts[
                                                        index],
                                                  );
                                                } else {
                                                  appController.showToast(
                                                      'Product is deleted');
                                                }
                                              },
                                              svgRemove:
                                                  Assets.icons.delete.svg(),
                                              totalQty: controller
                                                      .selectedProducts[index]
                                                      .quantity
                                                      ?.toInt() ??
                                                  0,
                                              onQtyChanged: (p0, totalQty) {
                                                controller.clearAllDiscount();
                                                if (appController
                                                    .businessProducts
                                                    .any((e) =>
                                                        e.id ==
                                                        controller
                                                            .selectedProducts[
                                                                index]
                                                            .id)) {
                                                  if (p0 == 0) {
                                                    controller.selectedProducts
                                                        .removeWhere((val) =>
                                                            val.id ==
                                                            controller
                                                                .selectedProducts[
                                                                    index]
                                                                .id);
                                                    controller.update();
                                                  } else {
                                                    if (p0 > totalQty) {
                                                      controller
                                                          .openBatchBottomSheet(
                                                              controller
                                                                      .selectedProducts[
                                                                  index],
                                                              p0);
                                                    } else {
                                                      controller
                                                          .selectedProducts[
                                                              index]
                                                          .selectedQuantity = p0;
                                                      controller.update();
                                                    }
                                                  }
                                                  controller
                                                      .calculationProductSubTotal(
                                                          calcFrom: 'Product');
                                                } else {
                                                  appController.showToast(
                                                      'Product is deleted');
                                                }
                                              },
                                              initialValue: controller
                                                  .selectedProducts[index]
                                                  .selectedQuantity,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Gap(12.w),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          /*ListView.separated(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.sp, vertical: 10),
                            itemBuilder: (context, index) {
                              num price = 0.0;
                              price = double.parse(controller
                                      .selectedProducts[index].sellingPrice
                                      ?.toString() ??
                                  '0');
                              return GestureDetector(
                                onTap: () {
                                  if (appController.businessProducts.any((e) =>
                                      e.id ==
                                      controller.selectedProducts[index].id)) {
                                    Get.to(
                                      () => ProductDetailsView(
                                        product:
                                            controller.selectedProducts[index],
                                        page: 'Estimate',
                                      ),
                                    );
                                  } else {
                                    appController
                                        .showToast('Product is deleted');
                                  }
                                },
                                child: Container(
                                  // height: 86.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.f9f9f9,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Row(
                                    children: [
                                      const Gap(10),
                                      Assets.icons.burgerIcon.svg(),
                                      const Gap(10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 28.h,
                                              width: 90.w,
                                              decoration: BoxDecoration(
                                                color: AppColors()
                                                    .dynamicThemeColor
                                                    .withOpacity(0.2),
                                                borderRadius: BorderRadius.only(
                                                  bottomRight:
                                                      Radius.circular(10.r),
                                                  bottomLeft:
                                                      Radius.circular(10.r),
                                                ),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  '${controller.selectedProducts[index].quantity?.toInt() ?? 0} ${controller.selectedProducts[index].unit?.symbol ?? 'PCS'}',
                                                  style: TextStyles.semiBold(
                                                    15.sp,
                                                    fontColor: AppColors()
                                                        .dynamicThemeColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Gap(5.h),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 10.w),
                                              child: Text(
                                                controller
                                                        .selectedProducts[index]
                                                        .title ??
                                                    '',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 10.w),
                                              child: Text(
                                                '${controller.selectedProducts[index].selectedQuantity} X ${double.parse(price.toString()).toStringAsFixed(2)}',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Gap(10.w),
                                      Expanded(
                                        child: Text(
                                          (controller.selectedProducts[index]
                                                      .selectedQuantity! *
                                                  double.parse(
                                                      price.toString()))
                                              .toStringAsFixed(2),
                                          style: TextStyles.bold(16.sp,
                                              fontColor: AppColors.black),
                                          maxLines: 2,
                                          textAlign: TextAlign.end,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Gap(12.w),
                                      QtyButton(
                                        width: 120.w,
                                        height: 40.h,
                                        onQtyTap: () {
                                          if (appController.businessProducts
                                              .any((e) =>
                                                  e.id ==
                                                  controller
                                                      .selectedProducts[index]
                                                      .id)) {
                                            controller.openProductQtySheet(
                                              index: index,
                                              product: controller
                                                  .selectedProducts[index],
                                            );
                                          } else {
                                            appController.showToast(
                                                'Product is deleted');
                                          }
                                        },
                                        svgRemove: Assets.icons.delete.svg(),
                                        totalQty: controller
                                                .selectedProducts[index]
                                                .quantity
                                                ?.toInt() ??
                                            0,
                                        onQtyChanged: (p0, totalQty) {
                                          if (appController.businessProducts
                                              .any((e) =>
                                                  e.id ==
                                                  controller
                                                      .selectedProducts[index]
                                                      .id)) {
                                            if (p0 == 0) {
                                              controller.selectedProducts
                                                  .removeWhere((val) =>
                                                      val.id ==
                                                      controller
                                                          .selectedProducts[
                                                              index]
                                                          .id);
                                              controller.update();
                                            } else {
                                              if (p0 > totalQty) {
                                                controller.openBatchBottomSheet(
                                                    controller.selectedProducts[
                                                        index],
                                                    p0);
                                              } else {
                                                controller
                                                    .selectedProducts[index]
                                                    .selectedQuantity = p0;
                                                controller.update();
                                              }
                                            }
                                            controller
                                                .calculationProductSubTotal(
                                                    calcFrom: 'Product');
                                          } else {
                                            appController.showToast(
                                                'Product is deleted');
                                          }
                                        },
                                        initialValue: controller
                                            .selectedProducts[index]
                                            .selectedQuantity,
                                      ),
                                      Gap(12.w),
                                    ],
                                  ),
                                ),
                              );

                              /// ===== ORIGINAL DESIGN =====
                              // return Container(
                              //   decoration: BoxDecoration(
                              //     color: AppColors.f9f9f9,
                              //     borderRadius: BorderRadius.circular(10),
                              //   ),
                              //   child: ListTile(
                              //     onTap: () {
                              //       Get.to(
                              //         () => ProductDetailsView(
                              //           product:
                              //               controller.selectedProducts[index],
                              //           page: 'Estimate',
                              //         ),
                              //       );
                              //     },
                              //     minTileHeight: 55.h,
                              //     shape: RoundedRectangleBorder(
                              //         borderRadius: BorderRadius.circular(10)),
                              //     title: Text(
                              //       controller.selectedProducts[index].title ??
                              //           '',
                              //       style: TextStyles.semiBold(16.sp),
                              //     ),
                              //     subtitle: Text(
                              //       '${controller.selectedProducts[index].selectedQuantity} X ${double.parse(price.toString()).toStringAsFixed(2)}',
                              //       style: TextStyles.semiBold(16.sp,
                              //           fontColor: AppColors.grey929da9),
                              //     ),
                              //     trailing: Row(
                              //       mainAxisSize: MainAxisSize.min,
                              //       children: [
                              //         Text(
                              //           (controller.selectedProducts[index]
                              //                       .selectedQuantity! *
                              //                   double.parse(price.toString()))
                              //               .toStringAsFixed(2),
                              //           style: TextStyles.bold(16.sp,
                              //               fontColor: AppColors.black),
                              //         ),
                              //         Gap(20.w),
                              //         QtyButton(
                              //           width: 120.w,
                              //           height: 40.h,
                              //           svgRemove: Assets.icons.delete.svg(),
                              //           onQtyTap: () {
                              //             controller.openProductQtySheet(
                              //               index: index,
                              //               product: controller
                              //                   .selectedProducts[index],
                              //             );
                              //           },
                              //           totalQty: controller
                              //                   .selectedProducts[index]
                              //                   .quantity
                              //                   ?.toInt() ??
                              //               200,
                              //           onQtyChanged: (p0, totalQty) {
                              //             if (p0 == 0) {
                              //               controller.selectedProducts
                              //                   .removeWhere((val) =>
                              //                       val.id ==
                              //                       controller
                              //                           .selectedProducts[index]
                              //                           .id);
                              //               controller.update();
                              //             } else {
                              //               if (p0 > totalQty) {
                              //                 controller.openBatchBottomSheet(
                              //                     controller
                              //                         .selectedProducts[index],
                              //                     p0);
                              //               } else {
                              //                 controller.selectedProducts[index]
                              //                     .selectedQuantity = p0;
                              //                 controller.update();
                              //               }
                              //             }
                              //             controller.calculationProductSubTotal(
                              //                 calcFrom: 'Product');
                              //           },
                              //           initialValue: controller
                              //               .selectedProducts[index]
                              //               .selectedQuantity,
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              // );
                            },
                            separatorBuilder: (context, index) => Gap(10.h),
                            itemCount: controller.selectedProducts.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                          ),*/
                          if (controller.selectedProducts.isNotEmpty)
                            Container(
                              height: 55,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              margin: EdgeInsets.symmetric(horizontal: 20.w),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: AppColors.f9f9f9,
                                  borderRadius: BorderRadius.circular(10.r)),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Product Subtotal',
                                      style: TextStyles.semiBold(16.sp),
                                    ),
                                    Gap(20.w),
                                    Expanded(
                                      child: Text(
                                        '${appController.currencySymbol} ${moneyFormatter(controller.totalProductSubTotal)}',
                                        // '${appController.currencySymbolOnly}${controller.totalProductSubTotal.toStringAsFixed(2)}',
                                        style: TextStyles.bold(16.sp,
                                            fontColor:
                                                AppColors().dynamicThemeColor),
                                        maxLines: 2,
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    Gap(20.h),
                    // if (controller.selectedServices.isEmpty)
                    //   Padding(
                    //     padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //     child: Text(
                    //       'Add Services',
                    //       style: TextStyles.bold(16.sp),
                    //     ),
                    //   ),
                    // Gap(12.sp),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //   child: Row(
                    //     children: [
                    //       Expanded(
                    //           child: Container(
                    //         height: 55,
                    //         width: Get.width,
                    //         decoration: BoxDecoration(
                    //           color: AppColors.f9f9f9,
                    //           borderRadius: BorderRadius.horizontal(
                    //               left: Radius.circular(10.r)),
                    //         ),
                    //         child: Row(
                    //           children: [
                    //             Gap(20.sp),
                    //             Text(
                    //               (controller.selectedServices.isEmpty)
                    //                   ? 'Add Service'
                    //                   : 'Services (${controller.selectedServices.length})',
                    //               style: TextStyles.semiBold(16.sp,
                    //                   fontColor: AppColors.grey929da9),
                    //             ),
                    //           ],
                    //         ),
                    //       )),
                    //       Gap(3.sp),
                    //       Container(
                    //         height: 55,
                    //         width: 80.sp,
                    //         decoration: BoxDecoration(
                    //           color: AppColors.f9f9f9,
                    //           borderRadius: BorderRadius.horizontal(
                    //               right: Radius.circular(10.r)),
                    //         ),
                    //         child: Center(
                    //           child: IconButton(
                    //             onPressed: () {
                    //               controller.setServices();
                    //               Get.toNamed(Routes.SERVICE_LIST_PAGE,
                    //                   arguments: 'Estimate');
                    //             },
                    //             icon: Assets.icons.addFill.svg(),
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    if (controller.selectedServices.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                            onTap: () {
                              controller.setServices();
                              Get.toNamed(Routes.SERVICE_LIST_PAGE,
                                  arguments: 'Estimate');
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add,
                                  color: AppColors().dynamicThemeColor,
                                  size: 22.sp,
                                ),
                                Text(
                                  'Add Service',
                                  style: TextStyles.medium(16.sp,
                                      fontColor: AppColors().dynamicThemeColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    if (controller.selectedServices.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 7.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {
                                controller.isOpenService =
                                    !controller.isOpenService;
                                controller.update();
                              },
                              child: Row(
                                children: [
                                  Text(
                                    'Add Service',
                                    style: TextStyles.bold(16.sp,
                                        fontColor: AppColors.black),
                                  ),
                                  Icon(
                                    (controller.isOpenService)
                                        ? Icons.keyboard_arrow_down
                                        : Icons.keyboard_arrow_up,
                                    color: AppColors.black,
                                  )
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                controller.setServices();
                                Get.toNamed(Routes.SERVICE_LIST_PAGE,
                                    arguments: 'Estimate');
                              },
                              child: Container(
                                height: 35.h,
                                width: 100.w,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppColors().dynamicThemeColor),
                                    borderRadius: BorderRadius.circular(5.r)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: AppColors().dynamicThemeColor,
                                      size: 20.sp,
                                    ),
                                    Gap(5.w),
                                    Text(
                                      'Service',
                                      style: TextStyles.semiBold(16.sp,
                                          fontColor:
                                              AppColors().dynamicThemeColor),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    if (controller.isOpenService &&
                        controller.selectedServices.isNotEmpty)
                      Column(
                        children: [
                          Gap(10.h),
                          ReorderableListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.sp, vertical: 10),
                            physics: const NeverScrollableScrollPhysics(),
                            onReorder: (int oldIndex, int newIndex) {
                              controller.onServicesReorder(oldIndex, newIndex);
                            },
                            proxyDecorator: (child, index, animation) {
                              return Material(
                                borderRadius: BorderRadius.circular(10.r),
                                color: AppColors.transparent,
                                child: child,
                              );
                            },
                            itemCount: controller.selectedServices.length,
                            itemBuilder: (BuildContext context, int index) {
                              num? price = 0.0;
                              var service = controller.selectedServices[index];
                              price = double.parse(controller
                                      .selectedServices[index].sellingPrice
                                      ?.toString() ??
                                  '0');

                              double tax = 0.0;
                              if (controller.selectedServices[index].taxes !=
                                  null) {
                                for (var element in controller
                                    .selectedServices[index].taxes!) {
                                  tax += element.value ?? 0.0;
                                }
                              }

                              bool isDiscountTypePercentage = false;
                              double discount = 0.0;
                              num discountPr = 0.0;
                              if (controller.selectedServices[index].discount !=
                                  null) {
                                if (controller.selectedServices[index].discount!
                                        .type ==
                                    'percentage') {
                                  isDiscountTypePercentage = true;
                                  discountPr = controller
                                          .selectedServices[index]
                                          .discount
                                          ?.value ??
                                      0.0;
                                  discount = ((double.parse(controller
                                              .selectedServices[index].basePrice
                                              .toString()) +
                                          (double.parse(controller
                                                  .selectedServices[index]
                                                  .basePrice
                                                  .toString()) *
                                              (tax / 100))) *
                                      double.parse(controller
                                              .selectedServices[index]
                                              .discount
                                              ?.value
                                              ?.toString() ??
                                          '0.0') /
                                      100);
                                } else {
                                  isDiscountTypePercentage = false;
                                  discount = double.parse(controller
                                          .selectedServices[index]
                                          .discount
                                          ?.discountAmount
                                          ?.toString() ??
                                      '0.0');
                                }
                              }
                              return GestureDetector(
                                key: ValueKey(
                                    controller.selectedServices[index].id),
                                onTap: () {
                                  if (appController.businessServices.any((e) =>
                                      e.id ==
                                      controller.selectedServices[index].id)) {
                                    Get.to(
                                      () => ServiceDetailsView(
                                        serviceListModel:
                                            controller.selectedServices[index],
                                        page: 'Estimate',
                                      ),
                                    );
                                  } else {
                                    appController
                                        .showToast('Service is deleted');
                                  }
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(vertical: 5.h),
                                  // height: 86.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.f9f9f9,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Row(
                                    children: [
                                      const Gap(10),
                                      Assets.icons.burgerIcon.svg(),
                                      const Gap(10),
                                      Expanded(
                                        flex: 2,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Gap(5.h),
                                            // Container(
                                            //   height: 28.h,
                                            //   width: 90.w,
                                            //   decoration: BoxDecoration(
                                            //     color: AppColors().dynamicThemeColor,
                                            //     borderRadius: BorderRadius.only(
                                            //       bottomRight:
                                            //           Radius.circular(10.r),
                                            //       topLeft:
                                            //           Radius.circular(10.r),
                                            //     ),
                                            //   ),
                                            //   child: Center(
                                            //     child: Text(
                                            //       '${controller.selectedServices[index].quantity?.toInt() ?? 0}',
                                            //       style: TextStyles.semiBold(
                                            //         15.sp,
                                            //         fontColor:
                                            //             AppColors().dynamicThemeColor,
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 10.w),
                                              child: Text(
                                                controller
                                                        .selectedServices[index]
                                                        .title ??
                                                    '',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ),
                                            Gap(2.h),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 5.w),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex: 2,
                                                    child: Text(
                                                      'Qty X Rate',
                                                      style: TextStyles.medium(
                                                          14.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      '${controller.selectedServices[index].selectedQuantity} X ${moneyFormatter(double.parse(controller.selectedServices[index].basePrice?.toString() ?? '0.0'))}',
                                                      style: TextStyles.medium(
                                                          14.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            if (tax != 0.0)
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    left: 5.w, top: 2.h),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: Text(
                                                        'Tax',
                                                        style: TextStyles.medium(
                                                            14.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 3,
                                                      child: Text(
                                                        '$tax% = ${((double.parse(controller.selectedServices[index].basePrice.toString()) * (tax / 100)) * double.parse(controller.selectedServices[index].selectedQuantity?.toString() ?? '0')).toStringAsFixed(2)}',
                                                        style: TextStyles.medium(
                                                            14.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            if (discount != 0.0)
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    left: 5.w, top: 2.h),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: Text(
                                                        'Discount',
                                                        style: TextStyles.medium(
                                                            14.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      ),
                                                    ),
                                                    if (isDiscountTypePercentage)
                                                      Expanded(
                                                        flex: 3,
                                                        child: Text(
                                                          '$discountPr% = ${(discount * double.parse(controller.selectedServices[index].selectedQuantity?.toString() ?? '0')).toStringAsFixed(2)}',
                                                          style: TextStyles.medium(
                                                              14.sp,
                                                              fontColor: AppColors
                                                                  .grey929da9),
                                                        ),
                                                      ),
                                                    if (!isDiscountTypePercentage)
                                                      Expanded(
                                                        flex: 3,
                                                        child: Text(
                                                          (discount *
                                                                  double.parse(controller
                                                                          .selectedServices[
                                                                              index]
                                                                          .selectedQuantity
                                                                          ?.toString() ??
                                                                      '0'))
                                                              .toStringAsFixed(
                                                                  2),
                                                          style: TextStyles.medium(
                                                              14.sp,
                                                              fontColor: AppColors
                                                                  .grey929da9),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            Gap(5.h),
                                          ],
                                        ),
                                      ),
                                      // Gap(10.w),
                                      // Expanded(
                                      //   child: Text(
                                      //     moneyFormatter(controller
                                      //             .selectedServices[index]
                                      //             .selectedQuantity! *
                                      //         double.parse(price.toString())),
                                      //     // (controller.selectedServices[index]
                                      //     //             .selectedQuantity! *
                                      //     //         double.parse(
                                      //     //             price.toString()))
                                      //     //     .toStringAsFixed(2),
                                      //     style: TextStyles.bold(16.sp,
                                      //         fontColor: AppColors.black),
                                      //     maxLines: 2,
                                      //     textAlign: TextAlign.end,
                                      //     overflow: TextOverflow.ellipsis,
                                      //   ),
                                      // ),
                                      // Gap(12.w),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              '${appController.currencySymbolOnly} ${moneyFormatter(controller.selectedServices[index].selectedQuantity! * double.parse(price.toString()))}',
                                              style: TextStyles.bold(16.sp,
                                                  fontColor: AppColors.black),
                                              maxLines: 2,
                                              textAlign: TextAlign.end,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Gap(10.h),
                                            QtyButton(
                                              width: 120.w,
                                              height: 40.h,
                                              onQtyTap: () {
                                                controller.openServiceQtySheet(
                                                  index: index,
                                                  service: controller
                                                      .selectedServices[index],
                                                );
                                              },
                                              svgRemove:
                                                  Assets.icons.delete.svg(),
                                              totalQty: controller
                                                      .selectedServices[index]
                                                      .quantity
                                                      ?.toInt() ??
                                                  0,
                                              onQtyChanged: (p0, totalQty) {
                                                controller.clearAllDiscount();
                                                if (p0 == 0) {
                                                  controller.selectedServices
                                                      .removeWhere((val) =>
                                                          val.id == service.id);
                                                  controller.update();
                                                } else {
                                                  service.selectedQuantity = p0;
                                                  controller.update();
                                                }
                                                controller
                                                    .calculationServiceSubTotal(
                                                        calcFrom: 'Service');
                                              },
                                              initialValue: controller
                                                  .selectedServices[index]
                                                  .selectedQuantity,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Gap(12.w),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          /*ListView.separated(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            itemBuilder: (context, index) {
                              num? price = 0;
                              var service = controller.selectedServices[index];
                              price = double.parse(controller
                                      .selectedServices[index].sellingPrice
                                      ?.toString() ??
                                  '0');

                              return GestureDetector(
                                onTap: () {
                                  if (appController.businessServices.any((e) =>
                                      e.id ==
                                      controller.selectedServices[index].id)) {
                                    Get.to(
                                      () => ServiceDetailsView(
                                        serviceListModel:
                                            controller.selectedServices[index],
                                        page: 'Estimate',
                                      ),
                                    );
                                  } else {
                                    appController
                                        .showToast('Service is deleted');
                                  }
                                },
                                child: Container(
                                  height: 86.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.f9f9f9,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Row(
                                    children: [
                                      const Gap(10),
                                      Assets.icons.burgerIcon.svg(),
                                      const Gap(10),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            // Container(
                                            //   height: 28.h,
                                            //   width: 90.w,
                                            //   decoration: BoxDecoration(
                                            //     color: AppColors().dynamicThemeColor,
                                            //     borderRadius: BorderRadius.only(
                                            //       bottomRight:
                                            //           Radius.circular(10.r),
                                            //       topLeft:
                                            //           Radius.circular(10.r),
                                            //     ),
                                            //   ),
                                            //   child: Center(
                                            //     child: Text(
                                            //       '${controller.selectedServices[index].quantity?.toInt() ?? 0}',
                                            //       style: TextStyles.semiBold(
                                            //         15.sp,
                                            //         fontColor:
                                            //             AppColors().dynamicThemeColor,
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 10.w),
                                              child: Text(
                                                controller
                                                        .selectedServices[index]
                                                        .title ??
                                                    '',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 10.w),
                                              child: Text(
                                                '${controller.selectedServices[index].selectedQuantity} X ${double.parse(price.toString()).toStringAsFixed(2)}',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Gap(10.w),
                                      Expanded(
                                        child: Text(
                                          (controller.selectedServices[index]
                                                      .selectedQuantity! *
                                                  double.parse(
                                                      price.toString()))
                                              .toStringAsFixed(2),
                                          style: TextStyles.bold(16.sp,
                                              fontColor: AppColors.black),
                                          maxLines: 2,
                                          textAlign: TextAlign.end,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Gap(12.w),
                                      QtyButton(
                                        width: 120.w,
                                        height: 40.h,
                                        onQtyTap: () {
                                          controller.openServiceQtySheet(
                                            index: index,
                                            service: controller
                                                .selectedServices[index],
                                          );
                                        },
                                        svgRemove: Assets.icons.delete.svg(),
                                        totalQty: controller
                                                .selectedServices[index]
                                                .quantity
                                                ?.toInt() ??
                                            0,
                                        onQtyChanged: (p0, totalQty) {
                                          if (p0 == 0) {
                                            controller.selectedServices
                                                .removeWhere((val) =>
                                                    val.id == service.id);
                                            controller.update();
                                          } else {
                                            service.selectedQuantity = p0;
                                            controller.update();
                                          }
                                          controller.calculationServiceSubTotal(
                                              calcFrom: 'Service');
                                        },
                                        initialValue: controller
                                            .selectedServices[index]
                                            .selectedQuantity,
                                      ),
                                      Gap(12.w),
                                    ],
                                  ),
                                ),
                              );

                              // return Container(
                              //   decoration: BoxDecoration(
                              //     color: AppColors.f9f9f9,
                              //     borderRadius: BorderRadius.circular(10),
                              //   ),
                              //   child: ListTile(
                              //     minTileHeight: 55.h,
                              //     shape: RoundedRectangleBorder(
                              //         borderRadius: BorderRadius.circular(10)),
                              //     title: Text(
                              //       service.title!,
                              //       style: TextStyles.semiBold(16.sp),
                              //     ),
                              //     subtitle: Text(
                              //       '${service.selectedQuantity} X $price',
                              //       style: TextStyles.semiBold(16.sp,
                              //           fontColor: AppColors.grey929da9),
                              //     ),
                              //     trailing: Row(
                              //       mainAxisSize: MainAxisSize.min,
                              //       children: [
                              //         Text(
                              //           ((service.selectedQuantity! *
                              //                   double.parse(price.toString()))
                              //               .toStringAsFixed(2)),
                              //           style: TextStyles.bold(16.sp,
                              //               fontColor: AppColors.black),
                              //         ),
                              //         Gap(20.w),
                              //         QtyButton(
                              //           width: 120.w,
                              //           height: 40.h,
                              //           svgRemove: Assets.icons.delete.svg(),
                              //           // totalQty: service.quantity?.toInt() ?? 0,
                              //           onQtyTap: () {
                              //             controller.openServiceQtySheet(
                              //               index: index,
                              //               service: controller
                              //                   .selectedServices[index],
                              //             );
                              //           },
                              //           onQtyChanged: (p0, totalQty) {
                              //             if (p0 == 0) {
                              //               controller.selectedServices
                              //                   .removeWhere((val) =>
                              //                       val.id == service.id);
                              //               controller.update();
                              //             } else {
                              //               service.selectedQuantity = p0;
                              //               controller.update();
                              //             }
                              //             controller.calculationServiceSubTotal(
                              //                 calcFrom: 'Service');
                              //           },
                              //           initialValue: service.selectedQuantity,
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              // );
                            },
                            separatorBuilder: (context, index) => Gap(10.h),
                            itemCount: controller.selectedServices.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                          ),*/
                          if (controller.selectedServices.isNotEmpty) Gap(10.h),
                          if (controller.selectedServices.isNotEmpty)
                            Container(
                              height: 55,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              margin: EdgeInsets.symmetric(horizontal: 20.w),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: AppColors.f9f9f9,
                                  borderRadius: BorderRadius.circular(10.r)),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Service Subtotal',
                                      style: TextStyles.semiBold(16.sp),
                                    ),
                                    Expanded(
                                      child: Text(
                                        '${appController.currencySymbol} ${moneyFormatter(double.parse(controller.totalServiceSubTotal.toString()))}',
                                        // '${appController.currencySymbol} ${double.parse(controller.totalServiceSubTotal.toString()).toStringAsFixed(2)}',
                                        style: TextStyles.bold(16.sp,
                                            fontColor:
                                                AppColors().dynamicThemeColor),
                                        maxLines: 2,
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    // Obx(() => Padding(
                    //       padding: EdgeInsets.symmetric(horizontal: 20.sp) +
                    //           EdgeInsets.only(top: 20.h),
                    //       child: Column(
                    //         children: [
                    //           if (controller
                    //                       .discountAndChargeValue['discount'] !=
                    //                   null ||
                    //               controller
                    //                       .discountAndChargeValue['charges'] !=
                    //                   null ||
                    //               controller.discountAndChargeValue['tax'] !=
                    //                   null)
                    //             Column(
                    //               crossAxisAlignment: CrossAxisAlignment.start,
                    //               children: [
                    //                 Text(
                    //                   'Amount Information',
                    //                   style: TextStyles.bold(16.sp),
                    //                 ),
                    //                 Gap(12.sp),
                    //                 Container(
                    //                   width: Get.width,
                    //                   decoration: BoxDecoration(
                    //                       color: AppColors.f9f9f9,
                    //                       borderRadius:
                    //                           BorderRadius.circular(10)),
                    //                   child: Column(
                    //                     children: [
                    //                       if (controller.discountAndChargeValue[
                    //                                   'discount'] !=
                    //                               null ||
                    //                           controller.discountAndChargeValue[
                    //                                   'charges'] !=
                    //                               null ||
                    //                           controller.discountAndChargeValue[
                    //                                   'tax'] !=
                    //                               null)
                    //                         GestureDetector(
                    //                           onTap: controller
                    //                               .setAllDiscountValue,
                    //                           child: Column(
                    //                             children: [
                    //                               Column(
                    //                                 children: [
                    //                                   Container(
                    //                                     padding:
                    //                                          EdgeInsets
                    //                                             .symmetric(
                    //                                             horizontal: 10),
                    //                                     height: 50,
                    //                                     child: Row(
                    //                                       children: [
                    //                                         Expanded(
                    //                                             flex: 3,
                    //                                             child: Text(
                    //                                                 'Sub Total',
                    //                                                 style: TextStyles.semiBold(
                    //                                                     16.sp,
                    //                                                     fontColor:
                    //                                                         AppColors.grey929da9))),
                    //                                         Gap(20.sp),
                    //                                         Expanded(
                    //                                             child: Align(
                    //                                           alignment: Alignment
                    //                                               .centerRight,
                    //                                           child: Text(
                    //                                               '${(controller.discountAndChargeValue['totalAmount'] == 0.0 ? controller.totalProductSubTotal + controller.totalServiceSubTotal : controller.discountAndChargeValue['totalAmount'].toStringAsFixed(2))}',
                    //                                               style: TextStyles.semiBold(
                    //                                                   16.sp,
                    //                                                   fontColor:
                    //                                                       AppColors
                    //                                                           .black)),
                    //                                         ))
                    //                                       ],
                    //                                     ),
                    //                                   ),
                    //                                    DottedLine(
                    //                                     dashColor:
                    //                                         AppColors.efefef,
                    //                                     dashLength: 2,
                    //                                   ),
                    //                                 ],
                    //                               ),
                    //                               Column(
                    //                                 children: [
                    //                                   IntrinsicHeight(
                    //                                     child: Row(
                    //                                       children: [
                    //                                         Expanded(
                    //                                           child: Container(
                    //                                             padding:  EdgeInsets
                    //                                                 .symmetric(
                    //                                                 horizontal:
                    //                                                     10),
                    //                                             height: 50,
                    //                                             child: Row(
                    //                                               children: [
                    //                                                 Expanded(
                    //                                                     flex: 3,
                    //                                                     child: Text(
                    //                                                         'Discount',
                    //                                                         style:
                    //                                                             TextStyles.semiBold(16.sp, fontColor: AppColors.grey929da9))),
                    //                                                 Gap(20.sp),
                    //                                                 Expanded(
                    //                                                     flex: 2,
                    //                                                     child:
                    //                                                         Align(
                    //                                                       alignment:
                    //                                                           Alignment.centerRight,
                    //                                                       child: Text(
                    //                                                           '${controller.discountAndChargeValue["discount"].toStringAsFixed(2)}',
                    //                                                           style: TextStyles.semiBold(16.sp, fontColor: AppColors.black)),
                    //                                                     )),
                    //                                               ],
                    //                                             ),
                    //                                           ),
                    //                                         ),
                    //                                         VerticalDivider(
                    //                                           color: Colors.grey
                    //                                               .withOpacity(
                    //                                                   0.5),
                    //                                           thickness: 2,
                    //                                         ),
                    //                                         Expanded(
                    //                                           child: Container(
                    //                                             padding:  EdgeInsets
                    //                                                 .symmetric(
                    //                                                 horizontal:
                    //                                                     10),
                    //                                             height: 50,
                    //                                             child: Row(
                    //                                               children: [
                    //                                                 Expanded(
                    //                                                     flex: 3,
                    //                                                     child: Text(
                    //                                                         'Tax',
                    //                                                         style:
                    //                                                             TextStyles.semiBold(16.sp, fontColor: AppColors.grey929da9))),
                    //                                                 Gap(20.sp),
                    //                                                 Expanded(
                    //                                                     flex: 2,
                    //                                                     child:
                    //                                                         Align(
                    //                                                       alignment:
                    //                                                           Alignment.centerRight,
                    //                                                       child: Text(
                    //                                                           double.parse(controller.discountAndChargeValue['tax'].toString()).toStringAsFixed(2),
                    //                                                           style: TextStyles.semiBold(16.sp, fontColor: AppColors.black)),
                    //                                                     )),
                    //                                               ],
                    //                                             ),
                    //                                           ),
                    //                                         ),
                    //                                       ],
                    //                                     ),
                    //                                   ),
                    //                                    DottedLine(
                    //                                     dashColor:
                    //                                         AppColors.efefef,
                    //                                     dashLength: 2,
                    //                                   ),
                    //                                 ],
                    //                               ),
                    //                               Column(
                    //                                 children: [
                    //                                   Container(
                    //                                     padding:
                    //                                          EdgeInsets
                    //                                             .symmetric(
                    //                                             horizontal: 10),
                    //                                     height: 50,
                    //                                     child: Row(
                    //                                       children: [
                    //                                         Expanded(
                    //                                             flex: 3,
                    //                                             child: Text(
                    //                                                 'Add Charges',
                    //                                                 style: TextStyles.semiBold(
                    //                                                     16.sp,
                    //                                                     fontColor:
                    //                                                         AppColors.grey929da9))),
                    //                                         Gap(20.sp),
                    //                                         Expanded(
                    //                                             child: Align(
                    //                                           alignment: Alignment
                    //                                               .centerRight,
                    //                                           child: Text(
                    //                                               '${controller.discountAndChargeValue["charges"].toStringAsFixed(2)}',
                    //                                               style: TextStyles.semiBold(
                    //                                                   16.sp,
                    //                                                   fontColor:
                    //                                                       AppColors
                    //                                                           .black)),
                    //                                         ))
                    //                                       ],
                    //                                     ),
                    //                                   ),
                    //                                    DottedLine(
                    //                                     dashColor:
                    //                                         AppColors.efefef,
                    //                                     dashLength: 2,
                    //                                   ),
                    //                                 ],
                    //                               ),
                    //                             ],
                    //                           ),
                    //                         ),
                    //                       // if (controller.totalBalanceDue != 0.0)
                    //                       //   Column(
                    //                       //     children: [
                    //                       //       Container(
                    //                       //         height: 50,
                    //                       //         decoration:  BoxDecoration(
                    //                       //           color: AppColors.efefef,
                    //                       //         ),
                    //                       //         padding:
                    //                       //              EdgeInsets.symmetric(
                    //                       //                 horizontal: 10),
                    //                       //         child: Row(
                    //                       //           children: [
                    //                       //             Expanded(
                    //                       //                 flex: 3,
                    //                       //                 child: Text(
                    //                       //                     'Total Amount',
                    //                       //                     style: TextStyles.bold(
                    //                       //                         16.sp,
                    //                       //                         fontColor:
                    //                       //                             AppColors
                    //                       //                                 .black))),
                    //                       //             Gap(20.sp),
                    //                       //             Expanded(
                    //                       //                 flex: 1,
                    //                       //                 child: Align(
                    //                       //                   alignment: Alignment
                    //                       //                       .centerRight,
                    //                       //                   child: Text(
                    //                       //                       '${appController.currencySymbol} ${controller.discountAndChargeValue['grandTotalAmount'] ?? '5560.00'}',
                    //                       //                       style: TextStyles
                    //                       //                           .semiBold(16.sp,
                    //                       //                               fontColor:
                    //                       //                                   AppColors
                    //                       //                                       .green)),
                    //                       //                 ))
                    //                       //           ],
                    //                       //         ),
                    //                       //       ),
                    //                       //        DottedLine(
                    //                       //         dashColor: AppColors.efefef,
                    //                       //         dashLength: 2,
                    //                       //       ),
                    //                       //       GestureDetector(
                    //                       //         onTap: () {},
                    //                       //         child: Column(
                    //                       //           children: [
                    //                       //             Container(
                    //                       //               padding:  EdgeInsets
                    //                       //                   .symmetric(
                    //                       //                   horizontal: 10),
                    //                       //               height: 50,
                    //                       //               child: Row(
                    //                       //                 children: [
                    //                       //                   Expanded(
                    //                       //                       flex: 3,
                    //                       //                       child: Text(
                    //                       //                           'Total Received Payment',
                    //                       //                           style: TextStyles.semiBold(
                    //                       //                               16.sp,
                    //                       //                               fontColor:
                    //                       //                                   AppColors
                    //                       //                                       .b4b4b4))),
                    //                       //                   Gap(20.sp),
                    //                       //                   Expanded(
                    //                       //                       child: Align(
                    //                       //                     alignment: Alignment
                    //                       //                         .centerRight,
                    //                       //                     child: Text(
                    //                       //                       '${controller.totalBalanceDue.toStringAsFixed(2)}',
                    //                       //                       style: TextStyles
                    //                       //                           .semiBold(
                    //                       //                         16.sp,
                    //                       //                         fontColor:
                    //                       //                             AppColors
                    //                       //                                 .black,
                    //                       //                       ),
                    //                       //                     ),
                    //                       //                   ))
                    //                       //                 ],
                    //                       //               ),
                    //                       //             ),
                    //                       //              DottedLine(
                    //                       //               dashColor: AppColors.efefef,
                    //                       //               dashLength: 2,
                    //                       //             ),
                    //                       //           ],
                    //                       //         ),
                    //                       //       ),
                    //                       //     ],
                    //                       //   ),
                    //                       Container(
                    //                         height: 50,
                    //                         padding:  EdgeInsets.symmetric(
                    //                             horizontal: 10),
                    //                         decoration:  BoxDecoration(
                    //                             color: AppColors.efefef,
                    //                             borderRadius: BorderRadius.only(
                    //                                 bottomLeft:
                    //                                     Radius.circular(10),
                    //                                 bottomRight:
                    //                                     Radius.circular(10))),
                    //                         child: Row(
                    //                           children: [
                    //                             Expanded(
                    //                                 flex: 3,
                    //                                 child: Text(
                    //                                     'Balance Amount',
                    //                                     style: TextStyles.bold(
                    //                                         16.sp,
                    //                                         fontColor: AppColors
                    //                                             .black))),
                    //                             Gap(20.sp),
                    //                             Expanded(
                    //                                 flex: 1,
                    //                                 child: Align(
                    //                                   alignment:
                    //                                       Alignment.centerRight,
                    //                                   child: Text(
                    //                                       '${appController.currencySymbol} ${controller.discountAndChargeValue['grandTotalAmount']?.toStringAsFixed(2) ?? '5560.00'}',
                    //                                       style: TextStyles
                    //                                           .semiBold(
                    //                                         16.sp,
                    //                                         fontColor:
                    //                                             AppColors().dynamicThemeColor,
                    //                                       )),
                    //                                 ))
                    //                           ],
                    //                         ),
                    //                       ),
                    //                     ],
                    //                   ),
                    //                 ),
                    //               ],
                    //             ),
                    //         ],
                    //       ),
                    //     )),
                    Gap(20.h),
                    if (controller.selectedServices.isNotEmpty ||
                        controller.selectedProducts.isNotEmpty)
                      Obx(() => Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // if (controller.discountAndChargeValue[
                              //             'discount'] ==
                              //         null &&
                              //     controller.discountAndChargeValue[
                              //             'charges'] ==
                              //         null &&
                              //     controller.discountAndChargeValue['tax'] ==
                              //         null)
                              // InkWell(
                              //   onTap: () {
                              //     Get.to(() =>
                              //          EstimateDiscountTaxAndChargePageView());
                              //   },
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.end,
                              //     children: [
                              //       Icon(
                              //         Icons.add,
                              //         color: AppColors().dynamicThemeColor,
                              //         size: 22.sp,
                              //       ),
                              //       Text(
                              //         'Discount, Tax & Add. charges',
                              //         style: TextStyles.medium(16.sp,
                              //             fontColor: AppColors().dynamicThemeColor),
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              if (!controller.isAddDiscount)
                                Padding(
                                  padding: EdgeInsets.only(bottom: 20.h),
                                  child: InkWell(
                                    onTap: () {
                                      controller.isAddDiscount = true;
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 20.w),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.add,
                                            color:
                                                AppColors().dynamicThemeColor,
                                            size: 22.sp,
                                          ),
                                          Text(
                                            'Add Discount',
                                            style: TextStyles.medium(16.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              if (controller.isAddDiscount)
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 20.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                InkWell(
                                                    onTap: () {
                                                      controller.isAddDiscount =
                                                          false;
                                                      controller
                                                          .discountController
                                                          .text = '';
                                                      controller
                                                          .flatAmountController
                                                          .text = '';
                                                      controller.onChangedDiscountValue(
                                                          (controller
                                                                  .totalProductSubTotal +
                                                              controller
                                                                  .totalServiceSubTotal),
                                                          '0',
                                                          'discount');
                                                    },
                                                    child: SizedBox(
                                                      height: 25.h,
                                                      width: 25.w,
                                                      child: Assets
                                                          .icons.closeRounded
                                                          .svg(),
                                                    )),
                                                Gap(5.w),
                                                Text(
                                                  'Discount',
                                                  style: TextStyles.semiBold(
                                                      16.sp),
                                                )
                                              ],
                                            ),
                                            Gap(10.w),
                                            Expanded(
                                              child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: CommonTextField(
                                                  radius: BorderRadius.zero,
                                                  controller: controller
                                                      .discountController,
                                                  readOnly: false,
                                                  onTap: () {},
                                                  hintText: 'Percentage',
                                                  keyboardType:
                                                      const TextInputType
                                                          .numberWithOptions(
                                                    signed: true,
                                                    decimal: true,
                                                  ),
                                                  inputFormatters: [
                                                    TwoDecimalInputFormatter(),
                                                  ],
                                                  onChanged: (value) {
                                                    controller.onChangedDiscountValue(
                                                        (controller
                                                                .totalProductSubTotal +
                                                            controller
                                                                .totalServiceSubTotal),
                                                        value,
                                                        'discount');
                                                  },
                                                ),
                                              ),
                                            ),
                                            Gap(10.w),
                                            Expanded(
                                              child: CommonTextField(
                                                radius: BorderRadius.only(
                                                  topRight:
                                                      Radius.circular(8.r),
                                                  bottomRight:
                                                      Radius.circular(8.r),
                                                ),
                                                controller: controller
                                                    .flatAmountController,
                                                readOnly: false,
                                                onTap: () {},
                                                keyboardType:
                                                    const TextInputType
                                                        .numberWithOptions(
                                                  signed: true,
                                                  decimal: true,
                                                ),
                                                inputFormatters: [
                                                  TwoDecimalInputFormatter(),
                                                ],
                                                hintText: 'Flat Amount',
                                                onChanged: (value) {
                                                  controller.onChangedDiscountValue(
                                                      (controller
                                                              .totalProductSubTotal +
                                                          controller
                                                              .totalServiceSubTotal),
                                                      value,
                                                      'Flat Amount');
                                                },
                                              ),
                                            )
                                          ],
                                        ),
                                        Gap(20.h)
                                      ],
                                    ),
                                  ),
                                ),
                              if (controller.selectedInvLvlTax.isEmpty)
                                Padding(
                                  padding: EdgeInsets.only(bottom: 20.h),
                                  child: InkWell(
                                    onTap: () {
                                      appController.closeKeyboard();
                                      Future.delayed(
                                          const Duration(milliseconds: 300),
                                          () {
                                        controller
                                            .openInvoiceLevelTaxBottomSheet();
                                      });
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 20.w),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.add,
                                            color:
                                                AppColors().dynamicThemeColor,
                                            size: 22.sp,
                                          ),
                                          Text(
                                            'Add Tax',
                                            style: TextStyles.medium(16.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              if (controller.selectedInvLvlTax.isNotEmpty)
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 20.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Tax',
                                              style: TextStyles.semiBold(16.sp),
                                            ),
                                            const Spacer(),
                                            IconButton(
                                                onPressed: () {
                                                  controller
                                                      .openInvoiceLevelTaxBottomSheet();
                                                },
                                                icon: Icon(
                                                  Icons.add,
                                                  color: AppColors()
                                                      .dynamicThemeColor,
                                                  size: 22.sp,
                                                ))
                                          ],
                                        ),
                                        Gap(12.h),
                                        ListView.separated(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemBuilder: (context, index) {
                                            return Stack(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.all(
                                                          10.sp) +
                                                      EdgeInsets.only(top: 5.h),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.white,
                                                    border: Border.all(
                                                        width: 1,
                                                        color: const Color(
                                                            0xffD8DDE3)),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10.r),
                                                  ),
                                                  height: 60.h,
                                                  child: Row(
                                                    children: [
                                                      InkWell(
                                                        radius: 50,
                                                        onTap: () {
                                                          controller.taxList
                                                              .any(
                                                            (element) {
                                                              if (element ==
                                                                  controller
                                                                          .selectedInvLvlTax[
                                                                      index]) {
                                                                element.isSelected =
                                                                    false;
                                                              }
                                                              return element ==
                                                                  controller
                                                                          .selectedInvLvlTax[
                                                                      index];
                                                            },
                                                          );
                                                          controller
                                                              .countryBaseTaxList
                                                              .any(
                                                            (element) {
                                                              if (element ==
                                                                  controller
                                                                          .selectedInvLvlTax[
                                                                      index]) {
                                                                element.isSelected =
                                                                    false;
                                                              }
                                                              return element ==
                                                                  controller
                                                                          .selectedInvLvlTax[
                                                                      index];
                                                            },
                                                          );
                                                          controller
                                                              .selectedInvLvlTax
                                                              .remove(controller
                                                                      .selectedInvLvlTax[
                                                                  index]);
                                                          controller
                                                              .calculateTax();
                                                        },
                                                        child: SizedBox(
                                                          height: 25.h,
                                                          width: 25.w,
                                                          child: Assets.icons
                                                              .closeRounded
                                                              .svg(),
                                                        ),
                                                      ),
                                                      Gap(10.w),
                                                      Expanded(
                                                        child: Text(
                                                          controller
                                                              .selectedInvLvlTax[
                                                                  index]
                                                              .label
                                                              .toString(),
                                                          style:
                                                              TextStyles.medium(
                                                                  16.sp),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                      Gap(10.w),
                                                      Text(
                                                        '${controller.selectedInvLvlTax[index].taxDeduction == 1 ? '-' : ""} ${controller.selectedInvLvlTax[index].value}%',
                                                        style:
                                                            TextStyles.medium(
                                                                16.sp),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                if (controller
                                                        .selectedInvLvlTax[
                                                            index]
                                                        .taxDeduction ==
                                                    1)
                                                  Align(
                                                    alignment:
                                                        const Alignment(1, -1),
                                                    child: Container(
                                                      height: 20.h,
                                                      width: 110.w,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            AppColors.redFFD7D7,
                                                        border: const Border(
                                                          top: BorderSide(
                                                            color: AppColors
                                                                .redFFD7D7,
                                                          ),
                                                          right: BorderSide(
                                                            color: AppColors
                                                                .redFFD7D7,
                                                          ),
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  8.r),
                                                          topRight:
                                                              Radius.circular(
                                                                  14.r),
                                                        ),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          'Tax Deduction',
                                                          style: TextStyles
                                                              .semiBold(
                                                            12.sp,
                                                            fontColor: AppColors
                                                                .red812121,
                                                          ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            );
                                          },
                                          separatorBuilder: (context, index) =>
                                              Gap(10.h),
                                          itemCount: controller
                                              .selectedInvLvlTax.length,
                                        ),
                                        Gap(20.h)
                                      ],
                                    ),
                                  ),
                                ),
                              if (!controller.isAddCharges)
                                InkWell(
                                  onTap: () {
                                    controller.isAddCharges = true;
                                    controller.chargesControllerList
                                        .add(ChargesControllerViewModel(
                                      label: TextEditingController(),
                                      value: TextEditingController(),
                                    ));
                                    controller.chargesFocusNode
                                        .add(FocusNode());
                                    controller.chargesFocusNode.last
                                        .requestFocus();
                                    controller.update();
                                  },
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 20.w),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.add,
                                          color: AppColors().dynamicThemeColor,
                                          size: 22.sp,
                                        ),
                                        Text(
                                          'Add Charges',
                                          style: TextStyles.medium(16.sp,
                                              fontColor: AppColors()
                                                  .dynamicThemeColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              if (controller.isAddCharges)
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 20.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Charges',
                                              style: TextStyles.semiBold(16.sp),
                                            ),
                                            const Spacer(),
                                            IconButton(
                                                onPressed: () {
                                                  controller.addCharge();
                                                },
                                                icon: Icon(
                                                  Icons.add,
                                                  color: AppColors()
                                                      .dynamicThemeColor,
                                                  size: 22.sp,
                                                ))
                                          ],
                                        ),
                                        // Gap(5.h),
                                        ListView.separated(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              return Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: CommonTextField(
                                                      radius: BorderRadius.only(
                                                        bottomLeft:
                                                            Radius.circular(
                                                                8.r),
                                                        topLeft:
                                                            Radius.circular(
                                                                8.r),
                                                      ),
                                                      height: 60.h,
                                                      maxLines: 1,
                                                      focusNode: controller
                                                              .chargesFocusNode[
                                                          index],
                                                      prefixIcon: InkWell(
                                                        onTap: () {
                                                          controller
                                                              .chargesControllerList
                                                              .remove(controller
                                                                      .chargesControllerList[
                                                                  index]);
                                                          if (controller
                                                              .chargesControllerList
                                                              .isEmpty) {
                                                            controller
                                                                    .isAddCharges =
                                                                false;
                                                          }
                                                          controller
                                                              .calculateAllCharges();
                                                          controller.update();
                                                        },
                                                        child: SizedBox(
                                                          height: 25.h,
                                                          width: 25.w,
                                                          child: Assets.icons
                                                              .closeRounded
                                                              .svg(),
                                                        ).paddingOnly(
                                                            right: 10,
                                                            top: 15,
                                                            bottom: 15),
                                                      ),
                                                      controller: controller
                                                          .chargesControllerList[
                                                              index]
                                                          .label,
                                                      readOnly: false,
                                                      onTap: () {},
                                                      hintText:
                                                          'Enter Charge Name',
                                                    ),
                                                  ),
                                                  Gap(10.w),
                                                  Expanded(
                                                    flex: 2,
                                                    child: CommonTextField(
                                                      radius: BorderRadius.only(
                                                        topRight:
                                                            Radius.circular(
                                                                8.r),
                                                        bottomRight:
                                                            Radius.circular(
                                                                8.r),
                                                      ),
                                                      height: 60.h,
                                                      maxLines: 1,
                                                      controller: controller
                                                          .chargesControllerList[
                                                              index]
                                                          .value,
                                                      keyboardType:
                                                          const TextInputType
                                                              .numberWithOptions(
                                                        signed: true,
                                                        decimal: true,
                                                      ),
                                                      inputFormatters: [
                                                        TwoDecimalInputFormatter(),
                                                      ],
                                                      readOnly: false,
                                                      onTap: () {},
                                                      onChanged: (p0) {
                                                        controller
                                                            .calculateAllCharges();
                                                      },
                                                      hintText: 'Enter Amount',
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                            separatorBuilder:
                                                (context, index) => Gap(10.h),
                                            itemCount: controller
                                                .chargesControllerList.length),
                                        Gap(20.h)
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          )),
                    if (controller.selectedServices.isNotEmpty ||
                        controller.selectedProducts.isNotEmpty)
                      if (!controller.isOpenMore)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 15.h, right: 20.w),
                              child: InkWell(
                                onTap: () {
                                  controller.isOpenMore =
                                      !controller.isOpenMore;
                                  controller.update();
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: AppColors().dynamicThemeColor,
                                      size: 22.sp,
                                    ),
                                    Text(
                                      'More',
                                      style: TextStyles.medium(16.sp,
                                          fontColor:
                                              AppColors().dynamicThemeColor),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                    Gap(15.sp),
                    if (controller.isOpenMore)
                      Obx(() => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (controller.selectedPaymentInfo.isEmpty)
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.w),
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: InkWell(
                                      onTap: controller.onClickAddPaymentMethod,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Icon(
                                            Icons.add,
                                            color:
                                                AppColors().dynamicThemeColor,
                                            size: 22.sp,
                                          ),
                                          Text(
                                            'Payment Info',
                                            style: TextStyles.medium(16.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              if (controller.selectedPaymentInfo.isNotEmpty)
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.w) +
                                          EdgeInsets.only(top: 5.h),
                                  child: InkWell(
                                    onTap: controller.onClickAddPaymentMethod,
                                    child: Container(
                                      height: 60.h,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.w),
                                      width: Get.width,
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        border: Border.all(
                                            width: 1,
                                            color: const Color(0xffD8DDE3)),
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                              flex: 3,
                                              child: Text(
                                                'Payment Method :',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              )),
                                          Expanded(
                                              flex: 4,
                                              child: Text(
                                                controller.selectedPaymentInfo
                                                    .toList()
                                                    .join(','),
                                                style: TextStyles.medium(16.sp),
                                                overflow: TextOverflow.ellipsis,
                                              )),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              Row(
                                children: [
                                  /*Obx(() => Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Gap(25.sp),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                  left: 20.sp, right: 5.sp),
                                              child: Text(
                                                'Add Photo',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ),
                                            Gap(12.sp),
                                            Padding(
                                                padding: EdgeInsets.only(
                                                    left: 20.sp, right: 5.sp),
                                                child: GestureDetector(
                                                  onTap: () async {
                                                    controller
                                                        .photoEditingController
                                                        .text = (await FileService
                                                            .pickFileBottomsheet()) ??
                                                        '';
                                                    controller.update();
                                                  },
                                                  child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal:
                                                                  15.sp),
                                                      height: 50,
                                                      width: Get.width,
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.white,
                                                        border: Border.all(
                                                            width: 1,
                                                            color: const Color(
                                                                0xffD8DDE3)),
                                                        borderRadius:
                                                            BorderRadius.all(
                                                          Radius.circular(10.r),
                                                        ),
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Assets
                                                              .icons.attachPhoto
                                                              .svg(
                                                                  height: 18.sp,
                                                                  width: 18.sp,
                                                                  colorFilter:
                                                                      ColorFilter
                                                                          .mode(
                                                                    AppColors()
                                                                        .dynamicThemeColor,
                                                                    BlendMode
                                                                        .srcIn,
                                                                  )),
                                                          // Gap(20.w),
                                                          (controller
                                                                  .photoEditingController
                                                                  .text
                                                                  .isEmpty)
                                                              ? Text(
                                                                  'Attach photo',
                                                                  style: TextStyles.medium(
                                                                      16.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .grey929da9),
                                                                )
                                                              : Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          3),
                                                                  child:
                                                                      SizedBox(
                                                                    width: 80,
                                                                    child: (controller
                                                                            .photoEditingController
                                                                            .text
                                                                            .startsWith(
                                                                                'http'))
                                                                        ? Image
                                                                            .network(
                                                                            controller.photoEditingController.text.toString(),
                                                                          )
                                                                        : Image
                                                                            .file(
                                                                            File(
                                                                              controller.photoEditingController.text.toString(),
                                                                            ),
                                                                          ),
                                                                  ),
                                                                ),
                                                          (controller
                                                                  .photoEditingController
                                                                  .text
                                                                  .isNotEmpty)
                                                              ? GestureDetector(
                                                                  onTap: controller
                                                                      .removePhoto,
                                                                  child: Icon(
                                                                    Icons
                                                                        .cancel,
                                                                    color:
                                                                        AppColors
                                                                            .red,
                                                                    size: 20.sp,
                                                                  ),
                                                                )
                                                              : const SizedBox
                                                                  .shrink(),
                                                        ],
                                                      )),
                                                )),
                                            const Gap(26)
                                          ],
                                        ),
                                      )),*/
                                  Obx(() => Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Gap(25.sp),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                  left: 20.sp, right: 20.sp),
                                              child: Text(
                                                'Signature',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ),
                                            Gap(12.sp),
                                            Padding(
                                                padding: EdgeInsets.only(
                                                    left: 20.sp, right: 20.sp),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    Get.bottomSheet(
                                                        const SignatureListBottomsheet(
                                                          page: 'Estimate',
                                                        ),
                                                        isScrollControlled:
                                                            true);
                                                    // Get.toNamed(
                                                    //     Routes.SIGNATURE_PAGE,
                                                    //     arguments: 'Estimate');
                                                  },
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 15),
                                                    height: 50,
                                                    width: Get.width,
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    decoration: BoxDecoration(
                                                      color: AppColors.white,
                                                      border: Border.all(
                                                          width: 1,
                                                          color: const Color(
                                                              0xffD8DDE3)),
                                                      borderRadius:
                                                          BorderRadius.all(
                                                        Radius.circular(10.r),
                                                      ),
                                                    ),
                                                    child: (controller
                                                                    .signatureImportPath ==
                                                                null ||
                                                            controller
                                                                    .signatureImportPath ==
                                                                '')
                                                        ? Text(
                                                            'Signature',
                                                            style: TextStyles
                                                                .semiBold(16.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .b4b4b4),
                                                          )
                                                        : Row(
                                                            children: [
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(3),
                                                                child: SizedBox(
                                                                  width: 100,
                                                                  child: controller
                                                                          .signatureImportPath!
                                                                          .startsWith(
                                                                              'https')
                                                                      ? Image
                                                                          .network(
                                                                          controller
                                                                              .signatureImportPath!,
                                                                          errorBuilder: (context,
                                                                              exception,
                                                                              stackTrace) {
                                                                            return Text(
                                                                              'Signature',
                                                                              style: TextStyles.semiBold(16.sp, fontColor: AppColors.grey929da9),
                                                                            );
                                                                          },
                                                                        )
                                                                      : Image
                                                                          .file(
                                                                          File(
                                                                            controller.signatureImportPath.toString(),
                                                                          ),
                                                                        ),
                                                                ),
                                                              ),
                                                              GestureDetector(
                                                                onTap: controller
                                                                    .removeSignature,
                                                                child: Icon(
                                                                  Icons.cancel,
                                                                  color:
                                                                      AppColors
                                                                          .red,
                                                                  size: 20.sp,
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                  ),
                                                )),
                                            const Gap(26)
                                          ],
                                        ),
                                      ))
                                ],
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 20.sp),
                                child: Text(
                                  'Add Note',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                              ),
                              Gap(12.sp),
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 20.sp),
                                child: CommonTextField(
                                  controller:
                                      controller.addNoteEditingController,
                                  hintText: 'Add Note',
                                  textInputAction: TextInputAction.newline,
                                  keyboardType: TextInputType.multiline,
                                ),
                              ),
                            ],
                          )),
                    Gap(5.sp),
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
                    //         'Customize Estimate',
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
              )),
        ),
      );
    });
  }

  void showCustomizationBottomSheet(
      BuildContext context, CreateEstimatePageController controller) {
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
