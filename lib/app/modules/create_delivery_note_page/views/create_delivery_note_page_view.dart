import 'dart:convert';

import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/firebase_config.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_app_dialog.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../../exports.dart';
import '../../../theme/common_widget/common_expantiontile.dart';
import '../../../utils/animation_strings.dart';
import '../../../utils/firebase_events.dart';
import '../../product_list_page/views/product_details_view.dart';
import '../controllers/create_delivery_note_page_controller.dart';

part 'edit_delivery_bottomsheet_view.dart';

class CreateDeliveryNotePageView
    extends GetView<CreateDeliveryNotePageController> {
  const CreateDeliveryNotePageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<CreateDeliveryNotePageController>(
      initState: (state) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (controller.convertFromInvoice != null) {
            controller.convertFromInvoice == false
                ? controller.setAllDeliveryData(pl)
                : controller.setDataFromInvoice(pl);
          }
        });
      },
      builder: (controller) => GestureDetector(
        onTap: appController.closeKeyboard,
        child: WillPopScope(
          onWillPop: () {
            return controller.showDraftBottomsheet(pl, context);
          },
          child: Scaffold(
            appBar: AppBar(
              shape: const Border(
                  bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
              scrolledUnderElevation: 0,
              leading: InkWell(
                child: Center(child: Assets.icons.backArrow.svg()),
                onTap: () async {
                  HapticFeedback.vibrate();
                  (controller.deliveryNoteStatus == 'Draft' ||
                          controller.deliveryNoteStatus == null ||
                          controller.convertFromInvoice == true)
                      ? controller.showDraftBottomsheet(pl, context)
                      : await adService.showInterAds(() {
                          Get.back();
                        }, AdsLabel.deliveryNoteIntrestitial);
                },
              ),
              title: Text(
                (controller.isDeliveryNoteUpdate == true)
                    ? 'Update Delivery Note'
                    : 'Create Delivery Note',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              ),
              centerTitle: false,
              actions: [
                GestureDetector(
                  onTap: () {
                    Get.dialog(
                      barrierColor: AppColors.transparent,
                      HelpVideoDialog(
                        videoId: firebaseRemoteConfigService
                                .getYouTubeVideoId()
                                .createNewDeliveryNote ??
                            youtubePlaceHolderId,
                        subTitleText: 'How to create a Delivery Note ?',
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
                      if (controller.formKey.currentState!.validate()) {
                        FirebaseEvents.setFirebaseEvent(
                            'delivery_note_preview', {});
                        await controller.previewDraftDeliveryNote(pl);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      elevation: 0,
                      backgroundColor: AppColors().dynamicThemeColor,
                      minimumSize: Size(90.w, 35.h),
                      //fixedSize: Size(90.w, 25.h)
                    ),
                    child: Text('Preview',
                        style: TextStyles.semiBold(17.sp,
                            fontColor: AppColors.white)),
                  ),
                ),
              ],
            ),
            body: Form(
              key: controller.formKey,
              child: ListView(
                controller: controller.scrollController,
                padding: EdgeInsets.only(bottom: 20.h),
                children: [
                  Gap(20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Text(
                      'Delivery Details',
                      style: TextStyles.bold(16.sp),
                    ),
                  ),
                  Gap(12.sp),
                  GestureDetector(
                    onTap: controller.editDeliveryNumber,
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
                                      '${controller.deliveryNumberPrefix} ${controller.deliveryNumber}',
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
                                            controller.deliveryeDate ??
                                                DateTime.now()),
                                        style: TextStyles.semiBold(16.sp,
                                            fontColor: AppColors.grey929da9),
                                      ),
                                      if (controller.issueDate != null) ...[
                                        Text(
                                          '- ${(controller.deliveryeDate ?? DateTime.now()).difference(controller.issueDate ?? DateTime.now()).inDays} day(s) to due',
                                          style: TextStyles.semiBold(16.sp,
                                              fontColor: AppColors.grey929da9),
                                        )
                                      ]
                                    ])),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: controller.editDeliveryNumber,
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
                  Gap(20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Text(
                      'Invoice Name',
                      style: TextStyles.bold(16.sp),
                    ),
                  ),
                  Gap(12.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: CommonTextField(
                      hintText: 'Search/Select Invoice',
                      onChanged: (p0) {
                        controller.isInvoiceSelected = false;
                        controller.update();
                        if (controller.selectedInvoiceId != null) {
                          controller.productList.clear();
                          controller.totalProductSubTotal = 0.0;
                          controller.selectedClientId = null;
                          controller.clientNameController.clear();
                          controller.convertFromInvoice = false;
                          controller.selectedProducts.clear();
                          controller.selectedInvoiceId = null;
                          controller.invoiceNameController.clear();
                          controller.isSelectInvoice = false;
                          controller.update();
                        }
                      },
                      onTap: () async {
                        await controller.getAllInvoice();
                      },
                      controller: controller.invoiceNameController,
                    ),
                  ),
                  if (controller.invoiceNameController.text.isNotEmpty &&
                      controller.isInvoiceSelected == false)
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
                            constraints: BoxConstraints(maxHeight: 250.h),
                            child: Scrollbar(
                              child: (controller.isTapInvoices)
                                  ? const Center(
                                      child: CircularProgressIndicator(),
                                    )
                                  : ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      itemCount:
                                          controller.filteredInvoices.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return InkWell(
                                          onTap: () {
                                            log('SELECTED INV PRO == ${jsonEncode(controller.filteredInvoices[index].productItems)}');
                                            controller.selectedClientId =
                                                controller
                                                    .filteredInvoices[index]
                                                    .client!
                                                    .id;

                                            controller
                                                    .clientNameController.text =
                                                controller
                                                    .filteredInvoices[index]
                                                    .client!
                                                    .name
                                                    .toString();
                                            controller.isclientSelected = true;
                                            controller.selectedInvoiceId =
                                                controller
                                                    .filteredInvoices[index].id;
                                            controller.productList = controller
                                                .filteredInvoices[index]
                                                .productItems!;
                                            controller.invoiceNameController
                                                .text = controller
                                                    .filteredInvoices[index]
                                                    .invoiceNumber ??
                                                '';
                                            controller.isInvoiceSelected = true;
                                            controller.isSelectInvoice = true;
                                            controller
                                                .calculationSelectProductSubTotal();
                                            controller.update();
                                            appController.closeKeyboard();
                                          },
                                          child: Container(
                                            margin: EdgeInsets.all(2.h),
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(10),
                                            decoration: const BoxDecoration(
                                                color: AppColors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: AppColors.f9f9f9,
                                                      spreadRadius: 2,
                                                      blurRadius: 2)
                                                ]),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: ListTile(
                                                minTileHeight: 40.h,
                                                minVerticalPadding: 0.0,
                                                contentPadding: EdgeInsets.zero,
                                                leading: CircleAvatar(
                                                  child: Assets.icons.person
                                                      .svg(
                                                          height: 20.h,
                                                          width: 20.w,
                                                          colorFilter:
                                                              ColorFilter.mode(
                                                            AppColors()
                                                                .dynamicThemeColor,
                                                            BlendMode.srcIn,
                                                          )),
                                                ),
                                                title: Text(
                                                    controller
                                                            .filteredInvoices[
                                                                index]
                                                            .client
                                                            ?.name ??
                                                        '',
                                                    style: TextStyles.semiBold(
                                                        16.sp)),
                                                subtitle: Text(
                                                    controller
                                                            .filteredInvoices[
                                                                index]
                                                            .invoiceNumber ??
                                                        '',
                                                    style: TextStyles.semiBold(
                                                        16.sp)),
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

                  // Padding(
                  //   padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  //   child: CommonTextField(
                  //     hintText: 'Search/Select Invoice',
                  //     onChanged: (p0) {
                  //       log('ALL INV == ${jsonEncode(appController.businessInvoiceList)}');
                  //       log('FIL PRODUCT == ${jsonEncode(controller.filteredInvoices)}');
                  //       controller.isInvoiceSelected = false;
                  //       controller.update();
                  //       if (controller.selectedInvoiceId != null) {
                  //         controller.productList.clear();
                  //         controller.totalProductSubTotal = 0.0;
                  //         controller.clientNameController.clear();
                  //         controller.convertFromInvoice = false;
                  //         controller.selectedProducts.clear();
                  //         controller.selectedInvoiceId = null;
                  //         controller.invoiceNameController.clear();
                  //         controller.isSelectInvoice = false;
                  //         controller.update();
                  //       }
                  //     },
                  //     controller: controller.invoiceNameController,
                  //     // prefixIcon: SizedBox(
                  //     //   height: 18.sp,
                  //     //   width: 18.sp,
                  //     //   child: Center(
                  //     //     child: Assets.icons.person.svg(),
                  //     //   ),
                  //     // ),
                  //   ),
                  // ),
                  // if (controller.invoiceNameController.text.isNotEmpty &&
                  //     controller.isInvoiceSelected == false)
                  //   Container(
                  //     margin:
                  //         EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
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
                  //         Container(
                  //           constraints: BoxConstraints(maxHeight: 250.h),
                  //           child: Scrollbar(
                  //             child: ListView.builder(
                  //               padding: EdgeInsets.zero,
                  //               shrinkWrap: true,
                  //               itemCount: controller.filteredInvoices.length,
                  //               itemBuilder: (BuildContext context, int index) {
                  //                 return InkWell(
                  //                   onTap: () {
                  //                     log('SELECTED INV PRO == ${jsonEncode(controller.filteredInvoices[index].productItems)}');
                  //                     controller.selectedClientId = controller
                  //                         .filteredInvoices[index].client!.id;
                  //                     controller.clientNameController.text =
                  //                         controller.filteredInvoices[index]
                  //                             .client!.name
                  //                             .toString();
                  //                     controller.isclientSelected = true;
                  //                     controller.selectedInvoiceId =
                  //                         controller.filteredInvoices[index].id;
                  //                     controller.productList = controller
                  //                         .filteredInvoices[index].productItems!;
                  //                     controller.invoiceNameController.text =
                  //                         controller.filteredInvoices[index]
                  //                                 .invoiceNumber ??
                  //                             '';
                  //                     controller.isInvoiceSelected = true;
                  //                     controller.isSelectInvoice = true;
                  //                     controller
                  //                         .calculationSelectProductSubTotal();
                  //                     controller.update();
                  //                     appController.closeKeyboard();
                  //                   },
                  //                   child: Container(
                  //                     margin: EdgeInsets.all(2.h),
                  //                     width: double.infinity,
                  //                     padding:  EdgeInsets.all(10),
                  //                     decoration:  BoxDecoration(
                  //                         color: AppColors.white,
                  //                         boxShadow: [
                  //                           BoxShadow(
                  //                               color: AppColors.f9f9f9,
                  //                               spreadRadius: 2,
                  //                               blurRadius: 2)
                  //                         ]),
                  //                     child: Align(
                  //                       alignment: Alignment.centerLeft,
                  //                       child: ListTile(
                  //                         minTileHeight: 40.h,
                  //                         minVerticalPadding: 0.0,
                  //                         contentPadding: EdgeInsets.zero,
                  //                         leading: CircleAvatar(
                  //                           child: Assets.icons.person
                  //                               .svg(height: 20.h, width: 20.w),
                  //                         ),
                  //                         title: Text(
                  //                             controller.filteredInvoices[index]
                  //                                     .client?.name ??
                  //                                 '',
                  //                             style: TextStyles.semiBold(16.sp)),
                  //                         subtitle: Text(
                  //                             controller.filteredInvoices[index]
                  //                                     .invoiceNumber ??
                  //                                 '',
                  //                             style: TextStyles.semiBold(16.sp)),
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

                  Gap(20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Text(
                      'Client Name',
                      style: TextStyles.bold(16.sp),
                    ),
                  ),
                  Gap(12.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Row(
                      children: [
                        Expanded(
                          child: CommonTextField(
                            hintText: 'Search/Create Client name / number',
                            onChanged: (p0) {
                              controller.isclientSelected = false;
                              controller.update();
                              if (controller.selectedClientId != null) {
                                controller.selectedClientId = null;
                                controller.clientNameController.clear();
                              }
                            },
                            onTap: () {
                              if (controller.convertFromInvoice == true) {
                              } else if (controller.isSelectInvoice == true) {
                              } else {
                                controller.showClientDialog(context);
                              }
                            },
                            // onTap: () {
                            //   controller.isClientListShow =
                            //       !controller.isClientListShow;
                            //   controller.update();
                            // },
                            readOnly: true,
                            // readOnly: (controller.isSelectInvoice ||
                            //     controller.convertFromInvoice == true),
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
                                controller.validator(val, 'Client name'),
                            errorBorderSide:
                                const BorderSide(color: AppColors.red),
                            focusedErrorBorderSide:
                                const BorderSide(color: AppColors.red),
                          ),
                        ),
                        // if (!controller.isSelectInvoice) Gap(3.sp),
                        // if (!controller.isSelectInvoice)
                        //   Container(
                        //     height: 55,
                        //     width: 80.sp,
                        //     decoration: BoxDecoration(
                        //       color: AppColors.f9f9f9,
                        //       borderRadius: BorderRadius.horizontal(
                        //           right: Radius.circular(10.r)),
                        //     ),
                        //     child: Center(
                        //       child: IconButton(
                        //         onPressed: () async {
                        //           controller.emailController.clear();
                        //           controller.phoneNumberController.clear();
                        //           controller.streetAddressController.clear();
                        //           controller.cityController.clear();
                        //           controller.stateController.clear();
                        //           controller.gstNumberController.clear();
                        //           controller.postalCodeController.clear();
                        //           controller.countryController.clear();
                        //           await Get.to(
                        //               () => AddClientPageView(
                        //                   controller: controller),
                        //               transition: Transition.cupertino);
                        //         },
                        //         icon: Assets.icons.addFill.svg(),
                        //       ),
                        //     ),
                        //   ),
                      ],
                    ),
                  ),
                  // if (controller.clientNameController.text.isNotEmpty &&
                  //     controller.isclientSelected == false)
                  //   Container(
                  //     margin:
                  //         EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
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
                  //         //         bottomRight: controller.filteredClients.isEmpty
                  //         //             ? Radius.circular(10.r)
                  //         //             : Radius.circular(0.r),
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
                  //         //                   fontColor:
                  //         //                       controller.filteredClients.isEmpty
                  //         //                           ? AppColors().dynamicThemeColor
                  //         //                           : AppColors.blueShade2nd),
                  //         //             ),
                  //         //           ),
                  //         //           Gap(10.h)
                  //         //         ],
                  //         //       ),
                  //         //     ),
                  //         //   ),
                  //         // ),
                  //
                  //         Container(
                  //           constraints: BoxConstraints(maxHeight: 350.h),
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
                  //                         controller.filteredClients[index].id;
                  //                     controller.clientNameController.text =
                  //                         controller
                  //                                 .filteredClients[index].name ??
                  //                             '';
                  //                     controller.isclientSelected = true;
                  //                     appController.closeKeyboard();
                  //                   },
                  //                   child: Container(
                  //                     // margin: EdgeInsets.all(2.h),
                  //                     width: double.infinity,
                  //                     padding:  EdgeInsets.all(10),
                  //                     decoration:  BoxDecoration(
                  //                         color: AppColors.white,
                  //                         boxShadow: [
                  //                           BoxShadow(
                  //                               color: AppColors.f9f9f9,
                  //                               spreadRadius: 2,
                  //                               blurRadius: 2)
                  //                         ]),
                  //                     child: Align(
                  //                       alignment: Alignment.centerLeft,
                  //                       child: ListTile(
                  //                         minTileHeight: 40.h,
                  //                         minVerticalPadding: 0.0,
                  //                         contentPadding: EdgeInsets.zero,
                  //                         leading: CircleAvatar(
                  //                           radius: 20.r,
                  //                           backgroundColor: getRandomColor(),
                  //                           child: Text(
                  //                             appController.getFirstLetter(
                  //                               controller
                  //                                   .filteredClients[index].name!,
                  //                             ),
                  //                             style: TextStyles.semiBold(
                  //                               16.sp,
                  //                               fontColor: AppColors.white,
                  //                             ),
                  //                           ),
                  //                           // child: Assets.icons.person
                  //                           //     .svg(height: 20.h, width: 20.w),
                  //                         ),
                  //                         title: Text(
                  //                           controller.filteredClients[index]
                  //                                   .name ??
                  //                               '',
                  //                           style: TextStyles.semiBold(
                  //                             18.sp,
                  //                             fontColor: AppColors.black,
                  //                           ),
                  //                         ),
                  //                         subtitle: Text(
                  //                           controller.filteredClients[index]
                  //                                   .mobileNumber ??
                  //                               '',
                  //                           style: TextStyles.medium(
                  //                             14.sp,
                  //                             fontColor: AppColors.grey616161,
                  //                           ),
                  //                         ),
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
                  Gap(20.h),
                  // if (controller.selectedProducts.isEmpty &&
                  //     controller.productList.isEmpty)
                  //   Padding(
                  //     padding: EdgeInsets.symmetric(horizontal: 20.w),
                  //     child: Text(
                  //       (controller.isSelectInvoice)
                  //           ? 'Invoice Product'
                  //           : 'Add Product',
                  //       style: TextStyles.bold(16.sp),
                  //     ),
                  //   ),
                  // if (controller.selectedProducts.isEmpty &&
                  //     controller.productList.isEmpty)
                  //   Gap(12.h),
                  if (controller.selectedProducts.isEmpty &&
                      controller.productList.isEmpty)
                    (controller.isSelectInvoice)
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CommonTextField(
                                    hintText: (controller
                                            .selectedProducts.isEmpty)
                                        ? 'Add Product'
                                        : 'Products (${controller.selectedProducts.length})',
                                    controller: controller.productController,
                                    readOnly: true,
                                    onTap: () {
                                      controller.setProduct();
                                      Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                                          arguments: 'Delivery');
                                    },
                                    validator: (val) => controller.validator(
                                        'Product', 'Product'),
                                    errorBorderSide:
                                        const BorderSide(color: AppColors.red),
                                    focusedErrorBorderSide:
                                        const BorderSide(color: AppColors.red),
                                    suffixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          height: 60.h,
                                          width: 3.w,
                                          color: AppColors.white,
                                        ),
                                        Gap(8.w),
                                        IconButton(
                                          onPressed: () {
                                            controller.setProduct();
                                            Get.toNamed(
                                                Routes.PRODUCT_LIST_PAGE,
                                                arguments: 'Delivery');
                                          },
                                          icon: CircleAvatar(
                                            radius: 12.5,
                                            backgroundColor:
                                                AppColors().dynamicThemeColor,
                                            child: const Icon(
                                              Icons.add,
                                              color: AppColors.white,
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                        Gap(8.w),
                                      ],
                                    ),
                                  ),
                                ),
                                // Expanded(
                                //   child: Container(
                                //     height: 55,
                                //     width: Get.width,
                                //     decoration: BoxDecoration(
                                //       color: AppColors.f9f9f9,
                                //       borderRadius: BorderRadius.horizontal(
                                //           left: Radius.circular(10.r)),
                                //     ),
                                //     child: Row(
                                //       children: [
                                //         Gap(20.sp),
                                //         Text(
                                //           (controller.selectedProducts.isEmpty)
                                //               ? 'Add Product'
                                //               : 'Products (${controller.selectedProducts.length})',
                                //           style: TextStyles.semiBold(16.sp,
                                //               fontColor: AppColors.grey929da9),
                                //         ),
                                //       ],
                                //     ),
                                //   ),
                                // ),
                                // Gap(3.h),
                                // Container(
                                //   height: 55,
                                //   width: 80.w,
                                //   decoration: BoxDecoration(
                                //     color: AppColors.f9f9f9,
                                //     borderRadius: BorderRadius.horizontal(
                                //         right: Radius.circular(10.r)),
                                //   ),
                                //   child: Center(
                                //     child: IconButton(
                                //       onPressed: () {
                                //         controller.setProduct();
                                //         Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                                //             arguments: 'Delivery');
                                //       },
                                //       icon: Assets.icons.addFill.svg(),
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),

                  if (controller.selectedProducts.isNotEmpty ||
                      controller.productList.isNotEmpty)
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
                          if (!controller.isSelectInvoice)
                            (controller.convertFromInvoice == true)
                                ? const SizedBox.shrink()
                                : TextButton(
                                    onPressed: () {
                                      controller.setProduct();
                                      Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                                          arguments: 'Delivery');
                                    },
                                    child: Container(
                                      height: 35.h,
                                      width: 100.w,
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color: AppColors()
                                                  .dynamicThemeColor),
                                          borderRadius:
                                              BorderRadius.circular(5.r)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.add,
                                            color:
                                                AppColors().dynamicThemeColor,
                                            size: 20.sp,
                                          ),
                                          Gap(5.w),
                                          Text(
                                            'Item',
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                        ],
                      ),
                    ),

                  if (controller.isOpenProduct &&
                          controller.selectedProducts.isNotEmpty ||
                      controller.isOpenProduct &&
                          controller.productList.isNotEmpty)
                    Column(
                      children: [
                        (controller.isSelectInvoice)
                            ? ReorderableListView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.sp, vertical: 10),
                                physics: const NeverScrollableScrollPhysics(),
                                onReorder: (int oldIndex, int newIndex) {
                                  controller.onProductsReorder(
                                      oldIndex, newIndex);
                                },
                                proxyDecorator: (child, index, animation) {
                                  return Material(
                                    borderRadius: BorderRadius.circular(10.r),
                                    color: AppColors.transparent,
                                    child: child,
                                  );
                                },
                                itemCount: controller.productList.length,
                                itemBuilder: (BuildContext context, int index) {
                                  double price = double.parse(
                                      '${controller.productList[index].price}');
                                  return Slidable(
                                    key: ValueKey(
                                        controller.productList[index].product),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.f9f9f9,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      margin:
                                          EdgeInsets.symmetric(vertical: 5.h),
                                      child: (controller.convertFromInvoice ==
                                                  null ||
                                              controller.convertFromInvoice ==
                                                  false)
                                          ? ListTile(
                                              minTileHeight: 55.h,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              leading:
                                                  Assets.icons.burgerIcon.svg(),
                                              title: Text(
                                                controller.productList[index]
                                                        .product ??
                                                    '',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                              subtitle: Text(
                                                '${controller.productList[index].quantity} X ${moneyFormatter(double.parse(price.toString()))}',
                                                // '${controller.productList[index].quantity} X ${double.parse(price.toString()).toStringAsFixed(2)}',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                              trailing: Text(
                                                moneyFormatter((double.parse(
                                                        '${controller.productList[index].quantity}') *
                                                    price)),
                                                // (double.parse(
                                                //             '${controller.productList[index].quantity}') *
                                                //         price)
                                                //     .toStringAsFixed(2),
                                                style: TextStyles.bold(16.sp,
                                                    fontColor: AppColors.black),
                                              ),
                                            )
                                          : ListTile(
                                              minTileHeight: 55.h,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              leading:
                                                  Assets.icons.burgerIcon.svg(),
                                              title: Text(
                                                controller.productList[index]
                                                        .product ??
                                                    '',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                              subtitle: Text(
                                                'Qty',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                              trailing: Text(
                                                controller.convertFromInvoice ==
                                                        false
                                                    ? (controller
                                                                .selectedProducts[
                                                                    index]
                                                                .selectedQuantity! *
                                                            price)
                                                        .toStringAsFixed(2)
                                                    : '${controller.selectedProducts[index].selectedQuantity}',
                                                style: TextStyles.bold(16.sp,
                                                    fontColor: AppColors.black),
                                              ),
                                            ),
                                    ),
                                  );
                                },
                              ) /*ListView.separated(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.sp,
                                ),
                                itemBuilder: (context, index) {
                                  double price = double.parse(
                                      '${controller.productList[index].price}');
                                  return Slidable(
                                    // key:  ValueKey(0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.f9f9f9,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: (controller.convertFromInvoice ==
                                                  null ||
                                              controller.convertFromInvoice ==
                                                  false)
                                          ? ListTile(
                                              minTileHeight: 55.h,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              leading:
                                                  Assets.icons.burgerIcon.svg(),
                                              title: Text(
                                                controller.productList[index]
                                                        .product ??
                                                    '',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                              subtitle: Text(
                                                '${controller.productList[index].quantity} X ${double.parse(price.toString()).toStringAsFixed(2)}',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                              trailing: Text(
                                                (double.parse(
                                                            '${controller.productList[index].quantity}') *
                                                        price)
                                                    .toStringAsFixed(2),
                                                style: TextStyles.bold(16.sp,
                                                    fontColor: AppColors.black),
                                              ),
                                            )
                                          : ListTile(
                                              minTileHeight: 55.h,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              leading:
                                                  Assets.icons.burgerIcon.svg(),
                                              title: Text(
                                                controller.productList[index]
                                                        .product ??
                                                    '',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                              subtitle: Text(
                                                'Qty',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                              trailing: Text(
                                                controller.convertFromInvoice ==
                                                        false
                                                    ? (controller
                                                                .selectedProducts[
                                                                    index]
                                                                .selectedQuantity! *
                                                            price)
                                                        .toStringAsFixed(2)
                                                    : '${controller.selectedProducts[index].selectedQuantity}',
                                                style: TextStyles.bold(16.sp,
                                                    fontColor: AppColors.black),
                                              ),
                                            ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) => Gap(10.h),
                                itemCount: controller.productList.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                              )*/
                            : ReorderableListView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.sp, vertical: 10),
                                physics: const NeverScrollableScrollPhysics(),
                                onReorder: (int oldIndex, int newIndex) {
                                  controller.onSelectedProductsReorder(
                                      oldIndex, newIndex);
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
                                  if (controller
                                          .selectedProducts[index].taxes !=
                                      null) {
                                    for (var element in controller
                                        .selectedProducts[index].taxes!) {
                                      tax += element.value ?? 0.0;
                                    }
                                  }

                                  bool isDiscountTypePercentage = false;
                                  double discount = 0.0;
                                  num discountPr = 0.0;
                                  if (controller
                                          .selectedProducts[index].discount !=
                                      null) {
                                    if (controller.selectedProducts[index]
                                            .discount!.type ==
                                        'percentage') {
                                      isDiscountTypePercentage = true;
                                      discountPr = controller
                                              .selectedProducts[index]
                                              .discount
                                              ?.value ??
                                          0.0;
                                      discount = ((double.parse(controller
                                                  .selectedProducts[index]
                                                  .basePrice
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
                                  return Container(
                                    key: ValueKey(
                                        controller.selectedProducts[index].id),
                                    margin: EdgeInsets.symmetric(vertical: 5.h),
                                    decoration: BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: (controller.convertFromInvoice ==
                                                null ||
                                            controller.convertFromInvoice ==
                                                false)
                                        ? GestureDetector(
                                            onTap: () {
                                              Get.to(
                                                () => ProductDetailsView(
                                                  product: controller
                                                      .selectedProducts[index],
                                                  page: 'Delivery',
                                                ),
                                              );
                                            },
                                            child: Container(
                                              // height: 86.h,
                                              decoration: BoxDecoration(
                                                color: AppColors.f9f9f9,
                                                borderRadius:
                                                    BorderRadius.circular(10.r),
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          height: 28.h,
                                                          width: 90.w,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors()
                                                                .dynamicThemeColor
                                                                .withOpacity(
                                                                    0.2),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          10.r),
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      10.r),
                                                            ),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              '${controller.selectedProducts[index].quantity?.toInt() ?? 0} ${controller.selectedProducts[index].unit?.symbol ?? 'PCS'}',
                                                              style: TextStyles
                                                                  .semiBold(
                                                                      15.sp,
                                                                      fontColor:
                                                                          AppColors()
                                                                              .dynamicThemeColor),
                                                            ),
                                                          ),
                                                        ),
                                                        Gap(5.h),
                                                        Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 10.w),
                                                          child: Text(
                                                            controller
                                                                    .selectedProducts[
                                                                        index]
                                                                    .title ??
                                                                '',
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyles
                                                                .semiBold(
                                                                    16.sp),
                                                          ),
                                                        ),
                                                        Gap(2.h),
                                                        Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 5.w),
                                                          child: Row(
                                                            children: [
                                                              Expanded(
                                                                flex: 2,
                                                                child: Text(
                                                                  'Qty X Rate',
                                                                  style: TextStyles.medium(
                                                                      14.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .grey929da9),
                                                                ),
                                                              ),
                                                              Expanded(
                                                                flex: 3,
                                                                child: Text(
                                                                  '${controller.selectedProducts[index].selectedQuantity} X ${moneyFormatter(double.parse(controller.selectedProducts[index].basePrice?.toString() ?? '0.0'))}',
                                                                  style: TextStyles.medium(
                                                                      14.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .grey929da9),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        if (tax != 0.0)
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 5.w,
                                                                    top: 2.h),
                                                            child: Row(
                                                              children: [
                                                                Expanded(
                                                                  flex: 2,
                                                                  child: Text(
                                                                    'Tax',
                                                                    style: TextStyles.medium(
                                                                        14.sp,
                                                                        fontColor:
                                                                            AppColors.grey929da9),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  flex: 3,
                                                                  child: Text(
                                                                    '$tax% = ${((double.parse(controller.selectedProducts[index].basePrice.toString()) * (tax / 100)) * double.parse(controller.selectedProducts[index].selectedQuantity?.toString() ?? '0')).toStringAsFixed(2)}',
                                                                    style: TextStyles.medium(
                                                                        14.sp,
                                                                        fontColor:
                                                                            AppColors.grey929da9),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        if (discount != 0.0)
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 5.w,
                                                                    top: 2.h),
                                                            child: Row(
                                                              children: [
                                                                Expanded(
                                                                  flex: 2,
                                                                  child: Text(
                                                                    'Discount',
                                                                    style: TextStyles.medium(
                                                                        14.sp,
                                                                        fontColor:
                                                                            AppColors.grey929da9),
                                                                  ),
                                                                ),
                                                                if (isDiscountTypePercentage)
                                                                  Expanded(
                                                                    flex: 3,
                                                                    child: Text(
                                                                      '$discountPr% = ${(discount * double.parse(controller.selectedProducts[index].selectedQuantity?.toString() ?? '0')).toStringAsFixed(2)}',
                                                                      style: TextStyles.medium(
                                                                          14.sp,
                                                                          fontColor:
                                                                              AppColors.grey929da9),
                                                                    ),
                                                                  ),
                                                                if (!isDiscountTypePercentage)
                                                                  Expanded(
                                                                    flex: 3,
                                                                    child: Text(
                                                                      (discount *
                                                                              double.parse(controller.selectedProducts[index].selectedQuantity?.toString() ??
                                                                                  '0'))
                                                                          .toStringAsFixed(
                                                                              2),
                                                                      style: TextStyles.medium(
                                                                          14.sp,
                                                                          fontColor:
                                                                              AppColors.grey929da9),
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
                                                  //             .selectedProducts[
                                                  //                 index]
                                                  //             .selectedQuantity! *
                                                  //         double.parse(price
                                                  //             .toString()))),
                                                  //     // (controller
                                                  //     //             .selectedProducts[
                                                  //     //                 index]
                                                  //     //             .selectedQuantity! *
                                                  //     //         double.parse(price
                                                  //     //             .toString()))
                                                  //     //     .toStringAsFixed(2),
                                                  //     style: TextStyles.bold(
                                                  //         16.sp,
                                                  //         fontColor:
                                                  //             AppColors.black),
                                                  //     maxLines: 2,
                                                  //     textAlign: TextAlign.end,
                                                  //     overflow:
                                                  //         TextOverflow.ellipsis,
                                                  //   ),
                                                  // ),
                                                  // Gap(12.w),
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Gap(15.h),
                                                        Text(
                                                          '${appController.currencySymbolOnly} ${moneyFormatter((controller.selectedProducts[index].selectedQuantity! * double.parse(price.toString())))}',
                                                          style: TextStyles.bold(
                                                              16.sp,
                                                              fontColor:
                                                                  AppColors
                                                                      .black),
                                                          maxLines: 2,
                                                          textAlign:
                                                              TextAlign.end,
                                                          overflow: TextOverflow
                                                              .ellipsis,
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
                                                              appController
                                                                  .showToast(
                                                                      'Product is deleted');
                                                            }
                                                          },
                                                          svgRemove: Assets
                                                              .icons.delete
                                                              .svg(),
                                                          totalQty: controller
                                                                  .selectedProducts[
                                                                      index]
                                                                  .quantity
                                                                  ?.toInt() ??
                                                              0,
                                                          onQtyChanged:
                                                              (p0, totalQty) {
                                                            if (appController
                                                                .businessProducts
                                                                .any((e) =>
                                                                    e.id ==
                                                                    controller
                                                                        .selectedProducts[
                                                                            index]
                                                                        .id)) {
                                                              if (p0 == 0) {
                                                                controller
                                                                    .selectedProducts
                                                                    .removeWhere((val) =>
                                                                        val.id ==
                                                                        controller
                                                                            .selectedProducts[index]
                                                                            .id);
                                                                controller
                                                                    .update();
                                                              } else {
                                                                if (p0 >
                                                                    totalQty) {
                                                                  controller.openBatchBottomSheet(
                                                                      controller
                                                                              .selectedProducts[
                                                                          index],
                                                                      p0);
                                                                } else {
                                                                  controller
                                                                      .selectedProducts[
                                                                          index]
                                                                      .selectedQuantity = p0;
                                                                  controller
                                                                      .update();
                                                                }
                                                              }
                                                              controller
                                                                  .calculationProductSubTotal();
                                                            } else {
                                                              appController
                                                                  .showToast(
                                                                      'Product is deleted');
                                                            }
                                                          },
                                                          initialValue: controller
                                                              .selectedProducts[
                                                                  index]
                                                              .selectedQuantity,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Gap(12.w),
                                                ],
                                              ),
                                            ),
                                          )
                                        : ListTile(
                                            minTileHeight: 55.h,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            leading:
                                                Assets.icons.burgerIcon.svg(),
                                            title: Text(
                                              controller.selectedProducts[index]
                                                      .title ??
                                                  '',
                                              style: TextStyles.semiBold(16.sp),
                                            ),
                                            subtitle: Text(
                                              'Qty',
                                              style: TextStyles.semiBold(16.sp,
                                                  fontColor:
                                                      AppColors.grey929da9),
                                            ),
                                            trailing: Text(
                                              controller.convertFromInvoice ==
                                                      false
                                                  ? (controller
                                                              .selectedProducts[
                                                                  index]
                                                              .selectedQuantity! *
                                                          price)
                                                      .toStringAsFixed(2)
                                                  : '${controller.selectedProducts[index].selectedQuantity}',
                                              style: TextStyles.bold(16.sp,
                                                  fontColor: AppColors.black),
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
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: (controller.convertFromInvoice ==
                                                null ||
                                            controller.convertFromInvoice ==
                                                false)
                                        ? GestureDetector(
                                            onTap: () {
                                              Get.to(
                                                () => ProductDetailsView(
                                                  product: controller
                                                      .selectedProducts[index],
                                                  page: 'Delivery',
                                                ),
                                              );
                                            },
                                            child: Container(
                                              // height: 86.h,
                                              decoration: BoxDecoration(
                                                color: AppColors.f9f9f9,
                                                borderRadius:
                                                    BorderRadius.circular(10.r),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Gap(10),
                                                  Assets.icons.burgerIcon.svg(),
                                                  const Gap(10),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          height: 28.h,
                                                          width: 90.w,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors()
                                                                .dynamicThemeColor
                                                                .withOpacity(
                                                                    0.2),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          10.r),
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      10.r),
                                                            ),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              '${controller.selectedProducts[index].quantity?.toInt() ?? 0} ${controller.selectedProducts[index].unit?.symbol ?? 'PCS'}',
                                                              style: TextStyles
                                                                  .semiBold(
                                                                      15.sp,
                                                                      fontColor:
                                                                          AppColors()
                                                                              .dynamicThemeColor),
                                                            ),
                                                          ),
                                                        ),
                                                        Gap(5.h),
                                                        Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 10.w),
                                                          child: Text(
                                                            controller
                                                                    .selectedProducts[
                                                                        index]
                                                                    .title ??
                                                                '',
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyles
                                                                .semiBold(
                                                                    16.sp),
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 10.w),
                                                          child: Text(
                                                            '${controller.selectedProducts[index].selectedQuantity} X ${double.parse(price.toString()).toStringAsFixed(2)}',
                                                            style: TextStyles
                                                                .semiBold(16.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .grey929da9),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Gap(10.w),
                                                  Expanded(
                                                    child: Text(
                                                      (controller
                                                                  .selectedProducts[
                                                                      index]
                                                                  .selectedQuantity! *
                                                              double.parse(price
                                                                  .toString()))
                                                          .toStringAsFixed(2),
                                                      style: TextStyles.bold(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.black),
                                                      maxLines: 2,
                                                      textAlign: TextAlign.end,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  Gap(12.w),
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
                                                    svgRemove: Assets
                                                        .icons.delete
                                                        .svg(),
                                                    totalQty: controller
                                                            .selectedProducts[
                                                                index]
                                                            .quantity
                                                            ?.toInt() ??
                                                        0,
                                                    onQtyChanged:
                                                        (p0, totalQty) {
                                                      if (appController
                                                          .businessProducts
                                                          .any((e) =>
                                                              e.id ==
                                                              controller
                                                                  .selectedProducts[
                                                                      index]
                                                                  .id)) {
                                                        if (p0 == 0) {
                                                          controller
                                                              .selectedProducts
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
                                                            .calculationProductSubTotal();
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
                                          )
                                        : ListTile(
                                            minTileHeight: 55.h,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            leading:
                                                Assets.icons.burgerIcon.svg(),
                                            title: Text(
                                              controller.selectedProducts[index]
                                                      .title ??
                                                  '',
                                              style: TextStyles.semiBold(16.sp),
                                            ),
                                            subtitle: Text(
                                              'Qty',
                                              style: TextStyles.semiBold(16.sp,
                                                  fontColor:
                                                      AppColors.grey929da9),
                                            ),
                                            trailing: Text(
                                              controller.convertFromInvoice ==
                                                      false
                                                  ? (controller
                                                              .selectedProducts[
                                                                  index]
                                                              .selectedQuantity! *
                                                          price)
                                                      .toStringAsFixed(2)
                                                  : '${controller.selectedProducts[index].selectedQuantity}',
                                              style: TextStyles.bold(16.sp,
                                                  fontColor: AppColors.black),
                                            ),
                                          ),
                                  );
                                },
                                separatorBuilder: (context, index) => Gap(10.h),
                                itemCount: controller.selectedProducts.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                              ),*/
                        Gap(10.h),
                        if (controller.selectedProducts.isNotEmpty ||
                            controller.productList.isNotEmpty)
                          if (controller.convertFromInvoice == null ||
                              controller.convertFromInvoice == false)
                            Column(
                              children: [
                                Container(
                                  height: 55,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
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
                                            '${appController.currencySymbolOnly}${moneyFormatter(controller.totalProductSubTotal)}',
                                            // '${appController.currencySymbolOnly}${controller.totalProductSubTotal.toStringAsFixed(2)}',
                                            style: TextStyles.bold(16.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor),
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
                      ],
                    ),

                  /// == == == MORE == == ==
                  /*    if (!controller.isOpenMore)
                    TextButton(
                      onPressed: () {
                        controller.isOpenMore = !controller.isOpenMore;
                        controller.update();
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(
                              Icons.add,
                              color: AppColors().dynamicThemeColor,
                              size: 22.sp,
                            ),
                            Text(
                              'More',
                              style: TextStyles.medium(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (controller.isOpenMore)*/
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (controller.selectedProducts.isNotEmpty)
                        if (controller.convertFromInvoice == false) Gap(20.sp),
                      Gap(20.h),
                      /*Padding(
                          padding: EdgeInsets.only(left: 20.w, right: 5.w),
                          child:
                              Text('Add Photo', style: TextStyles.bold(16.sp)),
                        ),
                        Gap(12.h),
                        GetBuilder<CreateDeliveryNotePageController>(
                          builder: (controller) => Padding(
                              padding:
                                  EdgeInsets.only(left: 20.sp, right: 20.sp),
                              child: GestureDetector(
                                onTap: () async {
                                  controller.photoEditingController.text =
                                      (await FileService
                                              .pickFileBottomsheet()) ??
                                          '';
                                  controller.update();
                                },
                                child: Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 15.sp),
                                    height: 55.h,
                                    width: Get.width,
                                    alignment: Alignment.centerLeft,
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      border: Border.all(
                                          width: 1,
                                          color: const Color(0xffD8DDE3)),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.r)),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Assets.icons.attachPhoto.svg(
                                            height: 18.w,
                                            width: 18.w,
                                            colorFilter: ColorFilter.mode(
                                              AppColors().dynamicThemeColor,
                                              BlendMode.srcIn,
                                            )),
                                        Gap(20.w),
                                        Expanded(
                                          child: Text(
                                            (controller.photoEditingController
                                                    .text.isEmpty)
                                                ? 'Attach photo'
                                                : controller
                                                    .photoEditingController
                                                    .text,
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor: (controller
                                                        .photoEditingController
                                                        .text
                                                        .isEmpty)
                                                    ? AppColors.b4b4b4
                                                    : AppColors.black),
                                            maxLines: 2,
                                            overflow: TextOverflow.clip,
                                          ),
                                        ),
                                        (controller.photoEditingController.text
                                                .isNotEmpty)
                                            ? IconButton(
                                                onPressed: () {
                                                  controller
                                                      .photoEditingController
                                                      .clear();
                                                  controller.update();
                                                },
                                                iconSize: 22.sp,
                                                icon: const Icon(
                                                  Icons.cancel,
                                                  color: AppColors.red,
                                                ),
                                              )
                                            : const SizedBox.shrink(),
                                      ],
                                    )),
                              )),
                        ),
                        Gap(12.h),*/
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.sp),
                        child: Text(
                          'Note',
                          style: TextStyles.bold(16.sp),
                        ),
                      ),
                      Gap(12.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: CommonTextField(
                          controller: controller.addNoteEditingController,
                          hintText: 'Enter Note',
                          textInputAction: TextInputAction.newline,
                          keyboardType: TextInputType.multiline,
                        ),
                      ),
                      Gap(12.h),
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
                      //         'Customize ',
                      //         style: TextStyles.medium(16.sp,
                      //             fontColor: AppColors()
                      //                 .dynamicThemeColor),
                      //       ),
                      //       Gap(10.w),
                      //     ],
                      //   ),
                      // ),
                    ],
                  )
                  // Gap(50.h),
                ],
              ),
            ),
            bottomNavigationBar: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // TutorialVideoWidget(
                  //   onTap: () {},
                  //   text: 'How to create Delivery Note in Mint Invoice App?',
                  // ),
                  Padding(
                    padding: EdgeInsets.all(20.h),
                    child: CommonButton(
                      widget: Text(
                        (controller.isDeliveryNoteUpdate == true)
                            ? controller.deliveryNoteStatus == 'Draft'
                                ? 'Save'
                                : 'Update'
                            : 'Save',
                        style: TextStyles.semiBold(20.sp,
                            fontColor: AppColors.white),
                      ),
                      onPressed: () {
                        FirebaseEvents.setFirebaseEvent(
                            'save_delivery_note', {});
                        if (controller.formKey.currentState!.validate()) {
                          if (controller.isDeliveryNoteUpdate == true) {
                            controller.onPressedupdateDeliveryNote(pl, context,
                                deliveryStatus: controller.deliveryNoteStatus);
                          } else {
                            controller.onPressedSaveDeliveryNote(context, pl);
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void showCustomizationBottomSheet(
      BuildContext context, CreateDeliveryNotePageController controller) {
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
