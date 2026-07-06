part of 'payment_info_page_view.dart';

class AnyOtherModeInfoView extends GetView<PaymentInfoPageController> {
  const AnyOtherModeInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentInfoPageController>(builder: (controller) {
      return Scaffold(
          backgroundColor: AppColors.webBg,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: controller.onPressedOtherModeInfoBack,
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Any Other',
              style: TextStyles.semiBold(20, fontColor: AppColors.blueShade2nd),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  controller.settingsPageController
                      .openOtherPaymentBottomsheet(page: 'Payment Info');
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
                      'Add Other Method',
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
              appController.allPaymentMethod.data!.otherPayments!.isEmpty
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
                        onPressed: !controller.isSelectedOtherMode
                            ? null
                            : controller.onClickSelectedOtherDone,
                      ),
                    ),
          body: appController.allPaymentMethod.data!.otherPayments!.isEmpty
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
                        'You don’t have any other method added',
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
                          .allPaymentMethod.data!.otherPayments!.length,
                      itemBuilder: (context, index) {
                        var otherPaymentInfo = appController
                            .allPaymentMethod.data!.otherPayments![index];
                        return Stack(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (otherPaymentInfo.isSelected == true) {
                                  otherPaymentInfo.isSelected = false;
                                } else {
                                  otherPaymentInfo.isSelected = true;
                                }
                                controller.isSelectedOtherMode = appController
                                    .allPaymentMethod.data!.otherPayments!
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
                                            'Mode Name :',
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor:
                                                    AppColors.grey929da9),
                                          )),
                                          Expanded(
                                              flex: 2,
                                              child: Text(
                                                otherPaymentInfo.mode ?? '',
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
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                              child: Text(
                                            'Mode Address :',
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor:
                                                    AppColors.grey929da9),
                                          )),
                                          Expanded(
                                              flex: 2,
                                              child: Text(
                                                otherPaymentInfo.address!,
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
                                  value: otherPaymentInfo.isSelected!,
                                  onChanged: (val) {
                                    otherPaymentInfo.isSelected = val;
                                    controller.isSelectedOtherMode =
                                        appController.allPaymentMethod.data!
                                            .otherPayments!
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
