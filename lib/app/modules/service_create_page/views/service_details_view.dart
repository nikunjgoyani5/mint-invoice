import 'dart:convert';

import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../utils/app_image_viewer.dart';

import '../../../../exports.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../service_list_page/controllers/service_list_page_controller.dart';

class ServiceDetailsView extends StatefulWidget {
  ServiceData serviceListModel;
  String page;

  ServiceDetailsView(
      {super.key, required this.serviceListModel, required this.page});

  @override
  State<ServiceDetailsView> createState() => _ServiceDetailsViewState();
}

class _ServiceDetailsViewState extends State<ServiceDetailsView> {
  ServiceListPageController controller = Get.put(ServiceListPageController());
  double totalTax = 0.0;

  @override
  void initState() {
    super.initState();
    if (widget.serviceListModel.taxes != null) {
      for (int i = 0; i < widget.serviceListModel.taxes!.length; i++) {
        log(jsonEncode(widget.serviceListModel.taxes![i]));
        // taxList.add(data!.taxes![i].label);
        totalTax += double.parse(
            widget.serviceListModel.taxes?[i].value?.toString() ?? '0');
        // totalTax = totalTax + data!.taxes![i].value! ?? 0;
      }
    }
  }

  onPressedDeleteService(ProgressLoader pl, ServiceData service) async {
    Get.bottomSheet(
      CommonDeleteWarningBottomSheet(
        onCancel: () {
          Get.back();
        },
        onClose: () {
          Get.back();
        },
        onDelete: () async {
          Get.back();
          await controller.deleteService(pl, serviceID: service.id!);
          if (widget.page == 'Invoice') {
            CreateInvoicePageController invoicePageController = Get.find();
            invoicePageController.selectedServices
                .removeWhere((e) => e.id == widget.serviceListModel.id);
            invoicePageController.calculationServiceSubTotal();
          } else if (widget.page == 'Estimate') {
            CreateEstimatePageController estimatePageController = Get.find();
            estimatePageController.selectedServices
                .removeWhere((e) => e.id == widget.serviceListModel.id);
            estimatePageController.calculationServiceSubTotal();
          }
          Get.back();
        },
      ),
    );
  }

  onPressedEditService() {
    Get.offNamed(
      Routes.SERVICE_CREATE_PAGE,
      arguments: [widget.serviceListModel, widget.page],
    );
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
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
            widget.serviceListModel.title ?? '',
            style: TextStyles.bold(20.sp, fontColor: AppColors.blueShade2nd),
          ),
          // actions: [
          //   GestureDetector(
          //     onTap: onPressedEditService,
          //     child: Container(
          //       height: 30,
          //       width: 30,
          //       decoration: BoxDecoration(
          //           color: AppColors.lightGreen, shape: BoxShape.circle),
          //       alignment: Alignment.center,
          //       child: Assets.icons.editPenWhite.svg(color: AppColors().dynamicThemeColor),
          //     ),
          //   ),
          //   Gap(5.w),
          //   InkWell(
          //     onTap: () {
          //       onPressedDeleteService(pl, widget.serviceListModel);
          //     },
          //     child: Container(
          //       height: 30,
          //       width: 30,
          //       decoration: BoxDecoration(
          //           color: AppColors.lightGreen, shape: BoxShape.circle),
          //       alignment: Alignment.center,
          //       child: Assets.icons.delete.svg(color: AppColors().dynamicThemeColor),
          //     ),
          //   ),
          //   Gap(20.w),
          // ],
        ),
        bottomNavigationBar: Row(
          children: [
            Expanded(
                child: InkWell(
              onTap: () {
                onPressedDeleteService(pl, widget.serviceListModel);
              },
              child: Container(
                  height: 60,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  color: AppColors.blueShade2nd,
                  alignment: AlignmentDirectional.center,
                  child: Text(
                    'Delete',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  )),
            )),
            Expanded(
                child: InkWell(
              onTap: onPressedEditService,
              child: Container(
                height: 60,
                color: AppColors().dynamicThemeColor,
                child: Center(
                  child: Text(
                    'Edit',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                ),
              ),
            )),
          ],
        ),
        body: ListView(
          children: [
            Gap(20.h),
            SizedBox(
              height: 300.h,
              width: Get.width,
              child: AppImageViewer.showNetworkImage(
                url: widget.serviceListModel.thumbnail,
                boxFit: BoxFit.cover,
              ),
            ),
            Gap(20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.serviceListModel.title ?? '',
                    style: TextStyles.semiBold(18.sp),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Gap(5.sp),
                  RichText(
                    text: TextSpan(
                      text: 'Selling Price ',
                      children: [
                        TextSpan(
                          text:
                              '${appController.currencySymbol} ${moneyFormatter(double.parse(widget.serviceListModel.sellingPrice?.toString() ?? '0'))}',
                          // '${appController.currencySymbol} ${double.parse(widget.serviceListModel.sellingPrice?.toString() ?? '0').toStringAsFixed(2)}',
                          style: TextStyles.semiBold(18.sp),
                        ),
                      ],
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.grey929da9),
                    ),
                  ),
                  Gap(30.sp),
                  Text(
                    'Service Details',
                    style: TextStyles.semiBold(18.sp,
                        fontColor: AppColors.c545454),
                  ),
                  Gap(10.h),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Purchase price',
                              style: TextStyles.medium(16.sp,
                                  fontColor: AppColors.grey929da9),
                            ),
                            Gap(5.h),
                            Text(
                              moneyFormatter(
                                  widget.serviceListModel.purchasePrice ?? '0'),
                              // widget.serviceListModel.purchasePrice
                              //         ?.toStringAsFixed(2) ??
                              //     '0',
                              style: TextStyles.semiBold(16.sp),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Gap(15.h),
                            RotatedBox(
                                quarterTurns: 2,
                                child: Assets.icons.slideBar.svg()),
                          ],
                        ),
                      ),
                      Gap(50.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Discount',
                              style: TextStyles.medium(16.sp,
                                  fontColor: AppColors.grey929da9),
                            ),
                            Gap(5.h),
                            Text(
                              (widget.serviceListModel.discount?.type !=
                                      'percentage')
                                  ? '${appController.currencySymbol} ${moneyFormatter(widget.serviceListModel.discount?.discountAmount ?? 0)}'
                                  : '${widget.serviceListModel.discount?.value ?? 0} %',
                              // (widget.serviceListModel.discount?.type !=
                              //         'percentage')
                              //     ? '${appController.currencySymbol} ${widget.serviceListModel.discount?.discountAmount ?? 0}'
                              //     : '${widget.serviceListModel.discount?.value ?? 0} %',
                              style: TextStyles.semiBold(16.sp),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Gap(15.h),
                            RotatedBox(
                                quarterTurns: 2,
                                child: Assets.icons.slideBar.svg()),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Gap(15.h),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tax',
                              style: TextStyles.medium(16.sp,
                                  fontColor: AppColors.grey929da9),
                            ),
                            Gap(5.h),
                            Text(
                              '$totalTax %',
                              style: TextStyles.semiBold(16.sp),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Gap(15.h),
                            RotatedBox(
                                quarterTurns: 2,
                                child: Assets.icons.slideBar.svg()),
                          ],
                        ),
                      ),
                      Gap(50.w),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /*Text(
                              'Quantity',
                              style: TextStyles.medium(16.sp,
                                  fontColor: AppColors.grey929da9),
                            ),
                            Gap(5.h),
                            Text(
                              '${widget.serviceListModel.quantity ?? 0}',
                              style: TextStyles.semiBold(16.sp),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Gap(15.h),
                            RotatedBox(
                                quarterTurns: 2,
                                child: Assets.icons.slideBar.svg()),*/
                          ],
                        ),
                      ),
                    ],
                  ),
                  Gap(15.h),
                  if (widget.serviceListModel.description != null &&
                      (widget.serviceListModel.description?.isNotEmpty ??
                          false))
                    Text(
                      'Description',
                      style:
                          TextStyles.bold(18.sp, fontColor: AppColors.c545454),
                    ),
                  if (widget.serviceListModel.description != null &&
                      (widget.serviceListModel.description?.isNotEmpty ??
                          false))
                    Gap(10.h),
                  if (widget.serviceListModel.description != null &&
                      (widget.serviceListModel.description?.isNotEmpty ??
                          false))
                    Text(
                      widget.serviceListModel.description ?? '',
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.medium(
                        16.sp,
                        fontColor: AppColors.grey929da9,
                      ),
                    ),
                ],
              ),
            )
          ],
        ));
  }
}
