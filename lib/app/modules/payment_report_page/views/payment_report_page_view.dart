import '../../../data/models/payment_report_model.dart';

import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../../../../exports.dart';
import '../controllers/payment_report_page_controller.dart';

part 'create_payment_report_view.dart';
part 'edit_payment_report_name_bottomsheet.dart';

class PaymentReportPageView extends GetView<PaymentReportPageController> {
  const PaymentReportPageView({super.key});
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<PaymentReportPageController>(builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            'Payment Report',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
          actions: [
            IconButton(
              onPressed: () {
                controller.isSearchEnable = !controller.isSearchEnable;
                if (controller.isSearchEnable == false) {
                  controller.searchController.clear();
                  controller.paymentReportList = controller.paymentReports;
                }
                controller.update();
              },
              icon: Assets.icons.search.svg(),
            )
          ],
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(10.sp),
          child: InkWell(
            onTap: () {
              HapticFeedback.vibrate();
              Get.to(() => const CreatePaymentReportView());
            },
            child: Assets.images.createNewDarkBtn.svg(),
          ),
        ),
        body: StreamBuilder<PaymentReportModel>(
            stream: controller.paymentReportDataStream,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else if (snapshot.hasData) {
                // finalcontroller. paymentReportList = snapshot.data!.data!;
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Visibility(
                          visible: controller.isSearchEnable, child: Gap(15.h)),
                      Visibility(
                        visible: controller.isSearchEnable,
                        child: CommonTextField(
                          hintText: 'Search...',
                          fillColor: AppColors.white,
                          controller: controller.searchController,
                          prefixIcon: SizedBox(
                            height: 18.sp,
                            width: 18.sp,
                            child: Center(child: Assets.icons.search.svg()),
                          ),
                          onChanged: (newVal) async {
                            controller.searchPaymentReportList(
                                newVal, snapshot.data?.data ?? []);
                          },
                        ),
                      ),
                      Gap(15.sp),
                      RichText(
                        text: TextSpan(
                          text: 'HISTORY',
                          children: [
                            TextSpan(
                              text: ' & CREATE',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ],
                          style: TextStyles.semiBold(16.sp,
                              fontColor: AppColors().dynamicThemeColor),
                        ),
                      ),
                      Gap(10.h),
                      Expanded(
                        child: controller.paymentReportList.isEmpty
                            ? Center(
                                heightFactor: 4.5.sp,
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
                                // physics: const NeverScrollableScrollPhysics(),
                                separatorBuilder: (context, index) =>
                                    Gap(15.sp),
                                padding: EdgeInsets.only(bottom: 20.sp),
                                itemCount: controller.paymentReportList.length,
                                itemBuilder: (context, i) {
                                  return GestureDetector(
                                    onLongPress: () {
                                      controller.openActionSheet(
                                          controller.paymentReportList[i], pl);
                                    },
                                    child: Container(
                                      width: Get.width,
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius:
                                            BorderRadius.circular(5.r),
                                        boxShadow: const [
                                          BoxShadow(
                                              color: AppColors.tileBoxShadow,
                                              spreadRadius: 0,
                                              blurRadius: 0,
                                              offset: Offset(0, 3)),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Gap(10.h),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 18.w),
                                            child: Text(
                                              controller.paymentReportList[i]
                                                      .reportName ??
                                                  '',
                                              style: TextStyles.bold(
                                                16.sp,
                                                fontColor: AppColors.black,
                                              ),
                                            ),
                                          ),
                                          Gap(5.h),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 18.w),
                                            child: Text(
                                              DateFormat('d MMMM y').format(
                                                  controller
                                                          .paymentReportList[i]
                                                          .createdAt ??
                                                      DateTime.now()),
                                              style: TextStyles.medium(14.sp,
                                                  fontColor:
                                                      AppColors.grey929da9),
                                            ),
                                          ),
                                          Gap(15.h),
                                          const Separator(
                                              color: AppColors.d9d9d9),
                                          Gap(10.h),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 15.w),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          'From Date : ',
                                                          style: TextStyles
                                                              .semiBold(14.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .green),
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            DateFormat(
                                                                    'd MMM y')
                                                                .format(controller
                                                                        .paymentReportList[
                                                                            i]
                                                                        .fromDate ??
                                                                    DateTime
                                                                        .now()),
                                                            style: TextStyles
                                                                .semiBold(14.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .black),
                                                            maxLines: 2,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          'To Date : ',
                                                          style: TextStyles
                                                              .semiBold(14.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .green),
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            DateFormat(
                                                                    'd MMM y')
                                                                .format(controller
                                                                        .paymentReportList[
                                                                            i]
                                                                        .endDate ??
                                                                    DateTime
                                                                        .now()),
                                                            style: TextStyles
                                                                .semiBold(14.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .black),
                                                            maxLines: 2,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Gap(10.h),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                      )
                    ],
                  ),
                );
              } else {
                controller.getAllReports();
                return const Center(
                    child: SizedBox(
                        height: 40,
                        width: 40,
                        child: CircularProgressIndicator()));
              }
            }),
      );
    });
  }
}
