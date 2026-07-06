part of 'payment_out_view.dart';

class ViewAllPaymentOut extends StatefulWidget {
  const ViewAllPaymentOut({super.key});

  @override
  State<ViewAllPaymentOut> createState() => _ViewAllPaymentOutState();
}

class _ViewAllPaymentOutState extends State<ViewAllPaymentOut> {
  FocusNode paymentOutFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentOutController>(builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              controller.isSearchEnable = false;
              controller.searchController.clear();
              controller.paymentOutList = controller.allPaymentOut;
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Payment Out',
            style: TextStyles.semiBold(
              20.spMax,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
          actions: [
            if (!controller.isSearchEnable)
              IconButton(
                onPressed: () {
                  paymentOutFocusNode.requestFocus();
                  controller.isSearchEnable = !controller.isSearchEnable;
                  if (controller.isSearchEnable == false) {
                    controller.paymentOutList = controller.allPaymentOut;
                    controller.searchController.clear();
                  }
                  controller.update();
                },
                icon: Assets.icons.search.svg(),
              ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              children: [
                Visibility(
                  visible: controller.isSearchEnable,
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: CommonTextField(
                      hintText: 'Search...',
                      fillColor: AppColors.white,
                      controller: controller.searchController,
                      focusNode: paymentOutFocusNode,
                      prefixIcon: SizedBox(
                        height: 18.sp,
                        width: 18.sp,
                        child: Center(child: Assets.icons.search.svg()),
                      ),
                      onChanged: (newVal) async {
                        await controller.searchPaymentOut(newVal);
                        if (newVal.isEmpty) {
                          controller.isSearchEnable = false;
                          controller.update();
                        }
                      },
                    ),
                  ),
                ),
                Gap(10.h),
                (controller.paymentOutList.isEmpty)
                    ? Center(
                        heightFactor: 3.sp,
                        child: Padding(
                          padding: EdgeInsets.only(right: 5.w),
                          child: SizedBox(
                            height: 200.h,
                            child: Lottie.asset(
                                'assets/animation/No_Data_Found.zip',
                                fit: BoxFit.cover),
                          ),
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: controller.paymentOutList.length,
                        physics: const NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) => Gap(10.h),
                        itemBuilder: (BuildContext context, int index) {
                          PaymentOutData data =
                              controller.paymentOutList[index];
                          return GestureDetector(
                            // onTap: () {
                            //   Get.to(
                            //         () =>
                            //         CreatePaymentOutView(
                            //           paymentOutData:
                            //           controller.paymentOutList[index],
                            //         ),
                            //   );
                            // },
                            onLongPress: () {
                              controller.onLongPressPaymentOut(
                                  data: controller.paymentOutList[index]);
                            },
                            child: Container(
                              width: Get.width,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(5.r),
                                boxShadow: const [
                                  BoxShadow(
                                      color: AppColors.tileBoxShadow,
                                      spreadRadius: 0,
                                      blurRadius: 0,
                                      offset: Offset(0, 3)),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                        top: 16.h, left: 18.w, right: 18.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            data.supplier?.name ?? '',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyles.semiBold(
                                              18.sp,
                                              fontColor: AppColors.blueShade2nd,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            '${appController.currencySymbolOnly} ${moneyFormatter(double.parse('${data.amount ?? 0}'))}',
                                            // '${appController.currencySymbolOnly} ${data.amount ?? 0}',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.end,
                                            style: TextStyles.semiBold(
                                              18.sp,
                                              fontColor:
                                                  AppColors().dynamicThemeColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Gap(3.h),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 18.w),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            data.paymentOutNumber ?? '',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyles.medium(
                                              16.sp,
                                              fontColor: AppColors.grey929da9,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          DateFormat('d MMMM y').format(
                                              data.createdAt ?? DateTime.now()),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.medium(
                                            16.sp,
                                            fontColor: AppColors.grey929da9,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Gap(13.h),
                                  const DottedLine(dashColor: AppColors.efefef),
                                  Gap(13.h),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: 18.w, right: 18.w, bottom: 16.h),
                                    child: GestureDetector(
                                      onTap: () async {
                                        await adService.showInterAds(() async {
                                          controller
                                              .onPressesSendPaymentDetails(
                                            payOutNumber:
                                                data.paymentOutNumber ?? '',
                                            amount: data.amount ?? '',
                                            date: data.createdAt ??
                                                DateTime.now(),
                                          );
                                        }, AdsLabel.paymentOutIntrestitial);
                                      },
                                      child:
                                          Assets.icons.sendPaymentDetail.svg(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                Gap(10.h),
              ],
            ),
          ),
        ),
      );
    });
  }
}
