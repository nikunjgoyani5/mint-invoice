part of 'create_invoice_page_view.dart';

class ReceivedPaymentView extends GetView<CreateInvoicePageController> {
  const ReceivedPaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateInvoicePageController>(builder: (controller) {
      return GestureDetector(
        onTap: appController.closeKeyboard,
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: controller.onPressedBackOnReceivedPaymentView,
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Add Received Payment',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
            shape: const Border(
                bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.all(20.sp),
            child: CommonButton(
              onPressed: controller.onClickRecivedPaymentDone,
              widget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Done',
                    style: TextStyles.semiBold(
                      18.sp,
                      fontColor: AppColors.white,
                    ),
                  ),
                  Gap(10.w),
                  Assets.icons.nextArrow.svg(),
                ],
              ),
            ),
          ),
          body: Obx(() {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Total Amount',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.sp),
                Container(
                  padding: EdgeInsets.only(left: 20.sp),
                  color: AppColors.f9f9f9,
                  height: 60.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: TextStyles.bold(16.sp,
                            fontColor: AppColors().dynamicThemeColor),
                      ),
                      Gap(3.sp),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          '${appController.currencySymbol} ${(controller.totalProductSubTotal + controller.totalServiceSubTotal - controller.totalDiscount + double.parse(controller.totalTax) + controller.totalCharges).toStringAsFixed(2)}',
                          style: TextStyles.semiBold(16.sp,
                              fontColor: AppColors().dynamicThemeColor),
                        ),
                      )
                    ],
                  ),
                ),
                Gap(20.h),
                Expanded(
                  child: SingleChildScrollView(
                    controller: controller.scrollController,
                    child: Column(
                      children: [
                        ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.sp),
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          controller.receviedPaymentList.remove(
                                              controller
                                                  .receviedPaymentList[index]);
                                          controller.onRemoveReceviedPayment();
                                          controller.update();
                                        },
                                        child: Assets.icons.closeRounded
                                            .svg(height: 25.h, width: 25.w),
                                      ),
                                      Gap(10.w),
                                      Text(
                                        'Add Payment',
                                        style: TextStyles.semiBold(16.sp),
                                      ),
                                    ],
                                  ),
                                ),
                                Gap(12.sp),
                                Container(
                                  width: Get.width,
                                  decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20),
                                        constraints: const BoxConstraints(
                                            minHeight: 50, maxHeight: 100),
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Text('Amount : ',
                                                    style: TextStyles.semiBold(
                                                      16.sp,
                                                    ))),
                                            Gap(5.w),
                                            Expanded(
                                                child: CommonTextField(
                                              keyboardType: const TextInputType
                                                  .numberWithOptions(
                                                signed: true,
                                                decimal: true,
                                              ),
                                              inputFormatters: [
                                                TwoDecimalInputFormatter(),
                                              ],
                                              controller: controller
                                                  .receviedPaymentList[index]
                                                  .amount,
                                              hintColor: controller
                                                      .receviedPaymentList[
                                                          index]
                                                      .amountIsMandatory
                                                  ? AppColors.red
                                                  : null,
                                              hintText: 'Enter Amount',
                                              onChanged: (p0) {
                                                controller
                                                    .checkAlreadyPaidAmount();
                                              },
                                            )),
                                          ],
                                        ),
                                      ),
                                      Gap(10.h),
                                      Container(
                                        constraints: const BoxConstraints(
                                            minHeight: 50, maxHeight: 100),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20),
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Text('Payment Method :',
                                                    style: TextStyles.semiBold(
                                                      16.sp,
                                                    ))),
                                            Gap(5.w),
                                            Expanded(
                                                child: InkWell(
                                              onTap: () async {
                                                controller.isPaymentInfo =
                                                    false;
                                                await controller
                                                    .openPaymentMethod();
                                                controller
                                                        .receviedPaymentList[index]
                                                        .selectedPaymentMethod =
                                                    controller
                                                        .selectedPaymentMethod;
                                                controller.update();
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 10, right: 10),
                                                height: 55.h,
                                                alignment: Alignment.centerLeft,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            7.r),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: const Color(
                                                            0xffD8DDE3))),
                                                child: Text(
                                                  controller
                                                      .receviedPaymentList[
                                                          index]
                                                      .selectedPaymentMethod,
                                                  textAlign: TextAlign.start,
                                                  style: TextStyles.semiBold(
                                                    15.sp,
                                                    fontColor: controller
                                                            .receviedPaymentList[
                                                                index]
                                                            .selectedPaymentIsMandatory
                                                        ? AppColors.red
                                                        : null,
                                                  ),
                                                ),
                                              ),
                                            )),
                                          ],
                                        ),
                                      ),
                                      Gap(10.h),
                                      Container(
                                        constraints: const BoxConstraints(
                                            minHeight: 50, maxHeight: 100),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20),
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Text('Date :',
                                                    style: TextStyles.semiBold(
                                                      16.sp,
                                                    ))),
                                            Gap(5.w),
                                            Expanded(
                                                child: InkWell(
                                              onTap: () async {
                                                await controller
                                                    .pickReceivedPaymentDate(
                                                        controller
                                                            .receviedPaymentList[
                                                                index]
                                                            .receivedPaymentDate);
                                                if (controller
                                                        .receivedPaymentDate !=
                                                    null) {
                                                  controller
                                                          .receviedPaymentList[
                                                              index]
                                                          .receivedPaymentDate =
                                                      controller
                                                              .receivedPaymentDate ??
                                                          DateTime.now();
                                                  controller
                                                          .receviedPaymentList[
                                                              index]
                                                          .selectedPaymentDate =
                                                      DateFormat('dd/MM/yyyy')
                                                          .format(controller
                                                              .receviedPaymentList[
                                                                  index]
                                                              .receivedPaymentDate);
                                                  controller.update();
                                                }
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 10),
                                                height: 55.h,
                                                alignment: Alignment.centerLeft,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            7.r),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: const Color(
                                                            0xffD8DDE3))),
                                                child: Text(
                                                  controller
                                                      .receviedPaymentList[
                                                          index]
                                                      .selectedPaymentDate,
                                                  textAlign: TextAlign.end,
                                                  style: TextStyles.semiBold(
                                                    15.sp,
                                                    fontColor: controller
                                                            .receviedPaymentList[
                                                                index]
                                                            .selectedDateIsMandatory
                                                        ? AppColors.red
                                                        : null,
                                                  ),
                                                ),
                                              ),
                                            )),
                                          ],
                                        ),
                                      ),
                                      Gap(10.h),
                                      if (controller.receviedPaymentList[index]
                                              .selectedPaymentMethod !=
                                          'Cash')
                                        Container(
                                          constraints: const BoxConstraints(
                                              minHeight: 50, maxHeight: 100),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                      'Enter Transaction ID :',
                                                      style:
                                                          TextStyles.semiBold(
                                                        16.sp,
                                                      ))),
                                              Gap(5.w),
                                              Expanded(
                                                  child: CommonTextField(
                                                controller: controller
                                                    .receviedPaymentList[index]
                                                    .transactionId,
                                                hintText: 'Enter ID',
                                              )),
                                            ],
                                          ),
                                        ),
                                      Gap(10.h),
                                      Container(
                                        constraints:
                                            const BoxConstraints(minHeight: 50),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20),
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Text('Note :',
                                                    style: TextStyles.semiBold(
                                                      16.sp,
                                                    ))),
                                            Gap(5.w),
                                            Expanded(
                                                child: CommonTextField(
                                              controller: controller
                                                  .receviedPaymentList[index]
                                                  .notes,
                                              hintText: 'Enter Note',
                                              textInputAction:
                                                  TextInputAction.newline,
                                            )),
                                          ],
                                        ),
                                      ),
                                      // if (controller.isReceivedPaymentEdit == true)
                                      //   const DottedLine(
                                      //     dashColor: AppColors.efefef,
                                      //     dashLength: 2,
                                      //   ),
                                      // if (controller.isReceivedPaymentEdit == true)
                                      //   Container(
                                      //     constraints: const BoxConstraints(
                                      //         minHeight: 50, maxHeight: 100),
                                      //     child: Row(
                                      //       children: [
                                      //         Expanded(
                                      //             child: GestureDetector(
                                      //           onTap: () {
                                      //             controller.onEditReceivedPayment('delete');
                                      //           },
                                      //           child: Container(
                                      //             alignment: Alignment.center,
                                      //             decoration: const BoxDecoration(
                                      //                 color: AppColors.f9f9f9,
                                      //                 borderRadius: BorderRadius.only(
                                      //                     bottomLeft: Radius.circular(20))),
                                      //             constraints: const BoxConstraints(
                                      //                 minHeight: 50, maxHeight: 50),
                                      //             child: Text('Delete',
                                      //                 style: TextStyles.semiBold(
                                      //                   14,
                                      //                 )),
                                      //           ),
                                      //         )),
                                      //         Expanded(
                                      //             child: GestureDetector(
                                      //           onTap: () {
                                      //             controller.onEditReceivedPayment('save');
                                      //           },
                                      //           child: Container(
                                      //             decoration: const BoxDecoration(
                                      //                 color: AppColors.efefef,
                                      //                 borderRadius: BorderRadius.only(
                                      //                     bottomRight: Radius.circular(20))),
                                      //             alignment: Alignment.center,
                                      //             constraints: const BoxConstraints(
                                      //                 minHeight: 50, maxHeight: 50),
                                      //             child: Text('Save',
                                      //                 style: TextStyles.semiBold(14,
                                      //                     fontColor: AppColors().dynamicThemeColor)),
                                      //           ),
                                      //         )),
                                      //       ],
                                      //     ),
                                      //   ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => Gap(20.h),
                          itemCount: controller.receviedPaymentList.length,
                        ),
                        Gap(10.sp),
                        // if (controller.isReceivedPaymentEdit == false)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                controller.onSaveReceivedPayment();
                                controller.update();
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
                                    'Add More',
                                    style: TextStyles.medium(16.sp,
                                        fontColor:
                                            AppColors().dynamicThemeColor),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                // Gap(20.sp),
                // if (controller.allReceivedPaymentList.isNotEmpty)
                //   // if (receivedPaymentList.isNotEmpty)
                //   Padding(
                //     padding: EdgeInsets.symmetric(horizontal: 20.sp),
                //     child: Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         Text(
                //           'Received Payment',
                //           style: TextStyles.semiBold(16.sp),
                //         ),
                //         Gap(20.sp),
                //         Container(
                //           width: Get.width,
                //           decoration: BoxDecoration(
                //               color: AppColors.f9f9f9,
                //               borderRadius: BorderRadius.circular(20)),
                //           child: Column(
                //             children: [
                //               ListView.builder(
                //                 physics: const NeverScrollableScrollPhysics(),
                //                 shrinkWrap: true,
                //                 itemCount:
                //                     controller.allReceivedPaymentList.length,
                //                 // itemCount: receivedPaymentList.length,
                //                 itemBuilder: (context, i) {
                //                   return Column(
                //                     children: [
                //                       GestureDetector(
                //                         onTap: () {
                //                           if (controller.isReceivedPaymentEdit ==
                //                               false) {
                //                             controller
                //                                 .onClickRecivedPaymentList(i);
                //                           } else {
                //                             showSnackBar(
                //                                 title: 'Received Payment',
                //                                 message:
                //                                     'Your edit processing already running.',
                //                                 bgColor: AppColors.red);
                //                           }
                //                         },
                //                         child: Container(
                //                           padding: const EdgeInsets.symmetric(
                //                               horizontal: 10),
                //                           height: 50,
                //                           child: Row(
                //                             children: [
                //                               Expanded(
                //                                   flex: 3,
                //                                   child: Text(
                //                                       '${controller.allReceivedPaymentList[i]["receivedPaymentDate"]}',
                //                                       style: TextStyles.semiBold(
                //                                           14,
                //                                           fontColor:
                //                                               AppColors.grey929da9))),
                //                               Gap(20.sp),
                //                               Expanded(
                //                                   flex: 1,
                //                                   child: Text(
                //                                       '${appController.currencySymbol} ${controller.allReceivedPaymentList[i]["receivedAmount"]}',
                //                                       style: TextStyles.semiBold(
                //                                           14,
                //                                           fontColor:
                //                                               AppColors.black)))
                //                             ],
                //                           ),
                //                         ),
                //                       ),
                //                       const DottedLine(
                //                         dashColor: AppColors.efefef,
                //                         dashLength: 2,
                //                       ),
                //                     ],
                //                   );
                //                 },
                //               ),
                //               Container(
                //                 height: 50,
                //                 padding:
                //                     const EdgeInsets.symmetric(horizontal: 10),
                //                 decoration: const BoxDecoration(
                //                     color: AppColors.efefef,
                //                     borderRadius: BorderRadius.only(
                //                         bottomLeft: Radius.circular(20),
                //                         bottomRight: Radius.circular(20))),
                //                 child: Row(
                //                   children: [
                //                     Expanded(
                //                         flex: 3,
                //                         child: Text('Balance Due',
                //                             style: TextStyles.bold(14,
                //                                 fontColor: AppColors.black))),
                //                     Gap(20.sp),
                //                     Expanded(
                //                         flex: 1,
                //                         child: Text(

                //                             /// NEEL * THIS AMOUNT IS DISPLAY SOME TIME LIKE 22.130000000000000 SO SET ONLY 2 DIGIT AFTER POINT
                //                             '${appController.currencySymbol} ${controller.totalBalanceDue.toStringAsFixed(2)}',

                //                             /// ORIGINAL
                //                             // '${appController.currencySymbol} ${controller.totalBalanceDue}',
                //                             style: TextStyles.semiBold(14,
                //                                 fontColor: AppColors().dynamicThemeColor)))
                //                   ],
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //         Gap(20.sp),
                //       ],
                //     ),
                //   ),
              ],
            );
          }),
        ),
      );
    });
  }
}
