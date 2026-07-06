part of 'create_purchase_record_page_view.dart';

class PurchaseRecordCreateView extends StatefulWidget {
  final PurchaseData? argData;
  final bool convertFromEstimate;
  final EstimateData? estimateData;
  final int? receivedTemplateId;

  const PurchaseRecordCreateView({
    super.key,
    this.argData,
    this.convertFromEstimate = false,
    this.estimateData,
    this.receivedTemplateId,
  });

  @override
  State<PurchaseRecordCreateView> createState() =>
      _PurchaseRecordCreateViewState();
}

class _PurchaseRecordCreateViewState extends State<PurchaseRecordCreateView> {
  CreatePurchaseRecordPageController controller = Get.find();

  // setAllFeilds() {
  //   if (widget.argData != null) {
  //     controller.setAllCreatePurchaseData(widget.argData);
  //   }
  // }

  @override
  void initState() {
    // setAllFeilds();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<CreatePurchaseRecordPageController>(initState: (state) {
      controller.receivedTemplateId = widget.receivedTemplateId;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (widget.convertFromEstimate == false && widget.argData != null) {
          controller.setAllCreatePurchaseData(widget.argData, pl);
        }
        if (widget.convertFromEstimate == true) {
          controller.setDataFromEstimate(widget.estimateData!, pl);
        }
      });
    }, builder: (ctrl) {
      return GestureDetector(
        onTap: appController.closeKeyboard,
        child: WillPopScope(
          onWillPop: () async {
            return controller.showDraftBottomsheet(
                pl, /*widget.argData?.id ?? '',*/ context);
          },
          child: Scaffold(
              appBar: AppBar(
                shape: const Border(
                    bottom:
                        BorderSide(color: AppColors.appbarBorder, width: 3)),
                scrolledUnderElevation: 0,
                leading: InkWell(
                  child: Center(child: Assets.icons.backArrow.svg()),
                  onTap: () async {
                    (controller.purchaseOrderStatus == 'Draft' ||
                            controller.purchaseOrderStatus == null ||
                            controller.convertFromEstimate == true)
                        ? controller.showDraftBottomsheet(
                            pl, /*widget.argData?.id ?? '',*/ context)
                        : await adService.showInterAds(() {
                            controller.onBackPressed();
                          }, AdsLabel.purchaseOrderIntrestitial);
                  },
                  // onTap: () {
                  //   controller.onBackPressed();
                  //   Get.back();
                  // },
                ),
                title: Text(
                  'Purchase Order',
                  style: TextStyles.semiBold(22.sp,
                      fontColor: AppColors.blueShade2nd),
                ),
                centerTitle: false,
                actions: [
                  GestureDetector(
                    onTap: () {
                      Get.dialog(
                        HelpVideoDialog(
                          videoId: firebaseRemoteConfigService
                                  .getYouTubeVideoId()
                                  .createNewPurchaseOrder ??
                              youtubePlaceHolderId,
                          subTitleText: 'How to create a Purchase Order ?',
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
                        await controller.previewDraftPurchaseOrder(pl);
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
              ),
              // bottomNavigationBar: Column(
              //   mainAxisSize: MainAxisSize.min,
              //   children: [
              //     // TutorialVideoWidget(
              //     //   onTap: () {},
              //     //   text: 'How to create Purchase Order in Mint Invoice App?',
              //     // ),
              //     Padding(
              //       padding: EdgeInsets.all(20.h),
              //       child: CommonButton(
              //           widget: Text(
              //             widget.argData != null
              //                 ? widget.convertFromEstimate == false
              //                     ? 'Update'
              //                     : 'Save'
              //                 : 'Save',
              //             style: TextStyles.semiBold(
              //               20.sp,
              //               fontColor: AppColors.white,
              //             ),
              //           ),
              //           // widget: Text(
              //           //   widget.argData != null
              //           //       ? widget.convertFromEstimate == true
              //           //           ? 'Save'
              //           //           : 'Update'
              //           //       : 'Save',
              //           //   style: TextStyles.semiBold(
              //           //     20.sp,
              //           //     fontColor: AppColors.white,
              //           //   ),
              //           // ),

              //           onPressed: () {
              //             if (controller.formKey.currentState!.validate()) {
              //               if (widget.argData != null) {
              //                 if (widget.convertFromEstimate == false) {
              //                   controller.updatePurchaseRecord(
              //                     widget.argData?.id ?? '',
              //                     pl,
              //                   );
              //                 } else {
              //                   controller.createPurchaseRecord(context, pl);
              //                 }
              //               } else {
              //                 controller.createPurchaseRecord(context, pl);
              //               }
              //             }
              //           }),
              //     ),
              //   ],
              // ),
              bottomNavigationBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // TutorialVideoWidget(
                  //   onTap: () {},
                  //   text: 'How to create Invoice in Mint Invoice App?',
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
                                '${appController.currencySymbol} ${moneyFormatter(controller.discountAndChargeValue['totalBalanceAmount'] ?? 0)}',
                                // '${appController.currencySymbol} ${controller.discountAndChargeValue['totalBalanceAmount']?.toStringAsFixed(2) ?? 0}',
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
                          ),
                        ),
                      )),
                      Expanded(
                          child: InkWell(
                        onTap: () async {
                          if (controller.formKey.currentState!.validate()) {
                            if (widget.argData != null) {
                              if (widget.convertFromEstimate == false) {
                                await adService.showInterAds(() async {
                                  await controller.updatePurchaseRecord(
                                    widget.argData?.id ?? '',
                                    pl,
                                  );
                                }, AdsLabel.purchaseOrderIntrestitial);
                              } else {
                                await adService.showInterAds(() async {
                                  await controller.createPurchaseRecord(
                                      context, pl);
                                }, AdsLabel.purchaseOrderIntrestitial);
                              }
                            } else {
                              await adService.showInterAds(() async {
                                await controller.createPurchaseRecord(
                                    context, pl);
                              }, AdsLabel.purchaseOrderIntrestitial);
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
                                  widget.argData != null
                                      ? widget.convertFromEstimate == false
                                          ? 'Update'
                                          : 'Generate'
                                      : 'Generate',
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
                ],
              ),
              body: Form(
                key: controller.formKey,
                child: ListView(
                  controller: controller.scrollController,
                  children: [
                    Gap(15.sp),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Text(
                        'Purchase Details',
                        style: TextStyles.semiBold(16.sp),
                      ),
                    ),
                    Gap(12.sp),
                    GestureDetector(
                      onTap: controller.editPurchaseRecordNumber,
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
                                Text(
                                  '${controller.purchaseRecordNumberPrefix} ${controller.purchaseRecordNumber}',
                                  style: TextStyles.semiBold(
                                    16.sp,
                                    fontColor: AppColors().dynamicThemeColor,
                                    decoration: TextDecoration.underline,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Gap(3.sp),
                                Row(children: [
                                  Text(
                                    DateFormat('yMMMMd').format(
                                        controller.purchaseRecordDate ??
                                            DateTime.now()),
                                    style: TextStyles.medium(16.sp,
                                        fontColor: AppColors.grey929da9),
                                  ),
                                  if (controller.dueDate != null) ...[
                                    Text(
                                      '- ${controller.dueDate!.difference(controller.purchaseRecordDate ?? DateTime.now()).inDays} day(s) to due',
                                      style: TextStyles.medium(16.sp,
                                          fontColor: AppColors.grey929da9),
                                    )
                                  ]
                                ]),
                              ],
                            ),
                            // TextButton(
                            //   onPressed: controller.pickDueDate,
                            //   child: Assets.icons.icCalender
                            //       .svg(height: 30.h, width: 30.w),
                            // )
                            TextButton(
                              onPressed: controller.editPurchaseRecordNumber,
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
                    // Gap(20.sp),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //   child: Text(
                    //     'Business Info',
                    //     style: TextStyles.semiBold(16.sp),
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

                    Gap(20.sp),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Text(
                        'Supplier Name',
                        style: TextStyles.semiBold(16.sp),
                      ),
                    ),
                    Gap(12.sp),
                    (controller.selectedsupplierId == null)
                        ? Container(
                            color: AppColors.f9f9f9,
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: CommonButton(
                              radius: 50.r,
                              onPressed: () {
                                controller.showSupplierSheet();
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
                                    'Add Supplier',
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
                                    hintText: 'Add Supplier',
                                    onChanged: (p0) {
                                      controller.issupplierSelected = false;
                                      controller.update();
                                      if (controller.selectedsupplierId !=
                                          null) {
                                        controller.selectedsupplierId = null;
                                        controller.supplierNameController
                                            .clear();
                                      }
                                    },
                                    readOnly: true,
                                    onTap: () {
                                      controller.showSupplierSheet();
                                    },
                                    controller:
                                        controller.supplierNameController,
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
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                    // if (controller.supplierNameController.text.isNotEmpty &&
                    //     controller.issupplierSelected == false)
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
                    //         //   onTap: controller.filteredSupplier.isEmpty
                    //         //       ? () async {
                    //         //           await Get.to(() => CreateSupplierPageView(
                    //         //               fromAdd: true,
                    //         //               argData: SupplierData(
                    //         //                 name: controller
                    //         //                     .supplierNameController.text,
                    //         //               )));
                    //         //           controller.supplierNameController.clear();
                    //         //           controller.update();
                    //         //         }
                    //         //       : null,
                    //         //   child: Container(
                    //         //     height: 50,
                    //         //     width: Get.width,
                    //         //     margin: EdgeInsets.only(bottom: 2.sp),
                    //         //     padding:  EdgeInsets.all(10),
                    //         //     decoration: BoxDecoration(
                    //         //       color: controller.filteredSupplier.isEmpty
                    //         //           ? AppColors().dynamicThemeColor.withOpacity(.1)
                    //         //           : AppColors.white,
                    //         //       borderRadius: BorderRadius.only(
                    //         //         topLeft: Radius.circular(10.r),
                    //         //         topRight: Radius.circular(10.r),
                    //         //         bottomLeft:
                    //         //             controller.filteredSupplier.isEmpty
                    //         //                 ? Radius.circular(10.r)
                    //         //                 : Radius.circular(0.r),
                    //         //         bottomRight:
                    //         //             controller.filteredSupplier.isEmpty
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
                    //         //               'Add details for ${controller.supplierNameController.text}',
                    //         //               style: TextStyles.semiBold(16.sp,
                    //         //                   fontColor: controller
                    //         //                           .filteredSupplier.isEmpty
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
                    //
                    //         Container(
                    //           constraints:  BoxConstraints(maxHeight: 350),
                    //           child: Scrollbar(
                    //             child: ListView.separated(
                    //               padding: EdgeInsets.zero,
                    //               shrinkWrap: true,
                    //               separatorBuilder:
                    //                   (BuildContext context, int index) =>
                    //                       Gap(1.sp),
                    //               itemCount: controller.filteredSupplier.length,
                    //               itemBuilder:
                    //                   (BuildContext context, int index) {
                    //                 return InkWell(
                    //                   onTap: () {
                    //                     controller.selectedsupplierId =
                    //                         controller
                    //                             .filteredSupplier[index].id!;
                    //                     controller.supplierNameController.text =
                    //                         controller
                    //                             .filteredSupplier[index].name!;
                    //                     controller.issupplierSelected = true;
                    //                     appController.closeKeyboard();
                    //                     controller.update();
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
                    //                                   .filteredSupplier[index]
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
                    //                           controller.filteredSupplier[index]
                    //                               .name!,
                    //                           style: TextStyles.semiBold(
                    //                             18.sp,
                    //                             fontColor: AppColors.black,
                    //                           ),
                    //                         ),
                    //                         subtitle: Text(
                    //                           controller.filteredSupplier[index]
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
                    if (controller.selectedProducts.isEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Gap(20.sp),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            child: Text(
                              'Add Product',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ),
                          Gap(12.sp),
                          Container(
                            color: AppColors.f9f9f9,
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: CommonButton(
                              radius: 50.r,
                              onPressed: () {
                                controller.setProduct();
                                Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                                    arguments: 'Purchase');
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
                          //           hintText: (controller
                          //                   .selectedProducts.isEmpty)
                          //               ? 'Add Product'
                          //               : 'Products (${controller.selectedProducts.length})',
                          //           controller: controller.productController,
                          //           readOnly: true,
                          //           onTap: () {
                          //             controller.setProduct();
                          //             Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                          //                 arguments: 'Purchase');
                          //           },
                          //           validator: (val) => controller.validator(
                          //               'Product', 'Product'),
                          //           errorBorderSide:
                          //               const BorderSide(color: AppColors.red),
                          //           focusedErrorBorderSide:
                          //               const BorderSide(color: AppColors.red),
                          //           suffixIcon: Row(
                          //             mainAxisSize: MainAxisSize.min,
                          //             children: [
                          //               IconButton(
                          //                 onPressed: () {
                          //                   controller.setProduct();
                          //                   Get.toNamed(
                          //                       Routes.PRODUCT_LIST_PAGE,
                          //                       arguments: 'Purchase');
                          //                 },
                          //                 icon: CircleAvatar(
                          //                   radius: 12.5,
                          //                   backgroundColor:
                          //                       AppColors().dynamicThemeColor,
                          //                   child: const Icon(
                          //                     Icons.add,
                          //                     color: AppColors.white,
                          //                     size: 18,
                          //                   ),
                          //                 ),
                          //               ),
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
                          //       //             arguments: 'Purchase');
                          //       //       },
                          //       //       icon: Assets.icons.addFill.svg(),
                          //       //     ),
                          //       //   ),
                          //       // ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),

                    if (controller.selectedProducts.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 7.w),
                        child: Column(
                          children: [
                            Gap(10.h),
                            Row(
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
                                        arguments: 'Purchase');
                                  },
                                  child: Container(
                                    height: 35.h,
                                    width: 100.w,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color:
                                                AppColors().dynamicThemeColor),
                                        borderRadius:
                                            BorderRadius.circular(5.r)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                              fontColor: AppColors()
                                                  .dynamicThemeColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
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
                              num purchasePrice = 0.0;
                              purchasePrice = controller
                                      .selectedProducts[index].purchasePrice
                                      ?.toDouble() ??
                                  0;
                              return GestureDetector(
                                key: ValueKey(
                                    controller.selectedProducts[index].id),
                                onTap: () {
                                  Get.to(
                                    () => ProductDetailsView(
                                      product:
                                          controller.selectedProducts[index],
                                      page: 'Purchase',
                                    ),
                                  );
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
                                                'Qty : ${controller.selectedProducts[index].selectedQuantity}',
                                                // '${controller.selectedProducts[index].selectedQuantity} X ${moneyFormatter(purchasePrice)}',
                                                style: TextStyles.medium(14.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                            ),
                                            Gap(5.h)
                                          ],
                                        ),
                                      ),
                                      Gap(10.w),
                                      Expanded(
                                        child: Text(
                                          moneyFormatter((controller
                                                  .selectedProducts[index]
                                                  .selectedQuantity! *
                                              double.parse(
                                                  purchasePrice.toString()))),
                                          // (controller.selectedProducts[index]
                                          //             .selectedQuantity! *
                                          //         double.parse(
                                          //             purchasePrice.toString()))
                                          //     .toStringAsFixed(2),
                                          style: TextStyles.bold(16.sp,
                                              fontColor: AppColors.black),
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
                                              controller.selectedProducts[index]
                                                  .selectedQuantity = p0;
                                              controller.update();
                                              // if (p0 > totalQty) {
                                              //   controller.openBatchBottomSheet(
                                              //       controller.selectedProducts[
                                              //           index],
                                              //       p0);
                                              // } else {
                                              //   controller
                                              //       .selectedProducts[index]
                                              //       .selectedQuantity = p0;
                                              //   controller.update();
                                              // }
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
                              );
                            },
                          ),
                          /*ListView.separated(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.sp, vertical: 10),
                            itemBuilder: (context, index) {
                              num purchasePrice = 0.0;
                              purchasePrice = controller
                                      .selectedProducts[index].purchasePrice
                                      ?.toDouble() ??
                                  0;
                              return GestureDetector(
                                onTap: () {
                                  Get.to(
                                    () => ProductDetailsView(
                                      product:
                                          controller.selectedProducts[index],
                                      page: 'Purchase',
                                    ),
                                  );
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
                                                '${controller.selectedProducts[index].selectedQuantity} X ${double.parse(purchasePrice.toString()).toStringAsFixed(2)}',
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
                                                      purchasePrice.toString()))
                                              .toStringAsFixed(2),
                                          style: TextStyles.bold(16.sp,
                                              fontColor: AppColors.black),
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
                                              controller.selectedProducts[index]
                                                  .selectedQuantity = p0;
                                              controller.update();
                                              // if (p0 > totalQty) {
                                              //   controller.openBatchBottomSheet(
                                              //       controller.selectedProducts[
                                              //           index],
                                              //       p0);
                                              // } else {
                                              //   controller
                                              //       .selectedProducts[index]
                                              //       .selectedQuantity = p0;
                                              //   controller.update();
                                              // }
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
                              );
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
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 20),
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
                                        '${appController.currencySymbolOnly}${moneyFormatter(controller.totalProductSubTotal)}',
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
                    // if (controller.selectedProducts.isNotEmpty) Gap(20.sp),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //   child: Text(
                    //     'Add Services',
                    //     style: TextStyles.semiBold(16.sp),
                    //   ),
                    // ),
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
                    //                   arguments: 'Purchase');
                    //             },
                    //             icon: Assets.icons.addFill.svg(),
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // if (controller.selectedServices.isNotEmpty) Gap(10.h),
                    // ListView.separated(
                    //   padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //   itemBuilder: (context, index) {
                    //     var service = controller.selectedServices[index];
                    //     return Slidable(
                    //       // key:  ValueKey(0),
                    //       endActionPane: ActionPane(
                    //         extentRatio: 0.45,
                    //         motion:  ScrollMotion(),
                    //         children: [
                    //           InkWell(
                    //             onTap: () {
                    //               controller.removeSelectedService(service);
                    //             },
                    //             child: Container(
                    //               width: 70,
                    //               decoration:  BoxDecoration(
                    //                 color: AppColors().dynamicThemeColor,
                    //               ),
                    //               child: Center(
                    //                 child: Container(
                    //                   height: 30,
                    //                   width: 30,
                    //                   decoration: BoxDecoration(
                    //                     color: AppColors.white.withOpacity(.15),
                    //                     shape: BoxShape.circle,
                    //                   ),
                    //                   child:
                    //                       Center(child: Assets.icons.delete.svg()),
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //           InkWell(
                    //             onTap: () {
                    //               controller.setServices();
                    //               Get.toNamed(Routes.SERVICE_LIST_PAGE,
                    //                   arguments: 'Purchase');
                    //             },
                    //             child: Container(
                    //               width: 70,
                    //               decoration: BoxDecoration(
                    //                 color: AppColors().dynamicThemeColor,
                    //                 borderRadius: BorderRadius.horizontal(
                    //                     right: Radius.circular(10.r)),
                    //               ),
                    //               child: Center(
                    //                 child: Container(
                    //                   height: 30,
                    //                   width: 30,
                    //                   decoration: BoxDecoration(
                    //                     color: AppColors.white.withOpacity(.15),
                    //                     shape: BoxShape.circle,
                    //                   ),
                    //                   child: Center(
                    //                       child: Assets.icons.editPenWhite.svg()),
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //       child: Container(
                    //         decoration: BoxDecoration(
                    //           color: AppColors.f9f9f9,
                    //           borderRadius: BorderRadius.circular(10),
                    //         ),
                    //         child: ListTile(
                    //           shape: RoundedRectangleBorder(
                    //               borderRadius: BorderRadius.circular(10)),
                    //           title: Text(
                    //             service.title!,
                    //             style: TextStyles.semiBold(16.sp),
                    //           ),
                    //           subtitle: Row(
                    //             children: [
                    //               Flexible(
                    //                 child: Text(
                    //                   'Qty X Rate',
                    //                   style: TextStyles.semiBold(16.sp,
                    //                       fontColor: AppColors.grey929da9),
                    //                 ),
                    //               ),
                    //               Gap(30.w),
                    //               Flexible(
                    //                 child: Text(
                    //                   /// NEEL
                    //                   '${service.selectedQuantity} X ${service.purchasePriceWithTax ?? service.purchasePriceWithoutTax}',
                    //
                    //                   /// ORIGINAL
                    //                   // '${service.selectedQuantity} X ${service.priceWithTax ?? service.priceWithoutTax}',
                    //                   style: TextStyles.semiBold(16.sp,
                    //                       fontColor: AppColors.grey929da9),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           trailing: Text(
                    //             /// NEEL
                    //             '${service.selectedQuantity! * service.purchasePriceWithTax!.toInt()}',
                    //
                    //             /// ORIGINAL
                    //             // '${service.selectedQuantity! * service.priceWithTax!.toInt()}',
                    //             style: TextStyles.semiBold(16.sp),
                    //           ),
                    //         ),
                    //       ),
                    //     );
                    //   },
                    //   separatorBuilder: (context, index) => Gap(10.h),
                    //   itemCount: controller.selectedServices.length,
                    //   shrinkWrap: true,
                    //   physics:  NeverScrollableScrollPhysics(),
                    // ),
                    // if (controller.selectedServices.isNotEmpty) Gap(10.h),
                    // if (controller.selectedServices.isNotEmpty)
                    //   Container(
                    //     height: 55,
                    //     padding:  EdgeInsets.symmetric(horizontal: 20),
                    //     margin:  EdgeInsets.symmetric(horizontal: 20),
                    //     width: double.infinity,
                    //     decoration: BoxDecoration(
                    //         color: AppColors.f9f9f9,
                    //         borderRadius: BorderRadius.circular(10.r)),
                    //     child: Center(
                    //       child: Row(
                    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //         children: [
                    //           Text(
                    //             'Service Subtotal',
                    //             style: TextStyles.semiBold(16.sp),
                    //           ),
                    //           Text(
                    //             '${appController.currencySymbol} ${controller.totalServiceSubTotal}',
                    //             style: TextStyles.bold(16.sp,
                    //                 fontColor: AppColors().dynamicThemeColor),
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // Obx(() => Padding(
                    //       padding: EdgeInsets.symmetric(horizontal: 20.sp) +
                    //           EdgeInsets.only(top: 20.h),
                    //       child: Column(
                    //         children: [
                    //           if (controller.discountAndChargeValue['discount'] !=
                    //                   null ||
                    //               controller.discountAndChargeValue['charges'] !=
                    //                   null ||
                    //               controller.discountAndChargeValue['tax'] !=
                    //                   null ||
                    //               controller.totalBalanceDue != 0.0)
                    //             Column(
                    //               crossAxisAlignment: CrossAxisAlignment.start,
                    //               children: [
                    //                 Text(
                    //                   'Amount Information',
                    //                   style: TextStyles.semiBold(16.sp),
                    //                 ),
                    //                 Gap(12.sp),
                    //                 Container(
                    //                   width: Get.width,
                    //                   decoration: BoxDecoration(
                    //                       color: AppColors.f9f9f9,
                    //                       borderRadius: BorderRadius.circular(10)),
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
                    //                           onTap: controller.setAllDiscountValue,
                    //                           child: Column(
                    //                             children: [
                    //                               Column(
                    //                                 children: [
                    //                                   Container(
                    //                                     padding:  EdgeInsets
                    //                                         .symmetric(
                    //                                         horizontal: 10),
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
                    //                                                         AppColors
                    //                                                             .grey929da9))),
                    //                                         Gap(20.sp),
                    //                                         Expanded(
                    //                                             child: Align(
                    //                                           alignment: Alignment
                    //                                               .centerRight,
                    //                                           child: Text(
                    //                                               '${(controller.discountAndChargeValue['totalAmount'] == 0.0 ? controller.totalProductSubTotal + controller.totalServiceSubTotal : controller.discountAndChargeValue['totalAmount'].toStringAsFixed(2))}',
                    //                                               style: TextStyles
                    //                                                   .semiBold(
                    //                                                       16.sp,
                    //                                                       fontColor:
                    //                                                           AppColors
                    //                                                               .black)),
                    //                                         ))
                    //                                       ],
                    //                                     ),
                    //                                   ),
                    //                                    DottedLine(
                    //                                     dashColor: AppColors.efefef,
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
                    //                                             padding:
                    //                                                  EdgeInsets
                    //                                                     .symmetric(
                    //                                                     horizontal:
                    //                                                         10),
                    //                                             height: 50,
                    //                                             child: Row(
                    //                                               children: [
                    //                                                 Expanded(
                    //                                                     flex: 3,
                    //                                                     child: Text(
                    //                                                         'Discount',
                    //                                                         style: TextStyles.semiBold(
                    //                                                             16.sp,
                    //                                                             fontColor: AppColors.grey929da9))),
                    //                                                 Gap(20.sp),
                    //                                                 Expanded(
                    //                                                     flex: 2,
                    //                                                     child:
                    //                                                         Align(
                    //                                                       alignment:
                    //                                                           Alignment
                    //                                                               .centerRight,
                    //                                                       child: Text(
                    //                                                           '${controller.discountAndChargeValue["discount"].toStringAsFixed(2)}',
                    //                                                           style: TextStyles.semiBold(
                    //                                                               16.sp,
                    //                                                               fontColor: AppColors.black)),
                    //                                                     )),
                    //                                               ],
                    //                                             ),
                    //                                           ),
                    //                                         ),
                    //                                         VerticalDivider(
                    //                                           color: Colors.grey
                    //                                               .withOpacity(0.5),
                    //                                           thickness: 2,
                    //                                         ),
                    //                                         Expanded(
                    //                                           child: Container(
                    //                                             padding:
                    //                                                  EdgeInsets
                    //                                                     .symmetric(
                    //                                                     horizontal:
                    //                                                         10),
                    //                                             height: 50,
                    //                                             child: Row(
                    //                                               children: [
                    //                                                 Expanded(
                    //                                                     flex: 3,
                    //                                                     child: Text(
                    //                                                         'Tax',
                    //                                                         style: TextStyles.semiBold(
                    //                                                             16.sp,
                    //                                                             fontColor: AppColors.grey929da9))),
                    //                                                 Gap(20.sp),
                    //                                                 Expanded(
                    //                                                     flex: 2,
                    //                                                     child:
                    //                                                         Align(
                    //                                                       alignment:
                    //                                                           Alignment
                    //                                                               .centerRight,
                    //                                                       child: Text(
                    //                                                           double.parse(controller.discountAndChargeValue['tax'].toString()).toStringAsFixed(
                    //                                                               2),
                    //                                                           // controller.discountAndChargeValue['tax'].toStringAsFixed(
                    //                                                           //     2),
                    //                                                           style: TextStyles.semiBold(
                    //                                                               16.sp,
                    //                                                               fontColor: AppColors.black)),
                    //                                                     )),
                    //                                               ],
                    //                                             ),
                    //                                           ),
                    //                                         ),
                    //                                       ],
                    //                                     ),
                    //                                   ),
                    //                                    DottedLine(
                    //                                     dashColor: AppColors.efefef,
                    //                                     dashLength: 2,
                    //                                   ),
                    //                                 ],
                    //                               ),
                    //                               Column(
                    //                                 children: [
                    //                                   Container(
                    //                                     padding:  EdgeInsets
                    //                                         .symmetric(
                    //                                         horizontal: 10),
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
                    //                                                         AppColors
                    //                                                             .grey929da9))),
                    //                                         Gap(20.sp),
                    //                                         Expanded(
                    //                                             child: Align(
                    //                                           alignment: Alignment
                    //                                               .centerRight,
                    //                                           child: Text(
                    //                                               '${controller.discountAndChargeValue["charges"].toStringAsFixed(2)}',
                    //                                               style: TextStyles
                    //                                                   .semiBold(
                    //                                                       16.sp,
                    //                                                       fontColor:
                    //                                                           AppColors
                    //                                                               .black)),
                    //                                         ))
                    //                                       ],
                    //                                     ),
                    //                                   ),
                    //                                    DottedLine(
                    //                                     dashColor: AppColors.efefef,
                    //                                     dashLength: 2,
                    //                                   ),
                    //                                 ],
                    //                               ),
                    //                             ],
                    //                           ),
                    //                         ),
                    //                       if (controller.totalBalanceDue != 0.0)
                    //                         Column(
                    //                           children: [
                    //                             Container(
                    //                               height: 50,
                    //                               decoration:  BoxDecoration(
                    //                                 color: AppColors.efefef,
                    //                               ),
                    //                               padding:
                    //                                    EdgeInsets.symmetric(
                    //                                       horizontal: 10),
                    //                               child: Row(
                    //                                 children: [
                    //                                   Expanded(
                    //                                       flex: 3,
                    //                                       child: Text(
                    //                                           'Total Amount',
                    //                                           style: TextStyles.bold(
                    //                                               16.sp,
                    //                                               fontColor:
                    //                                                   AppColors
                    //                                                       .black))),
                    //                                   Gap(20.sp),
                    //                                   Expanded(
                    //                                       flex: 1,
                    //                                       child: Align(
                    //                                         alignment: Alignment
                    //                                             .centerRight,
                    //                                         child: Text(
                    //                                             '${appController.currencySymbol} ${controller.discountAndChargeValue['grandTotalAmount'] ?? '5560.00'}',
                    //                                             style: TextStyles
                    //                                                 .semiBold(16.sp,
                    //                                                     fontColor:
                    //                                                         AppColors
                    //                                                             .green)),
                    //                                       ))
                    //                                 ],
                    //                               ),
                    //                             ),
                    //                              DottedLine(
                    //                               dashColor: AppColors.efefef,
                    //                               dashLength: 2,
                    //                             ),
                    //                             GestureDetector(
                    //                               onTap: () {
                    //                                 Get.to(() =>
                    //                                     ReceivedPaymentView(
                    //                                       controller: controller,
                    //                                     ));
                    //                               },
                    //                               child: Column(
                    //                                 children: [
                    //                                   Container(
                    //                                     padding:  EdgeInsets
                    //                                         .symmetric(
                    //                                         horizontal: 10),
                    //                                     height: 50,
                    //                                     child: Row(
                    //                                       children: [
                    //                                         Expanded(
                    //                                             flex: 3,
                    //                                             child: Text(
                    //                                                 'Total Received Payment',
                    //                                                 style: TextStyles.semiBold(
                    //                                                     16.sp,
                    //                                                     fontColor:
                    //                                                         AppColors
                    //                                                             .grey929da9))),
                    //                                         Gap(20.sp),
                    //                                         Expanded(
                    //                                             child: Align(
                    //                                           alignment: Alignment
                    //                                               .centerRight,
                    //                                           child: Text(
                    //                                               '${controller.totalBalanceDue.toStringAsFixed(2)}',
                    //                                               style: TextStyles
                    //                                                   .semiBold(
                    //                                                       16.sp,
                    //                                                       fontColor:
                    //                                                           AppColors
                    //                                                               .black)),
                    //                                         ))
                    //                                       ],
                    //                                     ),
                    //                                   ),
                    //                                    DottedLine(
                    //                                     dashColor: AppColors.efefef,
                    //                                     dashLength: 2,
                    //                                   ),
                    //                                 ],
                    //                               ),
                    //                             ),
                    //                           ],
                    //                         ),
                    //                       Container(
                    //                         height: 50,
                    //                         padding:  EdgeInsets.symmetric(
                    //                             horizontal: 10),
                    //                         decoration:  BoxDecoration(
                    //                             color: AppColors.efefef,
                    //                             borderRadius: BorderRadius.only(
                    //                                 bottomLeft: Radius.circular(10),
                    //                                 bottomRight:
                    //                                     Radius.circular(10))),
                    //                         child: Row(
                    //                           children: [
                    //                             Expanded(
                    //                                 flex: 3,
                    //                                 child: Text('Balance Amount',
                    //                                     style: TextStyles.bold(
                    //                                         16.sp,
                    //                                         fontColor:
                    //                                             AppColors.black))),
                    //                             Gap(20.sp),
                    //                             Expanded(
                    //                                 flex: 1,
                    //                                 child: Align(
                    //                                   alignment:
                    //                                       Alignment.centerRight,
                    //                                   child: Text(
                    //                                       '${appController.currencySymbol} ${controller.discountAndChargeValue['totalBalanceAmount'].toStringAsFixed(2)}',
                    //                                       style:
                    //                                           TextStyles.semiBold(
                    //                                               16.sp,
                    //                                               fontColor:
                    //                                                   AppColors
                    //                                                       .green)),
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
                    // Obx(() => Padding(
                    //       padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    //       child: Column(
                    //         crossAxisAlignment: CrossAxisAlignment.end,
                    //         children: [
                    //           if (controller.totalBalanceDue != 0.0) Gap(20.h),
                    //           if (controller.discountAndChargeValue['discount'] ==
                    //                   null &&
                    //               controller.discountAndChargeValue['charges'] ==
                    //                   null &&
                    //               controller.discountAndChargeValue['tax'] == null)
                    //             InkWell(
                    //               onTap: () {
                    //                 Get.to(() =>
                    //                      PurchaseDiscountTaxAndChargePageView());
                    //               },
                    //               child: Text(
                    //                 '+ Discount, Tax & Add. charges',
                    //                 style: TextStyles.bold(15.sp,
                    //                     fontColor: AppColors().dynamicThemeColor),
                    //               ),
                    //             ),
                    //           Gap(15.sp),
                    //           if (controller.totalBalanceDue == 0.0)
                    //             InkWell(
                    //               onTap: () {
                    //                 Get.to(() => ReceivedPaymentView(
                    //                       controller: controller,
                    //                     ));
                    //               },
                    //               child: Text(
                    //                 '+ Already paid Amount',
                    //                 style: TextStyles.bold(15.sp,
                    //                     fontColor: AppColors().dynamicThemeColor),
                    //               ),
                    //             ),
                    //         ],
                    //       ),
                    //     )),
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
                    Gap(20.h),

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
              )),
        ),
      );
    });
  }

  void showCustomizationBottomSheet(
      BuildContext context, CreatePurchaseRecordPageController controller) {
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
