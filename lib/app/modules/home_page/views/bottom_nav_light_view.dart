part of 'home_page_view.dart';

class LightBottomNavBar extends GetView<HomePageController> {
  const LightBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    // return ClipRRect(
    //   clipBehavior: Clip.hardEdge,
    //   child: CarouselSlider(
    //     options: CarouselOptions(
    //         height: 120.h,
    //         viewportFraction: 0.30,
    //         enlargeFactor: 0.35,
    //         initialPage: 1,
    //         enlargeCenterPage: true,
    //         disableCenter: true,
    //         enableInfiniteScroll: false,
    //         onPageChanged: (val, _) {
    //           HapticFeedback.vibrate();
    //           if (val == 0) {
    //             controller.selectedDashboardFilter = DashboardFilter.invoice;
    //             controller.selectedDashboardTab = DashboardTab.dashboard;
    //             controller.selectedType = Types.invoice;
    //             controller.selectedInvoiceFilter = InvoiceFilter.all;
    //             controller.update();
    //           } else if (val == 1) {
    //             controller.selectedDashboardTab = DashboardTab.document;
    //             controller.update();
    //           } else {
    //             controller.selectedDashboardTab = DashboardTab.more;
    //             controller.update();
    //           }
    //         }),
    //     carouselController: controller.carouselController,
    //     items: [
    //       GestureDetector(
    //         onTap: () {
    //           controller.selectedDashboardFilter = DashboardFilter.invoice;
    //           controller.carouselController.jumpToPage(0);
    //         },
    //         child: Obx(() => Column(
    //               mainAxisSize: MainAxisSize.min,
    //               children: [
    //                 Builder(builder: (_) {
    //                   if (controller.selectedDashboardTab ==
    //                       DashboardTab.dashboard) {
    //                     return SizedBox(
    //                       height: 60,
    //                       width: 60,
    //                       child: Padding(
    //                         padding: const EdgeInsets.all(1),
    //                         child: Lottie.asset('assets/animation/Home.zip',
    //                             repeat: false),
    //                       ),
    //                     );
    //                     // return Assets.icons.dashboardFill.svg(height: 70.h);
    //                   } else {
    //                     return Assets.icons.dashboard.svg(height: 70.h);
    //                   }
    //                 }),
    //                 Gap(5.sp),
    //                 if (controller.selectedDashboardTab ==
    //                     DashboardTab.dashboard)
    //                   Gap(7.sp),
    //                 Text(
    //                   DashboardTab.dashboard.name.toUpperCase(),
    //                   style: TextStyles.semiBold(
    //                     10,
    //                     fontColor: controller.selectedDashboardTab ==
    //                             DashboardTab.dashboard
    //                         ? AppColors.blueShade2nd
    //                         : AppColors.grey929da9,
    //                   ),
    //                 ),
    //               ],
    //             )),
    //       ),
    //       GestureDetector(
    //         onTap: () {
    //           controller.carouselController.jumpToPage(1);
    //         },
    //         child: Obx(() => Column(
    //               mainAxisSize: MainAxisSize.min,
    //               children: [
    //                 Builder(builder: (_) {
    //                   if (controller.selectedDashboardTab ==
    //                       DashboardTab.document) {
    //                     return SizedBox(
    //                       height: 60,
    //                       width: 60,
    //                       child: Padding(
    //                         padding: const EdgeInsets.all(1),
    //                         child: Lottie.asset('assets/animation/Invoice.zip',
    //                             repeat: false),
    //                       ),
    //                     );
    //                   } else {
    //                     return Assets.icons.document.svg(height: 70.h);
    //                   }
    //                 }),
    //                 Gap(5.sp),
    //                 if (controller.selectedDashboardTab ==
    //                     DashboardTab.document)
    //                   Gap(7.sp),
    //                 Text(
    //                   DashboardTab.document.name.toUpperCase(),
    //                   style: TextStyles.semiBold(
    //                     10,
    //                     fontColor: controller.selectedDashboardTab ==
    //                             DashboardTab.document
    //                         ? AppColors.blueShade2nd
    //                         : AppColors.grey929da9,
    //                   ),
    //                 ),
    //               ],
    //             )),
    //       ),
    //       GestureDetector(
    //         onTap: () {
    //           controller.carouselController.jumpToPage(2);
    //         },
    //         child: Obx(() => Column(
    //               mainAxisSize: MainAxisSize.min,
    //               children: [
    //                 Builder(builder: (_) {
    //                   if (controller.selectedDashboardTab ==
    //                       DashboardTab.more) {
    //                     return SizedBox(
    //                       height: 60,
    //                       width: 60,
    //                       child: Padding(
    //                         padding: const EdgeInsets.all(1),
    //                         child: Lottie.asset('assets/animation/More.zip',
    //                             repeat: false),
    //                       ),
    //                     );
    //                   } else {
    //                     return Assets.icons.more.svg(height: 70.h);
    //                   }
    //                 }),
    //                 Gap(5.sp),
    //                 if (controller.selectedDashboardTab == DashboardTab.more)
    //                   Gap(7.sp),
    //                 Text(
    //                   DashboardTab.more.name.toUpperCase(),
    //                   style: TextStyles.semiBold(
    //                     10,
    //                     fontColor:
    //                         controller.selectedDashboardTab == DashboardTab.more
    //                             ? AppColors.blueShade2nd
    //                             : AppColors.grey929da9,
    //                   ),
    //                 ),
    //               ],
    //             )),
    //       ),
    //     ],
    //   ),
    // );

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
      ),
      height: 120.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: InkWell(
              onTap: () {
                controller.selectedDashboardTab = DashboardTab.invoice;
                controller.selectedType = Types.invoice;
                controller.selectedInvoiceFilter = InvoiceFilter.all;
                controller.onTypeChanged(Types.invoice);
                controller.update();
              },
              child: Obx(() => Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Builder(builder: (_) {
                        return controller.selectedDashboardTab ==
                                DashboardTab.invoice
                            ? Assets.icons.invoiceNewFill.svg()
                            : Assets.icons.invoiceNew.svg();
                      }),
                      Gap(10.sp),
                      Text(
                        DashboardTab.invoice.name.toUpperCase(),
                        style: TextStyles.semiBold(
                          12.sp,
                          fontColor: controller.selectedDashboardTab ==
                                  DashboardTab.invoice
                              ? AppColors.black
                              : AppColors.grey929da9,
                        ),
                      ),
                    ],
                  )),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () {
                controller.selectedDashboardTab = DashboardTab.estimate;
                controller.selectedType = Types.estimate;
                controller.selectedEstimateFilter = EstimateFilter.all;
                controller.onTypeChanged(Types.estimate);
                controller.update();
              },
              child: Obx(() => Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Builder(builder: (_) {
                        return controller.selectedDashboardTab ==
                                DashboardTab.estimate
                            ? Assets.icons.estimateNewFill.svg()
                            : Assets.icons.estimateNew.svg();
                      }),
                      Gap(10.sp),
                      Text(
                        DashboardTab.estimate.name.toUpperCase(),
                        style: TextStyles.semiBold(
                          12.sp,
                          fontColor: controller.selectedDashboardTab ==
                                  DashboardTab.estimate
                              ? AppColors.black
                              : AppColors.grey929da9,
                        ),
                      ),
                    ],
                  )),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () {
                controller.selectedDashboardTab = DashboardTab.more;
                controller.update();
              },
              child: Obx(() => Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Builder(builder: (_) {
                        return controller.selectedDashboardTab ==
                                DashboardTab.more
                            ? Assets.icons.moreNewFill.svg()
                            : Assets.icons.moreNew.svg();
                      }),
                      Gap(10.sp),
                      Text(
                        DashboardTab.more.name.toUpperCase(),
                        style: TextStyles.semiBold(
                          12.sp,
                          fontColor: controller.selectedDashboardTab ==
                                  DashboardTab.more
                              ? AppColors.black
                              : AppColors.grey929da9,
                        ),
                      ),
                    ],
                  )),
            ),
          ),
        ],
      ),
    );
  }
}
