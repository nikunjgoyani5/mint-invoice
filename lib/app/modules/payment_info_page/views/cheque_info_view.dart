part of 'payment_info_page_view.dart';

class ChequeInfoView extends GetView<PaymentInfoPageController> {
  const ChequeInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentInfoPageController>(builder: (controller) {
      return Scaffold(
          backgroundColor: AppColors.webBg,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: controller.onPressedChequeInfoBack,
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Cheque',
              style: TextStyles.semiBold(20, fontColor: AppColors.blueShade2nd),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  controller.settingsPageController
                      .openChequeBottomsheet(page: 'Payment Info');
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
                      'Add Cheque',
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
              appController.allPaymentMethod.data!.cheque!.isEmpty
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
                        onPressed: !controller.isSelectedCheque
                            ? null
                            : controller.onClickSelectedChequeDone,
                      ),
                    ),
          body: appController.allPaymentMethod.data!.cheque!.isEmpty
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
                        'You don’t have any cheque added',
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
                          appController.allPaymentMethod.data?.cheque?.length ??
                              0,
                      itemBuilder: (context, index) {
                        var chequeInfo =
                            appController.allPaymentMethod.data!.cheque![index];
                        return GestureDetector(
                          onTap: () {
                            if (chequeInfo.isSelected == true) {
                              chequeInfo.isSelected = false;
                            } else {
                              chequeInfo.isSelected = true;
                            }
                            controller.isSelectedCheque = appController
                                .allPaymentMethod.data!.cheque!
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
                                            fontColor: AppColors.grey929da9),
                                      )),
                                      Expanded(
                                          flex: 2,
                                          child: Text(
                                            chequeInfo.accountHolderName!,
                                            maxLines: 4,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyles.regular(16.sp,
                                                fontColor: AppColors.black),
                                          )),
                                      Gap(5.w),
                                      CustomCheckbox(
                                          activeColor:
                                              AppColors().dynamicThemeColor,
                                          size: 16,
                                          value: chequeInfo.isSelected!,
                                          onChanged: (val) {
                                            chequeInfo.isSelected = val;
                                            controller.isSelectedCheque =
                                                appController.allPaymentMethod
                                                    .data!.cheque!
                                                    .any((item) =>
                                                        item.isSelected!);
                                            controller.update();
                                          }),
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
                ));
    });
  }
}
