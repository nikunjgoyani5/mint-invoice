part of 'payment_info_page_view.dart';

class PaypalInfoView extends GetView<PaymentInfoPageController> {
  const PaypalInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentInfoPageController>(builder: (controller) {
      return Scaffold(
          backgroundColor: AppColors.webBg,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: controller.onPressedPaypalInfoBack,
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Paypal',
              style: TextStyles.semiBold(20, fontColor: AppColors.blueShade2nd),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  controller.settingsPageController
                      .openPaypalBottomsheet(page: 'Payment Info');
                  controller.update();
                },
                child: Row(
                  children: [
                    Icon(
                      Icons.add,
                      color: AppColors().dynamicThemeColor,
                      size: 22.sp,
                    ),
                    Text(
                      'Add Paypal',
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
              appController.allPaymentMethod.data!.paypal!.isEmpty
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
                        onPressed: !controller.isSelectedPaypal
                            ? null
                            : controller.onClickSelectedPaypalDone,
                      ),
                    ),
          body: appController.allPaymentMethod.data!.paypal!.isEmpty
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
                        'You don’t have any paypal account added',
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
                      itemCount:
                          appController.allPaymentMethod.data?.paypal?.length ??
                              0,
                      itemBuilder: (context, index) {
                        var paypalInfo =
                            appController.allPaymentMethod.data!.paypal![index];
                        return Stack(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (paypalInfo.isSelected == true) {
                                  paypalInfo.isSelected = false;
                                } else {
                                  paypalInfo.isSelected = true;
                                }
                                controller.isSelectedPaypal = appController
                                    .allPaymentMethod.data!.paypal!
                                    .any((item) => item.isSelected!);
                                controller.update();
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: 20.sp, vertical: 10.sp),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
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
                                              style: TextStyles.semiBold(16.sp,
                                                  fontColor:
                                                      AppColors.grey929da9),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Text(
                                              paypalInfo.accountHolderName ??
                                                  '',
                                              maxLines: 4,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyles.regular(16.sp,
                                                  fontColor: AppColors.black),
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
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor:
                                                    AppColors.grey929da9),
                                          )),
                                          Expanded(
                                              flex: 2,
                                              child: Text(
                                                paypalInfo.paypalId!,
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
                            ),
                            Positioned(
                              top: 20,
                              right: 30,
                              child: CustomCheckbox(
                                  activeColor: AppColors().dynamicThemeColor,
                                  size: 16,
                                  value: paypalInfo.isSelected!,
                                  onChanged: (val) {
                                    paypalInfo.isSelected = val;
                                    controller.isSelectedPaypal = appController
                                        .allPaymentMethod.data!.paypal!
                                        .any((item) => item.isSelected!);
                                    controller.update();
                                  }),
                            ),
                          ],
                        );
                      },
                    );
                  }),
                ));
    });
  }
}
