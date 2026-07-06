part of 'service_create_page_view.dart';

class ServiceSelectTaxBottomsheetView extends StatefulWidget {
  const ServiceSelectTaxBottomsheetView({super.key});

  @override
  State<ServiceSelectTaxBottomsheetView> createState() =>
      _ServiceSelectTaxBottomsheetViewState();
}

class _ServiceSelectTaxBottomsheetViewState
    extends State<ServiceSelectTaxBottomsheetView> {
  ServiceCreatePageController controller =
      Get.find<ServiceCreatePageController>();

  setData() {
    for (var element in controller.taxList) {
      if (controller.selectedSellingTaxWithValue.isEmpty) {
        element.isSelected = false;
      } else {
        for (var selling in controller.selectedSellingTaxWithValue) {
          if (element.isSelected == false) {
            if (element.id == selling.id) {
              element.isSelected = true;
            } else {
              element.isSelected = false;
            }
            // controller.update();
          }
        }
      }
    }
    for (var element in controller.gstDataList) {
      if (controller.selectedSellingTaxWithValue.isEmpty) {
        element.isSelected = false;
      } else {
        for (var selling in controller.selectedSellingTaxWithValue) {
          if (element.isSelected == false) {
            if (element.id == selling.id) {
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
          ).paddingOnly(left: 20.w),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: TextButton.icon(
              onPressed: controller.addNewTaxPressed,
              icon: Assets.icons.add.svg(),
              label: Text(
                'Add New Tax',
                style: TextStyles.semiBold(14, fontColor: AppColors.green),
              ),
            ),
          ),
          controller.taxList.isEmpty && controller.gstDataList.isEmpty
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
                            itemCount: controller.taxList.length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Obx(() => GestureDetector(
                                    onTap: () {
                                      if (controller
                                              .taxList[index].isSelected ==
                                          true) {
                                        controller.taxList[index].isSelected =
                                            false;
                                      } else {
                                        controller.taxList[index].isSelected =
                                            true;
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
                                            value: controller.taxList[index]
                                                    .isSelected ??
                                                false,
                                            size: 18.sp,
                                            activeColor:
                                                AppColors().dynamicThemeColor,
                                            onChanged: (newVal) {
                                              controller.taxList[index]
                                                  .isSelected = newVal;
                                              controller.update();
                                            },
                                          ),
                                          Gap(30.w),
                                          Text(
                                            controller.taxList[index].label ??
                                                '',
                                            style: TextStyles.bold(
                                              14,
                                              fontColor: AppColors.black,
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            '${controller.taxList[index].value ?? '0'} %',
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
                            itemCount: controller.gstDataList.length,
                            separatorBuilder: (context, index) => Gap(5.sp),
                            padding: EdgeInsets.only(
                                top: 5.h,
                                left: 15.sp,
                                right: 15.sp,
                                bottom: 0.sp),
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  if (controller
                                          .gstDataList[index].isSelected ==
                                      true) {
                                    controller.gstDataList[index].isSelected =
                                        false;
                                  } else {
                                    controller.gstDataList[index].isSelected =
                                        true;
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
                                        value: controller.gstDataList[index]
                                                .isSelected ??
                                            false,
                                        size: 18.sp,
                                        activeColor: AppColors.green,
                                        onChanged: (newVal) {
                                          controller.gstDataList[index]
                                              .isSelected = newVal;
                                          controller.update();
                                        },
                                      ),
                                      Gap(30.w),
                                      Text(
                                        '${controller.gstDataList[index].label}@ ${controller.gstDataList[index].value}%',
                                        style: TextStyles.bold(
                                          14,
                                          fontColor: AppColors.black,
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        '${controller.gstDataList[index].value} %',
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
          if (controller.gstDataList.isNotEmpty ||
              controller.taxList.isNotEmpty)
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
                  controller.onSaveSelectedTax();
                  /*if (controller.taxList
                          .any((element) => element.isSelected == true) ||
                      controller.gstDataList
                          .any((element) => element.isSelected == true)) {
                    controller.onSaveSelectedTax();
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
