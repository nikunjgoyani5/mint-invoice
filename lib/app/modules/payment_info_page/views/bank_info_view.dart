part of 'payment_info_page_view.dart';

class BankInfoView extends GetView<PaymentInfoPageController> {
  const BankInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentInfoPageController>(builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: controller.onPressedBankInfoBack,
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Bank Info',
            style: TextStyles.semiBold(20, fontColor: AppColors.blueShade2nd),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await controller.settingsPageController
                    .openBankInfoBottomsheet(page: 'Payment Info');
                controller.update();
                appController.update();
                log('appController.allPaymentMethod.data!.bankTransfer :- ${appController.allPaymentMethod.data!.bankTransfer}');
              },
              child: Row(
                children: [
                  Icon(
                    Icons.add,
                    color: AppColors().dynamicThemeColor,
                    size: 22.sp,
                  ),
                  Text(
                    'Add Bank',
                    style: TextStyles.medium(18.sp,
                        fontColor: AppColors().dynamicThemeColor),
                  ),
                ],
              ),
            ),
            Gap(20.w),
          ],
        ),
        bottomNavigationBar:
            appController.allPaymentMethod.data!.bankTransfer!.isEmpty
                ? null
                : Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 34),
                    child: CommonButton(
                      widget: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Done',
                            style: TextStyles.semiBold(20.sp,
                                fontColor: AppColors.white),
                          ),
                          Gap(20.h),
                          Assets.icons.nextArrow.svg(),
                        ],
                      ),
                      onPressed: !controller.isSelectedBank
                          ? null
                          : controller.onClickSelectedBankDone,
                    ),
                  ),
        body: (appController.allPaymentMethod.data!.bankTransfer!.isEmpty)
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'No Data Found',
                      style: TextStyles.bold(18.sp),
                    ),
                    Gap(10.h),
                    Text(
                      'You don’t have any bank account added',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.grey929da9),
                    ),
                  ],
                ),
              )
            : RefreshIndicator(
                onRefresh: () async {
                  await appController.getAllPaymentDetails();
                  appController.update();
                  return Future<void>.delayed(const Duration(seconds: 2));
                },
                child: GetBuilder<AppController>(builder: (ctrl) {
                  return ListView.builder(
                    itemCount: appController
                            .allPaymentMethod.data?.bankTransfer?.length ??
                        0,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          if (appController.allPaymentMethod.data!
                                  .bankTransfer![index].isSelected ==
                              true) {
                            appController.allPaymentMethod.data!
                                .bankTransfer![index].isSelected = false;
                          } else {
                            appController.allPaymentMethod.data!
                                .bankTransfer![index].isSelected = true;
                          }
                          controller.isSelectedBank = appController
                              .allPaymentMethod.data!.bankTransfer!
                              .any((item) => item.isSelected!);
                          controller.update();
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: 20.sp, vertical: 10.sp),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: const [
                                BoxShadow(
                                    color: AppColors.tileBoxShadow,
                                    spreadRadius: 0,
                                    blurRadius: 0,
                                    offset: Offset(0, 3)),
                              ]),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 30,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                decoration: BoxDecoration(
                                    border: Border(
                                        left: BorderSide(
                                            color:
                                                AppColors().dynamicThemeColor,
                                            width: 3))),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Assets.icons.bankTransfer.svg(
                                        color: AppColors().dynamicThemeColor,
                                        height: 20),
                                    Gap(10.sp),
                                    Expanded(
                                      child: Text(
                                        appController
                                                .allPaymentMethod
                                                .data
                                                ?.bankTransfer?[index]
                                                .bankName ??
                                            '',
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                        style: TextStyles.semiBold(16.sp,
                                            fontColor:
                                                AppColors().dynamicThemeColor),
                                      ),
                                    ),
                                    Gap(10.sp),
                                    CustomCheckbox(
                                      value: appController
                                          .allPaymentMethod
                                          .data!
                                          .bankTransfer![index]
                                          .isSelected!,
                                      onChanged: (val) {
                                        appController
                                            .allPaymentMethod
                                            .data!
                                            .bankTransfer![index]
                                            .isSelected = val;
                                        controller.isSelectedBank =
                                            appController.allPaymentMethod.data!
                                                .bankTransfer!
                                                .any(
                                                    (item) => item.isSelected!);
                                        controller.update();
                                      },
                                      activeColor:
                                          AppColors().dynamicThemeColor,
                                      size: 16,
                                    )
                                  ],
                                ),
                              ),
                              Gap(12.sp),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      'Name :',
                                      style: TextStyles.semiBold(16.sp,
                                          fontColor: AppColors.grey929da9),
                                    )),
                                    Expanded(
                                        flex: 2,
                                        child: Text(
                                          appController
                                              .allPaymentMethod
                                              .data!
                                              .bankTransfer![index]
                                              .accountHolderName!,
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.regular(16.sp,
                                              fontColor: AppColors.black),
                                        ))
                                  ],
                                ),
                              ),
                              Gap(12.sp),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      'Account No :',
                                      style: TextStyles.semiBold(16.sp,
                                          fontColor: AppColors.grey929da9),
                                    )),
                                    Expanded(
                                        flex: 2,
                                        child: Text(
                                          appController
                                              .allPaymentMethod
                                              .data!
                                              .bankTransfer![index]
                                              .accountNumber!,
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.regular(16.sp,
                                              fontColor: AppColors.black),
                                        ))
                                  ],
                                ),
                              ),
                              Gap(12.sp),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      'IFSC Code :',
                                      style: TextStyles.semiBold(16.sp,
                                          fontColor: AppColors.grey929da9),
                                    )),
                                    Expanded(
                                        flex: 2,
                                        child: Text(
                                          appController.allPaymentMethod.data!
                                              .bankTransfer![index].ifscCode!,
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.regular(16.sp,
                                              fontColor: AppColors.black),
                                        ))
                                  ],
                                ),
                              ),
                              Gap(12.sp),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      'Branch Name :',
                                      style: TextStyles.semiBold(16.sp,
                                          fontColor: AppColors.grey929da9),
                                    )),
                                    Expanded(
                                        flex: 2,
                                        child: Text(
                                          appController.allPaymentMethod.data!
                                              .bankTransfer![index].branchName!,
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.regular(16.sp,
                                              fontColor: AppColors.black),
                                        ))
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
      );
    });
  }
}
