import '../../../../exports.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../controllers/payment_info_page_controller.dart';

part 'any_other_mode_info_view.dart';
part 'bank_info_view.dart';
part 'cheque_info_view.dart';
part 'paypal_info_view.dart';

class PaymentInfoPageView extends GetView<PaymentInfoPageController> {
  const PaymentInfoPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentInfoPageController>(builder: (ctrl) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            Get.arguments == 'PaymentOut' ? 'Payment Method' : 'Payment Info',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
        ),
        floatingActionButton: ctrl.isCheckPaymentInfoValid()
            ? null
            : FloatingActionButton(
                onPressed: ctrl.onClickAddPayment,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50)),
                child: Container(
                  height: 62,
                  width: 62,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: AppColors.blueShade2nd),
                  child: Assets.icons.add
                      .svg(color: AppColors.white, height: 23, width: 23),
                ),
              ),
        body: ctrl.isCheckPaymentInfoValid()
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: InkWell(
                      onTap: ctrl.onClickAddPayment,
                      child: Assets.images.addPaymentDarkBtn.svg(),
                    ),
                  ),
                  Gap(15.h),
                  Text(
                    'No Method Found',
                    style: TextStyles.bold(18.sp),
                  ),
                  Text(
                    'You don’t have any bank account added',
                    style: TextStyles.semiBold(16.sp,
                        fontColor: AppColors.grey929da9),
                  ),
                ],
              )
            : Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (ctrl.data == 'Invoice')
                        if (ctrl.createInvoicePageController.selectedBankInfo
                            .isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Bank Transfer',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              for (int i = 0;
                                  i <
                                      ctrl.createInvoicePageController
                                          .selectedBankInfo.length;
                                  i++)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        for (var element in appController
                                                .allPaymentMethod
                                                .data
                                                ?.bankTransfer ??
                                            []) {
                                          if (element.id ==
                                              ctrl.createInvoicePageController
                                                  .selectedBankInfo[i].id) {
                                            element.isSelected = false;
                                            appController.update();
                                          }
                                        }
                                        controller.createInvoicePageController
                                            .selectedBankInfo
                                            .remove(ctrl
                                                .createInvoicePageController
                                                .selectedBankInfo[i]);
                                        if (controller
                                            .createInvoicePageController
                                            .selectedBankInfo
                                            .isEmpty) {
                                          controller.createInvoicePageController
                                              .selectedPaymentInfo
                                              .remove('Bank Transfer');
                                        }
                                        controller.createInvoicePageController
                                            .update();
                                        controller.update();
                                      },
                                      child: Assets.icons.closeRounded
                                          .svg()
                                          .paddingOnly(top: 20.h),
                                    ),
                                    Gap(10.w),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.bankTransfer ??
                                              []) {
                                            for (var bank in ctrl
                                                .createInvoicePageController
                                                .selectedBankInfo) {
                                              if (element.id == bank.id) {
                                                element.isSelected = true;
                                              }
                                            }
                                          }
                                          Get.to(() => const BankInfoView());
                                        },
                                        onLongPress: () {
                                          controller.onHoldPaymentMethod(
                                              'Bank Transfer',
                                              ctrl.createInvoicePageController
                                                  .selectedBankInfo[i]);
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.sp),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          decoration: BoxDecoration(
                                              color: AppColors.f9f9f9,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ]),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                height: 30,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                decoration: BoxDecoration(
                                                    border: Border(
                                                        left: BorderSide(
                                                            color: AppColors()
                                                                .dynamicThemeColor,
                                                            width: 3))),
                                                child: Row(
                                                  children: [
                                                    Assets.icons.bankTransfer.svg(
                                                        color: AppColors()
                                                            .dynamicThemeColor,
                                                        height: 20),
                                                    Gap(10.sp),
                                                    Expanded(
                                                      child: Text(
                                                        ctrl
                                                                .createInvoicePageController
                                                                .selectedBankInfo[
                                                                    i]
                                                                .bankName ??
                                                            '',
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        maxLines: 1,
                                                        style: TextStyles.semiBold(
                                                            16.sp,
                                                            fontColor: AppColors()
                                                                .dynamicThemeColor),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                        child: Text(
                                                      'Name :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    )),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createInvoicePageController
                                                                  .selectedBankInfo[
                                                                      i]
                                                                  .accountHolderName ??
                                                              '',
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                        child: Text(
                                                      'Account No :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    )),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createInvoicePageController
                                                                  .selectedBankInfo[
                                                                      i]
                                                                  .accountNumber ??
                                                              '',
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                        child: Text(
                                                      'IFSC Code :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    )),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createInvoicePageController
                                                                  .selectedBankInfo[
                                                                      i]
                                                                  .ifscCode ??
                                                              '',
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              if (ctrl
                                                      .createInvoicePageController
                                                      .selectedBankInfo[i]
                                                      .branchName
                                                      ?.isNotEmpty ??
                                                  false)
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 15),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                          child: Text(
                                                        'Branch Name :',
                                                        style: TextStyles.semiBold(
                                                            16.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      )),
                                                      Expanded(
                                                          flex: 2,
                                                          child: Text(
                                                            ctrl
                                                                    .createInvoicePageController
                                                                    .selectedBankInfo[
                                                                        i]
                                                                    .branchName ??
                                                                '',
                                                            style: TextStyles
                                                                .regular(16.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .black),
                                                          ))
                                                    ],
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                      if (ctrl.data == 'Estimate')
                        if (ctrl.createEstimatePageController.selectedBankInfo
                            .isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Bank Transfer',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              for (int i = 0;
                                  i <
                                      ctrl.createEstimatePageController
                                          .selectedBankInfo.length;
                                  i++)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        for (var element in appController
                                                .allPaymentMethod
                                                .data
                                                ?.bankTransfer ??
                                            []) {
                                          if (element.id ==
                                              ctrl.createEstimatePageController
                                                  .selectedBankInfo[i].id) {
                                            element.isSelected = false;
                                            appController.update();
                                          }
                                        }
                                        controller.createEstimatePageController
                                            .selectedBankInfo
                                            .remove(ctrl
                                                .createEstimatePageController
                                                .selectedBankInfo[i]);
                                        if (controller
                                            .createEstimatePageController
                                            .selectedBankInfo
                                            .isEmpty) {
                                          controller
                                              .createEstimatePageController
                                              .selectedPaymentInfo
                                              .remove('Bank Transfer');
                                        }

                                        controller.createEstimatePageController
                                            .update();
                                        controller.update();
                                      },
                                      child: Assets.icons.closeRounded
                                          .svg()
                                          .paddingOnly(top: 20.h),
                                    ),
                                    Gap(10.w),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.bankTransfer ??
                                              []) {
                                            for (var bank in ctrl
                                                .createEstimatePageController
                                                .selectedBankInfo) {
                                              if (element.id == bank.id) {
                                                element.isSelected = true;
                                              }
                                            }
                                          }
                                          Get.to(() => const BankInfoView());
                                        },
                                        onLongPress: () {
                                          controller.onHoldPaymentMethod(
                                              'Bank Transfer',
                                              ctrl.createEstimatePageController
                                                  .selectedBankInfo[i]);
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.sp),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          decoration: BoxDecoration(
                                              color: AppColors.f9f9f9,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ]),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                height: 30,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                decoration: BoxDecoration(
                                                    border: Border(
                                                        left: BorderSide(
                                                            color: AppColors()
                                                                .dynamicThemeColor,
                                                            width: 3))),
                                                child: Row(
                                                  children: [
                                                    Assets.icons.bankTransfer.svg(
                                                        color: AppColors()
                                                            .dynamicThemeColor,
                                                        height: 20),
                                                    Gap(10.sp),
                                                    Expanded(
                                                      child: Text(
                                                        ctrl
                                                                .createEstimatePageController
                                                                .selectedBankInfo[
                                                                    i]
                                                                .bankName ??
                                                            '',
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyles.semiBold(
                                                            16.sp,
                                                            fontColor: AppColors()
                                                                .dynamicThemeColor),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        'Name :',
                                                        style: TextStyles.semiBold(
                                                            16.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      ),
                                                    ),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createEstimatePageController
                                                                  .selectedBankInfo[
                                                                      i]
                                                                  .accountHolderName ??
                                                              '',
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                        child: Text(
                                                      'Account No :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    )),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createEstimatePageController
                                                                  .selectedBankInfo[
                                                                      i]
                                                                  .accountNumber ??
                                                              '',
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                        child: Text(
                                                      'IFSC Code :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    )),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createEstimatePageController
                                                                  .selectedBankInfo[
                                                                      i]
                                                                  .ifscCode ??
                                                              '',
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              if (ctrl
                                                      .createEstimatePageController
                                                      .selectedBankInfo[i]
                                                      .branchName
                                                      ?.isNotEmpty ??
                                                  false)
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 15),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                          child: Text(
                                                        'Branch Name :',
                                                        style: TextStyles.semiBold(
                                                            16.sp,
                                                            fontColor: AppColors
                                                                .grey929da9),
                                                      )),
                                                      Expanded(
                                                          flex: 2,
                                                          child: Text(
                                                            ctrl
                                                                    .createEstimatePageController
                                                                    .selectedBankInfo[
                                                                        i]
                                                                    .branchName ??
                                                                '',
                                                            maxLines: 2,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyles
                                                                .regular(16.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .black),
                                                          ))
                                                    ],
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                      if (ctrl.data == 'Invoice')
                        if (ctrl.createInvoicePageController.selectedPaypalAc
                            .isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Paypal',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              for (int i = 0;
                                  i <
                                      ctrl.createInvoicePageController
                                          .selectedPaypalAc.length;
                                  i++)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.paypal ??
                                              []) {
                                            if (element.id ==
                                                ctrl.createInvoicePageController
                                                    .selectedPaypalAc[i].id) {
                                              element.isSelected = false;
                                              appController.update();
                                            }
                                          }
                                          controller.createInvoicePageController
                                              .selectedPaypalAc
                                              .remove(ctrl
                                                  .createInvoicePageController
                                                  .selectedPaypalAc[i]);
                                          if (controller
                                              .createInvoicePageController
                                              .selectedPaypalAc
                                              .isEmpty) {
                                            controller
                                                .createInvoicePageController
                                                .selectedPaymentInfo
                                                .remove('Paypal');
                                          }
                                          controller.createInvoicePageController
                                              .update();
                                          controller.update();
                                        },
                                        child: Assets.icons.closeRounded
                                            .svg()
                                            .paddingOnly(top: 20.h)),
                                    Gap(20.w),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.paypal ??
                                              []) {
                                            for (var paypal in ctrl
                                                .createInvoicePageController
                                                .selectedPaypalAc) {
                                              if (element.id == paypal.id) {
                                                element.isSelected = true;
                                              }
                                            }
                                          }
                                          Get.to(() => const PaypalInfoView());
                                        },
                                        onLongPress: () {
                                          controller.onHoldPaymentMethod(
                                              'Paypal',
                                              ctrl.createInvoicePageController
                                                  .selectedPaypalAc[i]);
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.sp),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          decoration: BoxDecoration(
                                              color: AppColors.f9f9f9,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ]),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Name :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                    Gap(10.h),
                                                    Expanded(
                                                        child: Text(
                                                      ctrl
                                                              .createInvoicePageController
                                                              .selectedPaypalAc[
                                                                  i]
                                                              .accountHolderName ??
                                                          '',
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyles.regular(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.black),
                                                    ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Paypal Id :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                    Gap(10.h),
                                                    Expanded(
                                                        child: Text(
                                                      ctrl
                                                              .createInvoicePageController
                                                              .selectedPaypalAc[
                                                                  i]
                                                              .paypalId ??
                                                          '',
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyles.regular(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.black),
                                                    ))
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                      if (ctrl.data == 'Estimate')
                        if (ctrl.createEstimatePageController.selectedPaypalAc
                            .isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Paypal',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              for (int i = 0;
                                  i <
                                      ctrl.createEstimatePageController
                                          .selectedPaypalAc.length;
                                  i++)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        for (var element in appController
                                                .allPaymentMethod
                                                .data
                                                ?.paypal ??
                                            []) {
                                          if (element.id ==
                                              ctrl.createEstimatePageController
                                                  .selectedPaypalAc[i].id) {
                                            element.isSelected = false;
                                            appController.update();
                                          }
                                        }
                                        controller.createEstimatePageController
                                            .selectedPaypalAc
                                            .remove(ctrl
                                                .createEstimatePageController
                                                .selectedPaypalAc[i]);
                                        if (controller
                                            .createEstimatePageController
                                            .selectedPaypalAc
                                            .isEmpty) {
                                          controller
                                              .createEstimatePageController
                                              .selectedPaymentInfo
                                              .remove('Paypal');
                                        }

                                        controller.createEstimatePageController
                                            .update();
                                        controller.update();
                                      },
                                      child: Assets.icons.closeRounded
                                          .svg()
                                          .paddingOnly(top: 20.h),
                                    ),
                                    Gap(10.w),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.paypal ??
                                              []) {
                                            for (var paypal in ctrl
                                                .createEstimatePageController
                                                .selectedPaypalAc) {
                                              if (element.id == paypal.id) {
                                                element.isSelected = true;
                                              }
                                            }
                                          }
                                          Get.to(() => const PaypalInfoView());
                                        },
                                        onLongPress: () {
                                          controller.onHoldPaymentMethod(
                                              'Paypal',
                                              ctrl.createEstimatePageController
                                                  .selectedPaypalAc[i]);
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.sp),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          decoration: BoxDecoration(
                                              color: AppColors.f9f9f9,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ]),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                        child: Text(
                                                      'Name :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    )),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createEstimatePageController
                                                                  .selectedPaypalAc[
                                                                      i]
                                                                  .accountHolderName ??
                                                              '',
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                        child: Text(
                                                      'Paypal Id :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    )),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createEstimatePageController
                                                                  .selectedPaypalAc[
                                                                      i]
                                                                  .paypalId ??
                                                              '',
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                      if (ctrl.data == 'Invoice')
                        if (ctrl.createInvoicePageController.selectedchecqe
                            .isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Cheque',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              for (int i = 0;
                                  i <
                                      ctrl.createInvoicePageController
                                          .selectedchecqe.length;
                                  i++)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        for (var element in appController
                                                .allPaymentMethod
                                                .data
                                                ?.cheque ??
                                            []) {
                                          if (element.id ==
                                              ctrl.createInvoicePageController
                                                  .selectedchecqe[i].id) {
                                            element.isSelected = false;
                                            appController.update();
                                          }
                                        }
                                        controller.createInvoicePageController
                                            .selectedchecqe
                                            .remove(ctrl
                                                .createInvoicePageController
                                                .selectedchecqe[i]);
                                        if (controller
                                            .createInvoicePageController
                                            .selectedchecqe
                                            .isEmpty) {
                                          controller.createInvoicePageController
                                              .selectedPaymentInfo
                                              .remove('Cheque');
                                        }
                                        controller.createInvoicePageController
                                            .update();
                                        controller.update();
                                      },
                                      child: Assets.icons.closeRounded
                                          .svg()
                                          .paddingOnly(top: 20.h),
                                    ),
                                    Gap(20.w),
                                    Expanded(
                                      child: GestureDetector(
                                        onLongPress: () {
                                          controller.onHoldPaymentMethod(
                                              'Cheque',
                                              ctrl.createInvoicePageController
                                                  .selectedchecqe[i]);
                                        },
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.cheque ??
                                              []) {
                                            for (var cheque in ctrl
                                                .createInvoicePageController
                                                .selectedchecqe) {
                                              if (element.id == cheque.id) {
                                                element.isSelected = true;
                                              }
                                            }
                                          }
                                          Get.to(() => const ChequeInfoView());
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.sp),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          decoration: BoxDecoration(
                                              color: AppColors.f9f9f9,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ]),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Name :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                    Gap(10.w),
                                                    Expanded(
                                                        child: Text(
                                                      ctrl
                                                              .createInvoicePageController
                                                              .selectedchecqe[i]
                                                              .accountHolderName ??
                                                          '',
                                                      style: TextStyles.regular(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.black),
                                                    ))
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                      if (ctrl.data == 'Estimate')
                        if (ctrl.createEstimatePageController.selectedchecqe
                            .isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Cheque',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              for (int i = 0;
                                  i <
                                      ctrl.createEstimatePageController
                                          .selectedchecqe.length;
                                  i++)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        for (var element in appController
                                                .allPaymentMethod
                                                .data
                                                ?.cheque ??
                                            []) {
                                          if (element.id ==
                                              ctrl.createEstimatePageController
                                                  .selectedchecqe[i].id) {
                                            element.isSelected = false;
                                            appController.update();
                                          }
                                        }
                                        controller.createEstimatePageController
                                            .selectedchecqe
                                            .remove(ctrl
                                                .createEstimatePageController
                                                .selectedchecqe[i]);
                                        if (controller
                                            .createEstimatePageController
                                            .selectedchecqe
                                            .isEmpty) {
                                          controller
                                              .createEstimatePageController
                                              .selectedPaymentInfo
                                              .remove('Cheque');
                                        }
                                        controller.createEstimatePageController
                                            .update();
                                        controller.update();
                                      },
                                      child: Assets.icons.closeRounded
                                          .svg()
                                          .paddingOnly(top: 20.h),
                                    ),
                                    Gap(10.w),
                                    Expanded(
                                      child: GestureDetector(
                                        onLongPress: () {
                                          controller.onHoldPaymentMethod(
                                              'Cheque',
                                              ctrl.createEstimatePageController
                                                  .selectedchecqe[i]);
                                        },
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.cheque ??
                                              []) {
                                            for (var cheque in ctrl
                                                .createEstimatePageController
                                                .selectedchecqe) {
                                              if (element.id == cheque.id) {
                                                element.isSelected = true;
                                              }
                                            }
                                          }
                                          Get.to(() => const ChequeInfoView());
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.sp),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          decoration: BoxDecoration(
                                              color: AppColors.f9f9f9,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ]),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Name :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                    Gap(10.w),
                                                    Expanded(
                                                        child: Text(
                                                      ctrl
                                                              .createEstimatePageController
                                                              .selectedchecqe[i]
                                                              .accountHolderName ??
                                                          '',
                                                      style: TextStyles.regular(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.black),
                                                    ))
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                      if (ctrl.data == 'Invoice')
                        if (ctrl.createInvoicePageController
                            .selectedAnyOtherMethod.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Any Other',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              for (int i = 0;
                                  i <
                                      ctrl.createInvoicePageController
                                          .selectedAnyOtherMethod.length;
                                  i++)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        for (var element in appController
                                                .allPaymentMethod
                                                .data
                                                ?.otherPayments ??
                                            []) {
                                          if (element.id ==
                                              ctrl
                                                  .createInvoicePageController
                                                  .selectedAnyOtherMethod[i]
                                                  .id) {
                                            element.isSelected = false;
                                            appController.update();
                                          }
                                        }
                                        controller.createInvoicePageController
                                            .selectedAnyOtherMethod
                                            .remove(ctrl
                                                .createInvoicePageController
                                                .selectedAnyOtherMethod[i]);
                                        if (controller
                                            .createInvoicePageController
                                            .selectedAnyOtherMethod
                                            .isEmpty) {
                                          controller.createInvoicePageController
                                              .selectedPaymentInfo
                                              .remove('Any Other');
                                        }
                                        controller.createInvoicePageController
                                            .update();
                                        controller.update();
                                      },
                                      child: Assets.icons.closeRounded
                                          .svg()
                                          .paddingOnly(top: 10.h),
                                    ),
                                    Gap(20.w),
                                    Expanded(
                                      child: GestureDetector(
                                        onLongPress: () {
                                          controller.onHoldPaymentMethod(
                                              'Any Other',
                                              ctrl.createInvoicePageController
                                                  .selectedAnyOtherMethod[i]);
                                        },
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.otherPayments ??
                                              []) {
                                            for (var other in ctrl
                                                .createInvoicePageController
                                                .selectedAnyOtherMethod) {
                                              if (element.id == other.id) {
                                                element.isSelected = true;
                                              }
                                            }
                                          }
                                          Get.to(() =>
                                              const AnyOtherModeInfoView());
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.sp),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          decoration: BoxDecoration(
                                              color: AppColors.f9f9f9,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ]),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Mode Name :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                    Gap(10.w),
                                                    Expanded(
                                                        child: Text(
                                                      ctrl
                                                              .createInvoicePageController
                                                              .selectedAnyOtherMethod[
                                                                  i]
                                                              .mode ??
                                                          '',
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyles.regular(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.black),
                                                    ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      'Mode Address :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                    Gap(10.w),
                                                    Expanded(
                                                        child: Text(
                                                      ctrl
                                                              .createInvoicePageController
                                                              .selectedAnyOtherMethod[
                                                                  i]
                                                              .address ??
                                                          '',
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyles.regular(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.black),
                                                    ))
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                      if (ctrl.data == 'Estimate')
                        if (ctrl.createEstimatePageController
                            .selectedAnyOtherMethod.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Any Other',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              for (int i = 0;
                                  i <
                                      ctrl.createEstimatePageController
                                          .selectedAnyOtherMethod.length;
                                  i++)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        for (var element in appController
                                                .allPaymentMethod
                                                .data
                                                ?.otherPayments ??
                                            []) {
                                          if (element.id ==
                                              ctrl
                                                  .createEstimatePageController
                                                  .selectedAnyOtherMethod[i]
                                                  .id) {
                                            element.isSelected = false;
                                            appController.update();
                                          }
                                        }
                                        controller.createEstimatePageController
                                            .selectedAnyOtherMethod
                                            .remove(ctrl
                                                .createEstimatePageController
                                                .selectedAnyOtherMethod[i]);
                                        if (controller
                                            .createEstimatePageController
                                            .selectedAnyOtherMethod
                                            .isEmpty) {
                                          controller
                                              .createEstimatePageController
                                              .selectedPaymentInfo
                                              .remove('Any Other');
                                        }
                                        controller.createEstimatePageController
                                            .update();
                                        controller.update();
                                      },
                                      child: Assets.icons.closeRounded
                                          .svg()
                                          .paddingOnly(top: 20.h),
                                    ),
                                    Gap(10.w),
                                    Expanded(
                                      child: GestureDetector(
                                        onLongPress: () {
                                          controller.onHoldPaymentMethod(
                                              'Any Other',
                                              ctrl.createEstimatePageController
                                                  .selectedAnyOtherMethod[i]);
                                        },
                                        onTap: () {
                                          for (var element in appController
                                                  .allPaymentMethod
                                                  .data
                                                  ?.otherPayments ??
                                              []) {
                                            for (var other in ctrl
                                                .createEstimatePageController
                                                .selectedAnyOtherMethod) {
                                              if (element.id == other.id) {
                                                element.isSelected = true;
                                              }
                                            }
                                          }
                                          Get.to(() =>
                                              const AnyOtherModeInfoView());
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.sp),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          decoration: BoxDecoration(
                                              color: AppColors.f9f9f9,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ]),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                        child: Text(
                                                      'Mode Name :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    )),
                                                    Gap(10.w),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createEstimatePageController
                                                                  .selectedAnyOtherMethod[
                                                                      i]
                                                                  .mode ??
                                                              '',
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              Gap(12.sp),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15),
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      'Mode Address :',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                    Gap(10.w),
                                                    Expanded(
                                                        flex: 2,
                                                        child: Text(
                                                          ctrl
                                                                  .createEstimatePageController
                                                                  .selectedAnyOtherMethod[
                                                                      i]
                                                                  .address ??
                                                              '',
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyles
                                                              .regular(16.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .black),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                      if (ctrl.data == 'Invoice')
                        if (ctrl.createInvoicePageController
                            .isSelectedPaymentMethodCash)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Cash',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      controller.createInvoicePageController
                                          .isSelectedPaymentMethodCash = false;
                                      controller.createInvoicePageController
                                          .selectedPaymentInfo
                                          .remove('Cash');
                                      controller.createInvoicePageController
                                          .update();
                                      controller.update();
                                    },
                                    child: Assets.icons.closeRounded.svg(),
                                  ),
                                  Gap(20.w),
                                  Expanded(
                                    child: GestureDetector(
                                      onLongPress: () {
                                        controller.onHoldPaymentMethod(
                                            'Cash',
                                            ctrl.createInvoicePageController
                                                .isSelectedPaymentMethodCash);
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10.sp),
                                        width: Get.width,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 15),
                                        decoration: BoxDecoration(
                                            color: AppColors.f9f9f9,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            boxShadow: const [
                                              BoxShadow(
                                                  color:
                                                      AppColors.tileBoxShadow,
                                                  spreadRadius: 0,
                                                  blurRadius: 0,
                                                  offset: Offset(0, 3)),
                                            ]),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Text(
                                            'Payment By Cash💰',
                                            style: TextStyles.regular(16.sp,
                                                fontColor: AppColors.black),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                      if (ctrl.data == 'Estimate')
                        if (ctrl.createEstimatePageController
                            .isSelectedPaymentMethodCash)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(10.h),
                              Text(
                                'Cash',
                                style: TextStyles.bold(16.sp),
                              ),
                              Gap(10.h),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      controller.createEstimatePageController
                                          .isSelectedPaymentMethodCash = false;
                                      controller.createEstimatePageController
                                          .selectedPaymentInfo
                                          .remove('Cash');
                                      controller.createEstimatePageController
                                          .update();
                                      controller.update();
                                    },
                                    child: Assets.icons.closeRounded
                                        .svg()
                                        .paddingOnly(top: 20.h),
                                  ),
                                  Gap(10.w),
                                  Expanded(
                                    child: GestureDetector(
                                      onLongPress: () {
                                        controller.onHoldPaymentMethod(
                                            'Cash',
                                            ctrl.createEstimatePageController
                                                .isSelectedPaymentMethodCash);
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10.sp),
                                        width: Get.width,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 15),
                                        decoration: BoxDecoration(
                                            color: AppColors.f9f9f9,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            boxShadow: const [
                                              BoxShadow(
                                                  color:
                                                      AppColors.tileBoxShadow,
                                                  spreadRadius: 0,
                                                  blurRadius: 0,
                                                  offset: Offset(0, 3)),
                                            ]),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Text(
                                            'Payment By Cash💰',
                                            style: TextStyles.regular(16.sp,
                                                fontColor: AppColors.black),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                      Gap(85.h)
                    ],
                  ),
                ),
              ),
      );
    });
  }
}
