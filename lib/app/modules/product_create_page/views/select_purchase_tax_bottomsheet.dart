part of 'product_create_page_view.dart';

class SelectPurchaseTaxBottomsheetView extends StatefulWidget {
  const SelectPurchaseTaxBottomsheetView({super.key});

  @override
  State<SelectPurchaseTaxBottomsheetView> createState() =>
      _SelectPurchaseTaxBottomsheetViewState();
}

class _SelectPurchaseTaxBottomsheetViewState
    extends State<SelectPurchaseTaxBottomsheetView> {
  ProductCreatePageController controller =
      Get.find<ProductCreatePageController>();

  setData() {
    for (var element in controller.purchaseTaxList) {
      if (controller.selectedPurchaseTaxWithValue.isEmpty) {
        element.isSelected = false;
      } else {
        for (var purchase in controller.selectedPurchaseTaxWithValue) {
          if (element.isSelected == false) {
            if (element.id == purchase.id) {
              element.isSelected = true;
            } else {
              element.isSelected = false;
            }
          }
          // controller.update();
        }
      }
    }

    for (var element in controller.purchasegstDataList) {
      if (controller.selectedPurchaseTaxWithValue.isEmpty) {
        element.isSelected = false;
      } else {
        for (var purchase in controller.selectedPurchaseTaxWithValue) {
          if (element.isSelected == false) {
            if (element.id == purchase.id) {
              element.isSelected = true;
            } else {
              element.isSelected = false;
            }
          }
          // controller.update();
        }
      }
    }
  }

  @override
  void initState() {
    setData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      height: MediaQuery.of(context).size.height - 140.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tax List & Add New Tax',
            style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
          ).paddingOnly(left: 15.w),
          TextButton.icon(
            onPressed: controller.addNewPurchaseTaxPressed,
            icon: Assets.icons.add.svg(),
            label: Text(
              'Add New Tax',
              style: TextStyles.semiBold(14, fontColor: AppColors.green),
            ),
          ).paddingOnly(left: 15.w),
          controller.purchaseTaxList.isEmpty &&
                  controller.purchasegstDataList.isEmpty
              ? Expanded(
                  child: Center(
                      child: Text(
                    'No Tax Found.',
                    style: TextStyles.semiBold(14),
                  )),
                )
              : Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        /// ======== CUSTOM ADDED TAX (LISTING) ========
                        GetBuilder<ProductCreatePageController>(
                            builder: (ctrl) {
                          return ListView.separated(
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            physics: const NeverScrollableScrollPhysics(),
                            separatorBuilder: (context, index) => Gap(5.sp),
                            itemCount: controller.purchaseTaxList.length,
                            itemBuilder: (context, index) {
                              return Container(
                                padding: EdgeInsets.only(right: 10.w),
                                decoration: BoxDecoration(
                                  color: AppColors.webBg,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    if (controller.purchaseTaxList[index]
                                            .isSelected ==
                                        true) {
                                      controller.purchaseTaxList[index]
                                          .isSelected = false;
                                    } else {
                                      controller.purchaseTaxList[index]
                                          .isSelected = true;
                                    }
                                    controller.update();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: 16.w, right: 10.w),
                                    decoration: BoxDecoration(
                                      color: AppColors.webBg,
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    height: 68.h,
                                    child: Row(
                                      children: [
                                        CustomCheckbox(
                                          value: controller
                                                  .purchaseTaxList[index]
                                                  .isSelected ??
                                              false,
                                          size: 18.sp,
                                          activeColor: AppColors.green,
                                          onChanged: (newVal) {
                                            controller.purchaseTaxList[index]
                                                .isSelected = newVal;
                                            controller.update();
                                          },
                                        ),
                                        Gap(30.w),
                                        Text(
                                          controller.purchaseTaxList[index]
                                                  .label ??
                                              '',
                                          style: TextStyles.bold(
                                            14,
                                            fontColor: AppColors.black,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          '${controller.purchaseTaxList[index].value} %',
                                          style: TextStyles.bold(
                                            14,
                                            fontColor: AppColors.grey929da9,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }),

                        /// ======== GST DATA (LISTING) ========
                        GetBuilder<ProductCreatePageController>(
                            builder: (ctrl) {
                          return ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.purchasegstDataList.length,
                            separatorBuilder: (context, index) => Gap(5.sp),
                            padding: EdgeInsets.only(
                                top: 5.h, left: 15.w, right: 15.w, bottom: 0.h),
                            itemBuilder: (context, index) {
                              return Container(
                                padding: EdgeInsets.only(right: 10.w),
                                decoration: BoxDecoration(
                                  color: AppColors.webBg,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    if (controller.purchasegstDataList[index]
                                            .isSelected ==
                                        true) {
                                      controller.purchasegstDataList[index]
                                          .isSelected = false;
                                    } else {
                                      controller.purchasegstDataList[index]
                                          .isSelected = true;
                                    }
                                    controller.update();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: 16.w, right: 10.w),
                                    decoration: BoxDecoration(
                                      color: AppColors.webBg,
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    height: 68.h,
                                    child: Row(
                                      children: [
                                        CustomCheckbox(
                                          value: controller
                                                  .purchasegstDataList[index]
                                                  .isSelected ??
                                              false,
                                          size: 18.sp,
                                          activeColor: AppColors.green,
                                          onChanged: (newVal) {
                                            controller
                                                .purchasegstDataList[index]
                                                .isSelected = newVal;
                                            controller.update();
                                          },
                                        ),
                                        Gap(30.w),
                                        Text(
                                          '${controller.purchasegstDataList[index].label!}@ ${controller.purchasegstDataList[index].value}%',
                                          style: TextStyles.bold(
                                            14,
                                            fontColor: AppColors.black,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          '${controller.purchasegstDataList[index].value} %',
                                          style: TextStyles.bold(
                                            14,
                                            fontColor: AppColors.grey929da9,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ),
          if (controller.purchaseTaxList.isNotEmpty ||
              controller.purchasegstDataList.isNotEmpty)
            Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                  top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
              child: CommonButton(
                onPressed: () {
                  controller.onSavePurchaseSelectedTax();
                  /*if (controller.purchaseTaxList
                          .any((element) => element.isSelected == true) ||
                      controller.purchasegstDataList
                          .any((element) => element.isSelected == true)) {
                    controller.onSavePurchaseSelectedTax();
                  } else {
                    appController.showToast('Please select at least one tax');
                  }*/
                },
                widget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Save',
                      style: TextStyles.semiBold(
                        18,
                        fontColor: AppColors.white,
                      ),
                    ),
                    const Gap(10),
                    Assets.icons.nextArrow.svg(),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
