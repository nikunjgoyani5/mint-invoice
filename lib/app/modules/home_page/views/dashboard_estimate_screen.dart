// import 'package:cupertino_tabbar/cupertino_tabbar.dart' as CupertinoTabBar;
import '../../../../exports.dart';
import '../controllers/home_page_controller.dart';
import 'invoice_card_view.dart';
import 'invoice_tile_view.dart';

class DashboardEstimateScreen extends StatefulWidget {
  const DashboardEstimateScreen({super.key});

  @override
  State<DashboardEstimateScreen> createState() =>
      _DashboardEstimateScreenState();
}

class _DashboardEstimateScreenState extends State<DashboardEstimateScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageController>(builder: (controller) {
      return RefreshIndicator(
        onRefresh: () async {
          await controller.getAllBusinessEstimates();
          appController.update();
          controller.update();
          return Future<void>.delayed(const Duration(seconds: 2));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Gap(20.h),
            GetBuilder<HomePageController>(builder: (ctrl) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                alignment: Alignment.center,
                height: 45.h,
                decoration: BoxDecoration(
                  color: const Color(0xffDCE2EB),
                  borderRadius: BorderRadius.circular(7.r),
                ),
                child: Row(
                    children: EstimateFilter.values
                        .map(
                          (e) => Expanded(
                            child: Obx(
                              () => GestureDetector(
                                onTap: () {
                                  controller.onEstimateFilterChanged(e);
                                },
                                child: AnimatedContainer(
                                  margin: EdgeInsets.all(3.sp),
                                  duration: 200.milliseconds,
                                  decoration: BoxDecoration(
                                    color:
                                        controller.selectedEstimateFilter == e
                                            ? AppColors.white
                                            : const Color(0xffDCE2EB),
                                    borderRadius: BorderRadius.circular(7.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      e.name,
                                      style: TextStyles.semiBold(
                                        16.sp,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList()),
              );
            }),
            Gap(20.sp),
            GetBuilder<HomePageController>(builder: (ctrl) {
              return Obx(() {
                if (!controller.tileTypeMenuSelected) {
                  return controller.selectedEstimateFilter.name == 'All'
                      ? InvoiceCardView(
                          type: controller.selectedType,
                          estimateList: appController.businessEstimateList,
                          invoiceList: appController.businessInvoiceList,
                        )
                      : controller.selectedEstimateFilter.name == 'Unchecked'
                          ? InvoiceCardView(
                              type: controller.selectedType,
                              estimateList: appController.businessEstimateList
                                  .where((element) =>
                                      element.estimateStatus == 'Unchecked')
                                  .toList(),
                              invoiceList: appController.businessInvoiceList
                                  .where((element) =>
                                      element.invoiceStatus == 'Unpaid')
                                  .toList(),
                            )
                          : controller.selectedEstimateFilter.name == 'Checked'
                              ? InvoiceCardView(
                                  type: controller.selectedType,
                                  estimateList: appController
                                      .businessEstimateList
                                      .where((element) =>
                                          element.estimateStatus == 'Checked')
                                      .toList(),
                                  invoiceList: appController.businessInvoiceList
                                      .where((element) =>
                                          element.invoiceStatus == 'Paid')
                                      .toList(),
                                )
                              : InvoiceCardView(
                                  type: controller.selectedType,
                                  estimateList: appController
                                      .businessEstimateList
                                      .where((element) =>
                                          element.estimateStatus == 'Draft')
                                      .toList(),
                                  invoiceList: appController.businessInvoiceList
                                      .where((element) =>
                                          element.invoiceStatus == 'Draft')
                                      .toList(),
                                );
                } else {
                  return controller.selectedEstimateFilter.name == 'All'
                      ? InvoiceTileView(
                          type: controller.selectedType,
                          estimateList: appController.businessEstimateList,
                          invoiceList: appController.businessInvoiceList,
                        )
                      : controller.selectedEstimateFilter.name == 'Unchecked'
                          ? InvoiceTileView(
                              type: controller.selectedType,
                              estimateList: appController.businessEstimateList
                                  .where((element) =>
                                      element.estimateStatus == 'Unchecked')
                                  .toList(),
                              invoiceList: appController.businessInvoiceList
                                  .where((element) =>
                                      element.invoiceStatus == 'Unchecked')
                                  .toList(),
                            )
                          : controller.selectedEstimateFilter.name == 'Checked'
                              ? InvoiceTileView(
                                  type: controller.selectedType,
                                  estimateList: appController
                                      .businessEstimateList
                                      .where((element) =>
                                          element.estimateStatus == 'Checked')
                                      .toList(),
                                  invoiceList: appController.businessInvoiceList
                                      .where((element) =>
                                          element.invoiceStatus == 'Paid')
                                      .toList(),
                                )
                              : InvoiceTileView(
                                  type: controller.selectedType,
                                  estimateList: appController
                                      .businessEstimateList
                                      .where((element) =>
                                          element.estimateStatus == 'Draft')
                                      .toList(),
                                  invoiceList: appController.businessInvoiceList
                                      .where((element) =>
                                          element.invoiceStatus == 'Draft')
                                      .toList(),
                                );
                }
              });
            }),
          ],
        ),
      );
    });
  }
}
