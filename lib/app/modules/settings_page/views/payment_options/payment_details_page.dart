part of '../settings_page_view.dart';

class PaymentDetailsPage extends GetView<SettingsPageController> {
  const PaymentDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(initState: (state) {
      FirebaseEvents.setFirebaseEvent('payment_option_screen', {});
    }, builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Payment Detail',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
        ),
        floatingActionButton: InkWell(
            borderRadius: BorderRadius.circular(35.r),
            onTap: controller.openPaymentMethodSheet,
            child: Assets.images.addNewPaymentDark.svg()),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: RefreshIndicator(
          onRefresh: () async {
            await appController.getAllPaymentDetails();
            controller.update();
            return Future<void>.delayed(const Duration(seconds: 2));
          },
          child: (appController.allPaymentMethod.data == null ||
                  (appController.allPaymentMethod.data!.bankTransfer!.isEmpty &&
                      appController.allPaymentMethod.data!.cheque!.isEmpty &&
                      appController.allPaymentMethod.data!.paypal!.isEmpty &&
                      appController
                          .allPaymentMethod.data!.otherPayments!.isEmpty))
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        'No Method Found',
                        style: TextStyles.bold(18.sp),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        'You don’t have any bank account added',
                        style: TextStyles.semiBold(16.sp,
                            fontColor: AppColors.grey929da9),
                      ),
                    ),
                  ],
                )
              : Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: SingleChildScrollView(
                    controller: controller.scrollController,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (appController
                            .allPaymentMethod.data!.bankTransfer!.isNotEmpty)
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
                                      appController.allPaymentMethod.data!
                                          .bankTransfer!.length;
                                  i++)
                                GestureDetector(
                                  onLongPress: () {
                                    controller.selectedIndex = i;
                                    controller
                                        .openEditDeleteBottomSheet('Bank', {
                                      'bankName': appController.allPaymentMethod
                                          .data!.bankTransfer![i].bankName,
                                      'accountHolderName': appController
                                          .allPaymentMethod
                                          .data!
                                          .bankTransfer![i]
                                          .accountHolderName,
                                      'accountNumber': appController
                                          .allPaymentMethod
                                          .data!
                                          .bankTransfer![i]
                                          .accountNumber,
                                      'IFSCCode': appController.allPaymentMethod
                                          .data!.bankTransfer![i].ifscCode,
                                      'branchName': appController
                                          .allPaymentMethod
                                          .data!
                                          .bankTransfer![i]
                                          .branchName,
                                      'id': appController.allPaymentMethod.data!
                                          .bankTransfer![i].id,
                                    });
                                  },
                                  child: Container(
                                    margin:
                                        EdgeInsets.symmetric(vertical: 10.sp),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15),
                                    decoration: BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      borderRadius: BorderRadius.circular(10),
                                      // boxShadow: const [
                                      //   BoxShadow(
                                      //       color: AppColors.tileBoxShadow,
                                      //       spreadRadius: 0,
                                      //       blurRadius: 0,
                                      //       offset: Offset(0, 3)),
                                      // ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 30,
                                          width: Get.width,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          decoration: BoxDecoration(
                                              border: Border(
                                                  left: BorderSide(
                                                      color: AppColors()
                                                          .dynamicThemeColor,
                                                      width: 3))),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Assets.icons.bankTransfer.svg(
                                                  color: AppColors()
                                                      .dynamicThemeColor,
                                                  height: 20),
                                              Gap(10.sp),
                                              Expanded(
                                                child: Text(
                                                  appController
                                                      .allPaymentMethod
                                                      .data!
                                                      .bankTransfer![i]
                                                      .bankName!,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                                          padding: const EdgeInsets.symmetric(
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
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    appController
                                                        .allPaymentMethod
                                                        .data!
                                                        .bankTransfer![i]
                                                        .accountHolderName!,
                                                    maxLines: 4,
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
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                'Account No :',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    appController
                                                        .allPaymentMethod
                                                        .data!
                                                        .bankTransfer![i]
                                                        .accountNumber!,
                                                    maxLines: 4,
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
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                'IFSC Code :',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    appController
                                                        .allPaymentMethod
                                                        .data!
                                                        .bankTransfer![i]
                                                        .ifscCode!,
                                                    maxLines: 4,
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
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                'Branch Name :',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                flex: 2,
                                                child: Text(
                                                  appController
                                                      .allPaymentMethod
                                                      .data!
                                                      .bankTransfer![i]
                                                      .branchName!,
                                                  maxLines: 4,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyles.regular(
                                                    16.sp,
                                                    fontColor: AppColors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        if (appController
                            .allPaymentMethod.data!.paypal!.isNotEmpty)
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
                                      appController.allPaymentMethod.data!
                                          .paypal!.length;
                                  i++)
                                GestureDetector(
                                  onLongPress: () {
                                    controller.selectedIndex = i;
                                    controller
                                        .openEditDeleteBottomSheet('Paypal', {
                                      'accountHolderName': appController
                                          .allPaymentMethod
                                          .data!
                                          .paypal![i]
                                          .accountHolderName,
                                      'id': appController.allPaymentMethod.data!
                                          .paypal![i].paypalId,
                                      '_id': appController
                                          .allPaymentMethod.data!.paypal![i].id,
                                    });
                                  },
                                  child: Container(
                                    margin:
                                        EdgeInsets.symmetric(vertical: 10.sp),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15),
                                    decoration: BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      borderRadius: BorderRadius.circular(10),
                                      // boxShadow: const [
                                      //   BoxShadow(
                                      //       color: AppColors.tileBoxShadow,
                                      //       spreadRadius: 0,
                                      //       blurRadius: 0,
                                      //       offset: Offset(0, 3)),
                                      // ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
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
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                flex: 2,
                                                child: Text(
                                                  appController
                                                          .allPaymentMethod
                                                          .data!
                                                          .paypal![i]
                                                          .accountHolderName ??
                                                      '',
                                                  maxLines: 4,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyles.regular(
                                                      16.sp,
                                                      fontColor:
                                                          AppColors.black),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        Gap(12.sp),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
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
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                flex: 2,
                                                child: Text(
                                                  appController
                                                      .allPaymentMethod
                                                      .data!
                                                      .paypal![i]
                                                      .paypalId!,
                                                  maxLines: 4,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyles.regular(
                                                      16.sp,
                                                      fontColor:
                                                          AppColors.black),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        if (appController
                            .allPaymentMethod.data!.cheque!.isNotEmpty)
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
                                      appController.allPaymentMethod.data!
                                          .cheque!.length;
                                  i++)
                                GestureDetector(
                                  onLongPress: () {
                                    controller.selectedIndex = i;
                                    controller
                                        .openEditDeleteBottomSheet('Cheque', {
                                      'accountHolderName': appController
                                          .allPaymentMethod
                                          .data!
                                          .cheque![i]
                                          .accountHolderName,
                                      'id': appController
                                          .allPaymentMethod.data!.cheque![i].id,
                                      'chequeId': appController.allPaymentMethod
                                          .data!.cheque![i].chequeId,
                                    });
                                  },
                                  child: Container(
                                    margin:
                                        EdgeInsets.symmetric(vertical: 10.sp),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15),
                                    decoration: BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      borderRadius: BorderRadius.circular(10),
                                      // boxShadow: const [
                                      //   BoxShadow(
                                      //       color: AppColors.tileBoxShadow,
                                      //       spreadRadius: 0,
                                      //       blurRadius: 0,
                                      //       offset: Offset(0, 3)),
                                      // ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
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
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    appController
                                                        .allPaymentMethod
                                                        .data!
                                                        .cheque![i]
                                                        .accountHolderName!,
                                                    maxLines: 4,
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
                            ],
                          ),
                        if (appController
                            .allPaymentMethod.data!.otherPayments!.isNotEmpty)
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
                                      appController.allPaymentMethod.data!
                                          .otherPayments!.length;
                                  i++)
                                GestureDetector(
                                  onLongPress: () {
                                    controller.selectedIndex = i;
                                    controller.openEditDeleteBottomSheet(
                                        'Any Other', {
                                      'mode': appController.allPaymentMethod
                                          .data!.otherPayments![i].mode!,
                                      'address': appController.allPaymentMethod
                                          .data!.otherPayments![i].address!,
                                      'id': appController.allPaymentMethod.data!
                                          .otherPayments![i].id!
                                    });
                                  },
                                  child: Container(
                                    margin:
                                        EdgeInsets.symmetric(vertical: 10.sp),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15),
                                    decoration: BoxDecoration(
                                      color: AppColors.f9f9f9,
                                      borderRadius: BorderRadius.circular(10),
                                      // boxShadow: [
                                      //   BoxShadow(
                                      //       color: AppColors.tileBoxShadow,
                                      //       spreadRadius: 0,
                                      //       blurRadius: 0,
                                      //       offset: Offset(0, 3)),
                                      // ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                'Mode Name :',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    appController
                                                            .allPaymentMethod
                                                            .data!
                                                            .otherPayments![i]
                                                            .mode ??
                                                        '',
                                                    maxLines: 4,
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
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                'Mode Address :',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              )),
                                              Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    appController
                                                        .allPaymentMethod
                                                        .data!
                                                        .otherPayments![i]
                                                        .address!,
                                                    maxLines: 4,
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
                            ],
                          ),
                        Gap(70.h)
                      ],
                    ),
                  ),
                ),
        ),
      );
    });
  }
}
