import '../../../../exports.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../controllers/service_create_page_controller.dart';

class SelectServicePurchaseTaxBottomsheetView extends StatefulWidget {
  const SelectServicePurchaseTaxBottomsheetView({super.key});

  @override
  State<SelectServicePurchaseTaxBottomsheetView> createState() =>
      _SelectServicePurchaseTaxBottomsheetViewState();
}

class _SelectServicePurchaseTaxBottomsheetViewState
    extends State<SelectServicePurchaseTaxBottomsheetView> {
  ServiceCreatePageController controller =
      Get.find<ServiceCreatePageController>();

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

    for (var element in controller.purchaseGstDataList) {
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
          ),
          controller.purchaseTaxList.isEmpty &&
                  controller.purchaseGstDataList.isEmpty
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
                        GetBuilder<ServiceCreatePageController>(
                            builder: (ctrl) {
                          return ListView.separated(
                            shrinkWrap: true,
                            separatorBuilder: (context, index) => Gap(5.h),
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.purchaseTaxList.length,
                            itemBuilder: (context, index) {
                              return Obx(() => GestureDetector(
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
                                        borderRadius:
                                            BorderRadius.circular(10.r),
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
                                  ));
                            },
                          );
                        }),

                        /// ======== GST DATA (LISTING) ========
                        GetBuilder<ServiceCreatePageController>(
                            builder: (ctrl) {
                          return ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.purchaseGstDataList.length,
                            separatorBuilder: (context, index) => Gap(5.sp),
                            padding: EdgeInsets.only(
                                top: 5.h,
                                left: 15.sp,
                                right: 15.sp,
                                bottom: 0.sp),
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  if (controller.purchaseGstDataList[index]
                                          .isSelected ==
                                      true) {
                                    controller.purchaseGstDataList[index]
                                        .isSelected = false;
                                  } else {
                                    controller.purchaseGstDataList[index]
                                        .isSelected = true;
                                  }
                                  controller.update();
                                },
                                child: Container(
                                  padding:
                                      EdgeInsets.only(left: 16.w, right: 10.w),
                                  decoration: BoxDecoration(
                                    color: AppColors.webBg,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  height: 68.h,
                                  child: Row(
                                    children: [
                                      CustomCheckbox(
                                        value: controller
                                                .purchaseGstDataList[index]
                                                .isSelected ??
                                            false,
                                        size: 18.sp,
                                        activeColor: AppColors.green,
                                        onChanged: (newVal) {
                                          controller.purchaseGstDataList[index]
                                              .isSelected = newVal;
                                          controller.update();
                                        },
                                      ),
                                      Gap(30.w),
                                      Text(
                                        '${controller.purchaseGstDataList[index].label}@ ${controller.purchaseGstDataList[index].value}%',
                                        style: TextStyles.bold(
                                          14,
                                          fontColor: AppColors.black,
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        '${controller.purchaseGstDataList[index].value} %',
                                        style: TextStyles.bold(
                                          14,
                                          fontColor: AppColors.grey929da9,
                                        ),
                                      ),
                                    ],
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
          if (controller.purchaseGstDataList.isNotEmpty ||
              controller.purchaseTaxList.isNotEmpty)
            Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                  top: 10.h, bottom: 10.h, left: 20.w, right: 20.w),
              child: CommonButton(
                widget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Continue',
                      style: TextStyles.semiBold(
                        18,
                        fontColor: AppColors.white,
                      ),
                    ),
                    const Gap(10),
                    Assets.icons.nextArrow.svg(),
                  ],
                ),
                onPressed: () {
                  controller.onSavePurchaseSelectedTax();
                  /*if (controller.purchaseTaxList
                          .any((element) => element.isSelected == true) ||
                      controller.purchaseGstDataList
                          .any((element) => element.isSelected == true)) {
                    controller.onSavePurchaseSelectedTax();
                  } else {
                    appController.showToast('Please select at least one tax');
                  }*/
                },
              ),
            ),
        ],
      ),
    );
  }
}
