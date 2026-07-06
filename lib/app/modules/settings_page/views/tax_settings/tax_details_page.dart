part of '../settings_page_view.dart';

class TaxDetailsPage extends GetView<SettingsPageController> {
  const TaxDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<SettingsPageController>(initState: (state) {
      FirebaseEvents.setFirebaseEvent('tax_details_screen', {});
    }, builder: (controller) {
      return GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: Scaffold(
          appBar: AppBar(
            shape: const Border(
                bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: () {
                Get.back();
                controller.appliedTaxList.clear();
                controller.isTaxAppiled = false;
                controller.taxLblController.clear();
                controller.taxPercentageController.clear();
                controller.isUpdate = false;
              },
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Tax',
              style: TextStyles.semiBold(20.spMax,
                  fontColor: AppColors.blueShade2nd),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: CommonButton(
                onPressed: () {
                  if (controller.appliedTaxList.isEmpty) {
                    if (controller.taxId == '') {
                      if (controller.taxFormKey.currentState!.validate()) {
                        controller.appliedTaxList.add(
                          TaxData(
                            applyTax: controller.isTaxAppiled,
                            name: controller.taxLblController.text,
                            percentage: double.parse(
                                controller.taxPercentageController.text),
                          ),
                        );
                        controller.onClickSaveTaxData(pl);
                      }
                    } else {
                      controller.onClickUpdateTaxData(pl);
                    }
                  } else {
                    if (controller.taxLblController.text.isNotEmpty &&
                        controller.taxPercentageController.text.isNotEmpty) {
                      controller.appliedTaxList.add(
                        TaxData(
                          applyTax: controller.isTaxAppiled,
                          name: controller.taxLblController.text,
                          percentage: double.parse(
                              controller.taxPercentageController.text),
                        ),
                      );
                    }
                    controller.onClickSaveTaxData(pl);
                  }
                },
                widget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      controller.appliedTaxList.isEmpty
                          ? controller.taxId == ''
                              ? 'Save'
                              : 'Update'
                          : 'Save',
                      style: TextStyles.semiBold(20.sp,
                          fontColor: AppColors.white),
                    ),
                    Gap(20.h),
                    Assets.icons.nextArrow.svg()
                  ],
                )).paddingOnly(bottom: 20.h),
          ),
          body: Form(
            key: controller.taxFormKey,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.h),
              child: ListView(
                controller: controller.scrollController,
                children: [
                  Gap(10.h),
                  Text(
                    'Tax',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  Container(
                    height: 50,
                    padding: EdgeInsets.symmetric(horizontal: 10.sp),
                    width: Get.width,
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(
                          width: 1,
                          color: const Color(0xffD8DDE3),
                        ),
                        borderRadius: BorderRadius.circular(10.r)),
                    child: Row(
                      children: [
                        Text(
                          'Apply Tax to Invoices',
                          style: TextStyles.semiBold(16.sp),
                        ),
                        const Spacer(),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.sp),
                          child: CustomCupertinoSwitch(
                              value: controller.isTaxAppiled,
                              onChanged: (val) {
                                controller.isTaxAppiled = val;
                                controller.update();
                              }),
                        )
                      ],
                    ),
                  ),
                  Gap(20.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Label',
                              style: TextStyles.semiBold(16.sp),
                            ),
                            Gap(12.h),
                            CommonTextField(
                              controller: controller.taxLblController,
                              hintText: 'Enter Label',
                              validator: (val) =>
                                  controller.validator(val, 'Label'),
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              inputFormatters: [
                                appController.stringAndDigitTextFormat
                              ],
                            ),
                          ],
                        ),
                      ),
                      Gap(10.h),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tax in Percentage',
                              style: TextStyles.semiBold(16.sp),
                            ),
                            Gap(12.h),
                            CommonTextField(
                              controller: controller.taxPercentageController,
                              maxLines: 1,
                              hintText: 'Enter Tax in Percentage',
                              onChanged: (val) {
                                controller.onChnagedTaxAmountPr(val);
                              },
                              inputFormatters: [
                                TwoDecimalInputFormatter(),
                              ],
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                signed: true,
                                decimal: true,
                              ),
                              validator: (val) =>
                                  controller.validator(val, 'Percentage'),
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
                  Gap(12.h),
                  if (controller.isUpdate == false)
                    Align(
                      alignment: Alignment.center,
                      child: TextButton(
                        onPressed: () {
                          if (controller.taxFormKey.currentState!.validate()) {
                            controller.onClickAddMoreTax();
                          }
                        },
                        child: Text(
                          controller.taxIndex == null
                              ? 'Add More'
                              : 'Update Tax',
                          style: TextStyles.semiBold(18.sp,
                              fontColor: AppColors().dynamicThemeColor),
                        ),
                      ),
                    ),
                  Gap(30.h),
                  if (controller.appliedTaxList.isNotEmpty ||
                      appController.appliedTaxList1.isNotEmpty)
                    Text(
                      'Tax',
                      style: TextStyles.bold(16.sp),
                    ),
                  Gap(12.h),
                  if (appController.appliedTaxList1.isNotEmpty)
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border(
                          left: const BorderSide(
                            width: 1,
                            color: Color(0xffD8DDE3),
                          ),
                          right: const BorderSide(
                            width: 1,
                            color: Color(0xffD8DDE3),
                          ),
                          top: const BorderSide(
                            width: 1,
                            color: Color(0xffD8DDE3),
                          ),
                          bottom: (controller.appliedTaxList.isEmpty)
                              ? const BorderSide(
                                  width: 1,
                                  color: Color(0xffD8DDE3),
                                )
                              : BorderSide.none,
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10.r),
                          topRight: Radius.circular(10.r),
                          bottomRight: Radius.circular(
                            (controller.appliedTaxList.isNotEmpty) ? 0.r : 10.r,
                          ),
                          bottomLeft: Radius.circular(
                            (controller.appliedTaxList.isNotEmpty) ? 0.r : 10.r,
                          ),
                        ),
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: appController.appliedTaxList1.length,
                        separatorBuilder: (BuildContext context, int index) =>
                            Separator(
                          color: AppColors.d9d9d9.withOpacity(0.5),
                        ),
                        itemBuilder: (context, i) {
                          TaxData data = appController.appliedTaxList1[i];
                          return GestureDetector(
                            onLongPress: () {
                              controller.onLongPressTax(pl, data: data);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 15.w),
                              height: 50.h,
                              width: Get.width,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      data.name ?? '',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyles.semiBold(16.sp),
                                    ),
                                  ),
                                  Gap(20.w),
                                  Text(
                                    '${double.parse(data.percentage.toString())} %',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  (appController.appliedTaxList1.isNotEmpty &&
                          controller.appliedTaxList.isNotEmpty)
                      ? const Separator(
                          color: Color(0xffD8DDE3),
                        )
                      : const SizedBox.shrink(),
                  if (controller.appliedTaxList.isNotEmpty)
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border(
                          top: (appController.appliedTaxList1.isEmpty)
                              ? const BorderSide(
                                  width: 1,
                                  color: Color(0xffD8DDE3),
                                )
                              : BorderSide.none,
                          left: const BorderSide(
                            width: 1,
                            color: Color(0xffD8DDE3),
                          ),
                          right: const BorderSide(
                            width: 1,
                            color: Color(0xffD8DDE3),
                          ),
                          bottom: const BorderSide(
                            width: 1,
                            color: Color(0xffD8DDE3),
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(
                            (appController.appliedTaxList1.isNotEmpty)
                                ? 0.r
                                : 10.r,
                          ),
                          topRight: Radius.circular(
                            (appController.appliedTaxList1.isNotEmpty)
                                ? 0.r
                                : 10.r,
                          ),
                          bottomLeft: Radius.circular(10.r),
                          bottomRight: Radius.circular(10.r),
                        ),
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.appliedTaxList.length,
                        itemBuilder: (context, i) {
                          TaxData data = controller.appliedTaxList[i];
                          return GestureDetector(
                            onLongPress: () {
                              controller.onLongPressTax(
                                pl,
                                data: data,
                                index: i,
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 15.w),
                              height: 50.h,
                              width: Get.width,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    data.name ?? '',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Text(
                                    '${double.parse(data.percentage.toString())} %',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) =>
                            const Separator(
                          color: Color(0xffD8DDE3),
                        ),
                      ),
                    ),
                  Gap(12.h),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
