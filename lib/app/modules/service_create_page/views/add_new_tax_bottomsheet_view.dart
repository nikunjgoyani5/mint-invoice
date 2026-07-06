part of 'service_create_page_view.dart';

class ServiceAddNewTaxBottomsheetView
    extends GetView<ServiceCreatePageController> {
  final String type;

  const ServiceAddNewTaxBottomsheetView({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
          constraints: BoxConstraints(maxHeight: Get.height),
          child: SingleChildScrollView(
            child: CommonBottomSheet(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Add New Tax',
                    style:
                        TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                  ).paddingOnly(left: 20.w),
                  Gap(20.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Label',
                                style: TextStyles.semiBold(14.sp),
                              ),
                              Gap(10.sp),
                              CommonTextField(
                                maxLines: 1,
                                controller: controller.newTaxLabelController,
                                keyboardType: TextInputType.streetAddress,
                                focusNode: controller.addTaxLblFocusNode,
                                hintText: 'Enter Label (GST/TDS)',
                                validator: (p0) {
                                  if (p0 == null || p0.isEmpty) {
                                    return S.of(context).pleaseEnterACity;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                        Gap(12.sp),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Tax in Percentage',
                                style: TextStyles.semiBold(14.sp),
                              ),
                              Gap(10.sp),
                              CommonTextField(
                                maxLines: 1,
                                controller:
                                    controller.newTaxPercentageController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  TwoDecimalInputFormatter(),
                                ],
                                hintText: 'Enter Tax in Percentage',
                                onChanged: (val) {
                                  controller.onChnagedTaxAmountPr(val,
                                      controller.newTaxPercentageController);
                                },
                                validator: (p0) {
                                  if (p0 == null || p0.isEmpty) {
                                    return S.of(context).pleaseEnterAPostalCode;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(100.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: CommonButton(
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
                      onPressed: () {
                        if (controller.newTaxLabelController.text.isEmpty) {
                          appController.showToast('Please enter label');
                        } else if (controller
                            .newTaxPercentageController.text.isEmpty) {
                          appController.showToast('Please enter percentage');
                        } else {
                          if (controller.sellingGSTTax.isNotEmpty) {
                            if (controller.newTaxLabelController.text
                                        .toLowerCase() ==
                                    controller.sellingGSTTax['label']
                                        .toLowerCase() &&
                                num.parse(controller
                                        .newTaxPercentageController.text) ==
                                    controller.sellingGSTTax['value']) {
                              appController.showToast('Tax already added');
                            } else {
                              if (controller
                                  .customTaxControllerList.isNotEmpty) {
                                if (controller.taxList.any(
                                  (e) => (e.label ==
                                          controller
                                              .newTaxLabelController.text &&
                                      e.value ==
                                          double.parse(controller
                                              .newTaxPercentageController
                                              .text)),
                                )) {
                                  appController.showToast('Tax already added');
                                } else {
                                  controller.onPressedContinue(type);
                                  controller.onPressedTotalTax();
                                }
                              }
                            }
                          } else {
                            if (type == 'Selling') {
                              if (controller.taxList.any(
                                (e) => (e.label ==
                                        controller.newTaxLabelController.text &&
                                    e.value ==
                                        double.parse(controller
                                            .newTaxPercentageController.text)),
                              )) {
                                appController.showToast('Tax already added');
                              } else {
                                controller.onPressedContinue(type);
                              }
                            } else {
                              if (controller.purchaseTaxList.any(
                                (e) => (e.label ==
                                        controller.newTaxLabelController.text &&
                                    e.value ==
                                        double.parse(controller
                                            .newTaxPercentageController.text)),
                              )) {
                                appController.showToast('Tax already added');
                              } else {
                                controller.onPressedContinue(type);
                              }
                            }
                          }
                        }
                      },
                    ),
                  ),
                  Gap(20.h)
                ],
              ),
            ),
          ),
        ));
  }
}
