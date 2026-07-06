part of 'create_invoice_page_view.dart';

class DiscountTaxAndChargePageView
    extends GetView<CreateInvoicePageController> {
  const DiscountTaxAndChargePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        controller.onPressedBackOnDiscountView();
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
              onTap: controller.onPressedBackOnDiscountView,
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Discount, Tax & Add Charges',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: CommonButton(
                onPressed: controller.onSavedDiscountAndChargesData,
                widget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Done',
                      style:
                          TextStyles.semiBold(18, fontColor: AppColors.white),
                    ),
                    Gap(20.w),
                    Assets.icons.nextArrow.svg()
                  ],
                )),
          ),
          body: Obx(() => ListView(
                children: [
                  Gap(10.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Text(
                      'Total Amount',
                      style: TextStyles.bold(16.sp),
                    ),
                  ),
                  Gap(12.h),
                  Container(
                    padding: EdgeInsets.only(left: 20.sp),
                    color: AppColors.f9f9f9,
                    height: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: TextStyles.bold(16.sp,
                              fontColor: AppColors().dynamicThemeColor),
                        ),
                        Gap(3.w),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            '${appController.currencySymbol} ${moneyFormatter((controller.totalProductSubTotal + controller.totalServiceSubTotal))}',
                            // '${appController.currencySymbol} ${(controller.totalProductSubTotal + controller.totalServiceSubTotal).toStringAsFixed(2)}',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                        )
                      ],
                    ),
                  ),
                  if (controller.isAddDiscount != false)
                    Padding(
                      padding: EdgeInsets.only(top: 20.sp, bottom: 20.sp),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding:
                                      EdgeInsets.only(left: 20.w, right: 5.w),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Discount %',
                                        style: TextStyles.bold(16.sp),
                                      ),
                                      Gap(12.h),
                                      CommonTextField(
                                        controller:
                                            controller.discountController,
                                        readOnly: false,
                                        onTap: () {},
                                        hintText: 'Add Discount',
                                        keyboardType: const TextInputType
                                            .numberWithOptions(decimal: true),
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                          LengthLimitingTextInputFormatter(3),
                                        ],
                                        onChanged: (value) {
                                          controller.onChangedDiscountValue(
                                              (controller.totalProductSubTotal +
                                                  controller
                                                      .totalServiceSubTotal),
                                              value,
                                              'discount');
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding:
                                      EdgeInsets.only(right: 20.w, left: 5.w),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Flat Amount',
                                        style: TextStyles.bold(16.sp),
                                      ),
                                      Gap(12.h),
                                      CommonTextField(
                                        controller:
                                            controller.flatAmountController,
                                        readOnly: false,
                                        keyboardType: const TextInputType
                                            .numberWithOptions(decimal: true),
                                        onTap: () {},
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                        hintText: 'Flat Amount',
                                        onChanged: (value) {
                                          controller.onChangedDiscountValue(
                                              (controller.totalProductSubTotal +
                                                  controller
                                                      .totalServiceSubTotal),
                                              value,
                                              'Flat Amount');
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          Gap(20.h),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20.sp),
                            padding: EdgeInsets.only(left: 20.sp),
                            decoration: BoxDecoration(
                              color: AppColors.f9f9f9,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10.r),
                              ),
                            ),
                            height: 50,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Discount',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                                Gap(3.w),
                                TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    '${appController.currencySymbol} ${moneyFormatter(controller.totalDiscount)}',
                                    // '${appController.currencySymbol} ${controller.totalDiscount.toStringAsFixed(2)}',
                                    style: TextStyles.semiBold(16.sp,
                                        fontColor:
                                            AppColors().dynamicThemeColor),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (controller.isAddTax != false)
                    Padding(
                      padding: EdgeInsets.only(top: 20.sp, bottom: 20.sp),
                      child: Column(
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: DottedLine(
                              dashColor: AppColors.efefef,
                              dashGapLength: 1.5,
                            ),
                          ),
                          Gap(20.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Label',
                                style: TextStyles.bold(16.sp),
                              ),
                            ),
                          ),
                          Gap(12.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            child: Container(
                              height: 60.h,
                              width: Get.width,
                              alignment: Alignment.centerLeft,
                              decoration: BoxDecoration(
                                color: AppColors.f9f9f9,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10.r),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Gap(10.w),
                                  Expanded(
                                      child: TextFormField(
                                    controller: controller.taxLablController,
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: 'Enter (Eg. TDS, TCS)',
                                      hintStyle: TextStyles.semiBold(
                                        15.sp,
                                        fontColor: AppColors.grey929da9,
                                      ),
                                    ),
                                    keyboardType: TextInputType.text,
                                  )),
                                  // InkWell(
                                  //   onTap: () {
                                  //     controller.onPressedTaxAddRemoveButton(
                                  //         'remove',
                                  //         (controller.totalProductSubTotal +
                                  //             controller.totalServiceSubTotal));
                                  //   },
                                  //   child: Container(
                                  //     height: 30.h,
                                  //     width: 40.w,
                                  //     padding: const EdgeInsets.all(10),
                                  //     decoration: BoxDecoration(
                                  //         color: Colors.white,
                                  //         border: Border.all(
                                  //             color: AppColors().dynamicThemeColor),
                                  //         borderRadius:
                                  //             BorderRadius.circular(50)),
                                  //     child: Assets.icons.remove.svg(
                                  //       color: Colors.black,
                                  //     ),
                                  //   ),
                                  // ),
                                  // Gap(7.w),
                                  // InkWell(
                                  //   onTap: () {
                                  //     controller.onPressedTaxAddRemoveButton(
                                  //         'add',
                                  //         (controller.totalProductSubTotal +
                                  //             controller.totalServiceSubTotal));
                                  //   },
                                  //   child: Container(
                                  //     height: 30.h,
                                  //     width: 40.w,
                                  //     padding: const EdgeInsets.all(7),
                                  //     decoration: BoxDecoration(
                                  //         color: Colors.green,
                                  //         borderRadius:
                                  //             BorderRadius.circular(50)),
                                  //     child: Assets.icons.add.svg(
                                  //       color: Colors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                  // Gap(10.w),
                                  CustomCupertinoSwitch(
                                      value: controller.isCheckTax,
                                      onChanged: (val) {
                                        controller.isCheckTax = val;
                                        controller.update();
                                        if (controller.isCheckTax) {
                                          // controller.onPressedTaxAddRemoveButton(
                                          //     'add',
                                          //     (controller.totalProductSubTotal +
                                          //         controller
                                          //             .totalServiceSubTotal));
                                        } else {
                                          // controller.onPressedTaxAddRemoveButton(
                                          //     'remove',
                                          //     (controller.totalProductSubTotal +
                                          //         controller
                                          //             .totalServiceSubTotal));
                                        }
                                      }),
                                  Gap(10.w),
                                ],
                              ),
                            ),
                          ),
                          Gap(20.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Amount in Percentage',
                                style: TextStyles.bold(16.sp),
                                // maxLines: 1,
                              ),
                            ),
                          ),
                          Gap(12.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.sp),
                            child: CommonTextField(
                              height: 85.h,
                              controller: controller.taxAmountPrController,
                              readOnly: false,
                              onTap: () {},
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(3),
                              ],
                              hintText: 'Enter Amount',
                              onChanged: (val) {
                                // controller.onChnagedTaxAmountPr(val);
                              },
                            ),
                          ),
                          Gap(12.h),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20.sp),
                            padding: EdgeInsets.only(left: 20.sp),
                            decoration: BoxDecoration(
                              color: AppColors.f9f9f9,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10.r),
                              ),
                            ),
                            height: 50,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Tax',
                                  style: TextStyles.semiBold(16.sp),
                                ),
                                Gap(3.w),
                                TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    '${appController.currencySymbol} ${moneyFormatter(double.parse(controller.totalTax))}',
                                    // '${appController.currencySymbol} ${double.parse(controller.totalTax).toStringAsFixed(2)}',
                                    style: TextStyles.semiBold(16.sp,
                                        fontColor:
                                            AppColors().dynamicThemeColor),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (controller.isAddCharges != false)
                    Column(
                      children: [
                        Gap(20.h),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: DottedLine(
                            dashColor: AppColors.efefef,
                            dashGapLength: 1.5,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(20.h),
                              Text(
                                'Add Charges',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(12.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: CommonTextField(
                                      controller:
                                          controller.chargeItemNameController,
                                      readOnly: false,
                                      onTap: () {},
                                      hintText: 'Enter Charge Name',
                                    ),
                                  ),
                                  Gap(10.h),
                                  Expanded(
                                    child: CommonTextField(
                                      controller:
                                          controller.chargeAmountController,
                                      inputFormatters: [
                                        appController.onlyDigitTextInput
                                      ],
                                      keyboardType: TextInputType.number,
                                      readOnly: false,
                                      onTap: () {},
                                      hintText: 'Enter Amount',
                                    ),
                                  ),
                                ],
                              ),
                              Gap(10.h),
                              if (controller.isAddCharges == true)
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () {
                                      controller.onPressedMoreCharges();
                                    },
                                    child: Text(
                                      '+ Add. More Charges',
                                      style: TextStyles.bold(14,
                                          fontColor:
                                              AppColors().dynamicThemeColor),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  if (controller.isAddDiscount == true &&
                      controller.isAddCharges == true)
                    Gap(20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (controller.isAddDiscount != true)
                          InkWell(
                            onTap: () {
                              controller.onChangeVariable('discount');
                            },
                            child: Padding(
                              padding:
                                  EdgeInsets.only(bottom: 15.sp, top: 20.sp),
                              child: Text(
                                '+ Add Discount',
                                style: TextStyles.bold(16.sp,
                                    fontColor: AppColors().dynamicThemeColor),
                              ),
                            ),
                          ),
                        if (controller.isAddTax != true)
                          InkWell(
                            onTap: () {
                              controller.onChangeVariable('tax');
                            },
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 15.sp),
                              child: Text(
                                '+ Add Tax',
                                style: TextStyles.bold(16.sp,
                                    fontColor: AppColors().dynamicThemeColor),
                              ),
                            ),
                          ),
                        if (controller.isAddCharges != true)
                          InkWell(
                            onTap: () {
                              controller.onChangeVariable('charge');
                            },
                            child: Text(
                              '+ Add. Charges',
                              style: TextStyles.bold(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ),
                          ),
                        Gap(20.h),
                      ],
                    ),
                  ),
                  if (controller.allChargesList.isNotEmpty &&
                      controller.isAddCharges == true)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Add charges list',
                            style: TextStyles.bold(16.sp),
                          ),
                          Gap(20.h),
                          Container(
                            width: Get.width,
                            decoration: BoxDecoration(
                                color: AppColors.f9f9f9,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              children: [
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: controller.allChargesList.length,
                                  itemBuilder: (context, i) {
                                    return Column(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          height: 50,
                                          child: Row(
                                            children: [
                                              Expanded(
                                                  flex: 3,
                                                  child: Text(
                                                      '${controller.allChargesList[i]["chargeLbl"]}',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .b4b4b4))),
                                              Gap(20.w),
                                              Expanded(
                                                  flex: 1,
                                                  child: Text(
                                                      '${appController.currencySymbol} ${controller.allChargesList[i]["amount"]}',
                                                      style:
                                                          TextStyles.semiBold(
                                                              16.sp,
                                                              fontColor:
                                                                  AppColors
                                                                      .black))),
                                              IconButton(
                                                onPressed: () {
                                                  Get.bottomSheet(
                                                    CommonDeleteWarningBottomSheet(
                                                      onClose: () {
                                                        Get.back();
                                                      },
                                                      onCancel: () {
                                                        Get.back();
                                                      },
                                                      onDelete: () {
                                                        Get.back();
                                                        controller
                                                            .allChargesList
                                                            .removeAt(i);
                                                        controller
                                                            .calculateTotalChargeAmount();
                                                        controller.update();
                                                      },
                                                    ),
                                                  );
                                                },
                                                icon: Assets.icons.delete.svg(
                                                  color: AppColors.red,
                                                  height: 30.h,
                                                  width: 30.w,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const DottedLine(
                                          dashColor: AppColors.efefef,
                                          dashLength: 2,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                Container(
                                  height: 50,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: const BoxDecoration(
                                      color: AppColors.efefef,
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(10))),
                                  child: Row(
                                    children: [
                                      Expanded(
                                          flex: 3,
                                          child: Text('Total Charges',
                                              style: TextStyles.bold(16.sp,
                                                  fontColor: AppColors.black))),
                                      Gap(20.w),
                                      Expanded(
                                          flex: 1,
                                          child: Text(
                                              '${appController.currencySymbol} ${controller.totalCharges.toStringAsFixed(2)}',
                                              style: TextStyles.semiBold(16.sp,
                                                  fontColor: AppColors()
                                                      .dynamicThemeColor)))
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (controller.totalDiscount != 0.0 ||
                      controller.totalTax != '0.0' ||
                      controller.totalCharges != 0.0)
                    Gap(20.h),
                  if (controller.totalDiscount != 0.0 ||
                      controller.totalTax != '0.0' ||
                      controller.totalCharges != 0.0)
                    Container(
                      padding: EdgeInsets.only(left: 20.sp),
                      color: AppColors.f9f9f9,
                      height: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Grand Total',
                            style: TextStyles.bold(16.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                          Gap(3.w),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              '${appController.currencySymbol} ${controller.grandTotal.toStringAsFixed(2)}',
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ),
                          )
                        ],
                      ),
                    ),
                  Gap(20.h),
                ],
              )),
        ),
      ),
    );
  }
}
