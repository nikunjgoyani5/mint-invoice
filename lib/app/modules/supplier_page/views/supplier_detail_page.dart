import 'package:dotted_line/dotted_line.dart';
import '../../../../exports.dart';
import '../../../data/models/all_purchase_record_model.dart';
import '../../../data/models/payment_out_model.dart';
import '../../../data/models/supplier_model.dart';
import '../../../service/money_formatter.dart';
import '../../payment_out/views/create_payment_out/create_payment_out.dart';
import '../controllers/supplier_page_controller.dart';

class SupplierDetailPage extends StatefulWidget {
  final String? supplierId;
  final double? clearAmount;
  final double? unClearAmount;
  final double? totalAmount;
  final List<Purchase>? purchases;

  const SupplierDetailPage({
    super.key,
    this.supplierId,
    this.clearAmount,
    this.unClearAmount,
    this.totalAmount,
    this.purchases,
  });

  @override
  State<SupplierDetailPage> createState() => _SupplierDetailPageState();
}

class _SupplierDetailPageState extends State<SupplierDetailPage> {
  SupplierPageController controller = Get.find();

  @override
  void initState() {
    controller.getSupplierDetail(id: widget.supplierId!);
    super.initState();
  }

  @override
  void dispose() {
    controller.supplierDetail = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.webBg,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Center(child: Assets.icons.backArrow.svg()),
        ),
        title: Text(
          'Supplier Detail',
          style: TextStyles.semiBold(
            20.sp,
            fontColor: AppColors.blueShade2nd,
          ),
        ),
      ),
      body: GetBuilder<SupplierPageController>(builder: (ctrl) {
        if (controller.supplierDetail != null) {
          return SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 135.sp,
                  color: AppColors.blueShade2nd,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ListTile(
                        leading: Container(
                          height: 50.sp,
                          width: 50.sp,
                          decoration: BoxDecoration(
                            color: AppColors().dynamicThemeColor,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              controller.supplierDetail?.data?.name?[0] ?? '',
                              style: TextStyles.semiBold(
                                18.sp,
                                fontColor: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              controller.supplierDetail?.data?.name ?? '',
                              style: TextStyles.semiBold(18.sp,
                                  fontColor: AppColors.white),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Gap(1.w),
                            Row(
                              children: [
                                Text(
                                  'Balance:',
                                  style: TextStyles.semiBold(
                                    16.sp,
                                    fontColor: AppColors.white,
                                  ),
                                ),
                                Gap(10.w),
                                Text(
                                    ' ${appController.currencySymbolOnly}${moneyFormatter(widget.totalAmount ?? 0)}',
                                    // ' ${appController.currencySymbolOnly}${widget.totalAmount?.toStringAsFixed(2) ?? 0}',
                                    style: TextStyles.semiBold(
                                      16.sp,
                                      fontColor: AppColors().dynamicThemeColor,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis),
                              ],
                            )
                          ],
                        ),
                        titleTextStyle: TextStyles.bold(
                          18.sp,
                          fontColor: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(24.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: RichText(
                    text: TextSpan(
                      text: 'Purchase',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors().dynamicThemeColor),
                      children: [
                        TextSpan(
                          text: ' Statics',
                          style: TextStyles.semiBold(16.sp,
                              fontColor: AppColors.blueShade2nd),
                        ),
                      ],
                    ),
                  ),
                ),
                Gap(17.h),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        // height: 72.h,
                        decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(10.r),
                            boxShadow: const [
                              BoxShadow(
                                  color: AppColors.tileBoxShadow,
                                  spreadRadius: 0,
                                  blurRadius: 0,
                                  offset: Offset(0, 3)),
                            ]),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20.r,
                              backgroundColor: AppColors().dynamicThemeColor,
                              child:
                                  Assets.icons.purchaseRecordOverviewIcon.svg(),
                            ),
                            Gap(10.w),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${appController.currencySymbolOnly} ${moneyFormatter(widget.clearAmount ?? 0)}',
                                    // '${appController.currencySymbolOnly} ${widget.clearAmount?.toStringAsFixed(2) ?? 0}',
                                    style: TextStyles.semiBold(17.sp),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    'Payment Clear',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyles.medium(13.sp,
                                        fontColor: AppColors.grey929da9),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ).paddingSymmetric(horizontal: 15.w, vertical: 10.h),
                      ),
                    ),
                    Gap(20.w),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(10.r),
                            boxShadow: const [
                              BoxShadow(
                                  color: AppColors.tileBoxShadow,
                                  spreadRadius: 0,
                                  blurRadius: 0,
                                  offset: Offset(0, 3)),
                            ]),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20.r,
                              backgroundColor: AppColors().dynamicThemeColor,
                              child: Assets.icons.unclear.svg(),
                            ),
                            Gap(10.w),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      '${appController.currencySymbolOnly} ${moneyFormatter(widget.unClearAmount ?? 0)}',
                                      // '${appController.currencySymbolOnly} ${widget.unClearAmount?.toStringAsFixed(2) ?? 0}',
                                      style: TextStyles.semiBold(17.sp),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis),
                                  Text(
                                    'Payment Unclear',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyles.medium(13.sp,
                                        fontColor: AppColors.grey929da9),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ).paddingSymmetric(horizontal: 15.w, vertical: 10.h),
                      ),
                    )
                  ],
                ).paddingSymmetric(horizontal: 20.w),
                Gap(24.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Overview',
                    style: TextStyles.semiBold(
                      16.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                ),
                Gap(18.h),

                /// == PURCHASE LISTING
                if (widget.purchases?.isNotEmpty ?? false)
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.purchases!.length,
                    itemBuilder: (BuildContext context, int index) {
                      Purchase data = widget.purchases?[index] ?? Purchase();
                      return Padding(
                        padding: const EdgeInsets.all(10),
                        child: GestureDetector(
                          onLongPress: () {
                            controller.openSupplierDetailActionSheet(data);
                          },
                          child: Container(
                            width: Get.width,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(8.sp),
                              boxShadow: const [
                                BoxShadow(
                                    color: AppColors.tileBoxShadow,
                                    spreadRadius: 0,
                                    blurRadius: 0,
                                    offset: Offset(0, 3)),
                              ],
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: 18.sp,
                                    top: 16.sp,
                                    right: 12.sp,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          controller
                                                  .supplierDetail?.data?.name ??
                                              '',
                                          // 'Supplier Name',
                                          style: TextStyles.semiBold(
                                            17.sp,
                                            fontColor: AppColors.blueShade2nd,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const Gap(20),
                                      Expanded(
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                            '${appController.currencySymbolOnly} ${moneyFormatter(data.total ?? 0)}',
                                            // '${appController.currencySymbolOnly} ${data.total ?? 0}',
                                            style: TextStyles.semiBold(
                                              17.sp,
                                              fontColor:
                                                  AppColors().dynamicThemeColor,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Gap(3.h),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: 18.sp,
                                    right: 12.sp,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Purchase Number : ${data.purchaseName ?? ''}',
                                        style: TextStyles.medium(
                                          13.sp,
                                          fontColor: AppColors.c666666,
                                        ),
                                      ),
                                      const Gap(5),
                                      Expanded(
                                        child: Text.rich(
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          TextSpan(
                                            text: 'Due Date: ',
                                            style: TextStyles.semiBold(13.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor),
                                            children: [
                                              TextSpan(
                                                text: DateFormat('d MMMM y')
                                                    .format(data.dueDate ??
                                                        DateTime.now()),
                                                style: TextStyles.semiBold(
                                                  13.sp,
                                                  fontColor:
                                                      AppColors.grey929da9,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Gap(15.h),
                                const DottedLine(
                                  dashColor: AppColors.d9d9d9,
                                ),
                                Gap(17.h),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: 14.w,
                                    right: 12.w,
                                    bottom: 14.h,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ((data.status ?? '').toLowerCase() !=
                                              'clear')
                                          ? GestureDetector(
                                              onTap: () {
                                                Purchase pData = data;
                                                String sId = controller
                                                        .supplierDetail
                                                        ?.data
                                                        ?.id ??
                                                    '';
                                                String sName = controller
                                                        .supplierDetail
                                                        ?.data
                                                        ?.name ??
                                                    '';
                                                Get.back();
                                                Get.toNamed(Routes.PAYMENT_OUT,
                                                    arguments: pData.id);
                                                Future.delayed(
                                                    const Duration(seconds: 1),
                                                    () {
                                                  Get.to(
                                                    () => CreatePaymentOutView(
                                                      purchaseName:
                                                          pData.purchaseName ??
                                                              '',
                                                      paymentOutData:
                                                          PaymentOutData(
                                                        paymentOutNumber: pData
                                                            .purchaseName
                                                            .toString(),
                                                        business: pData.business
                                                            .toString(),
                                                        amount: pData.total
                                                            .toString(),
                                                        supplier: Supplier(
                                                          id: sId,
                                                          name: sName,
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                });
                                              },
                                              child: Container(
                                                height: 30.h,
                                                decoration: BoxDecoration(
                                                    color: AppColors.grey929da9,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5.r)),
                                                child: Row(
                                                  children: [
                                                    Gap(6.w),
                                                    Assets.icons.emptyWalletTime
                                                        .svg(
                                                            height: 20.h,
                                                            width: 20.w),
                                                    Gap(5.w),
                                                    Text(
                                                      'Payment Out',
                                                      style:
                                                          TextStyles.semiBold(
                                                              14.sp,
                                                              fontColor:
                                                                  AppColors
                                                                      .white),
                                                    ),
                                                    Gap(6.w),
                                                  ],
                                                ),
                                              ),
                                            )
                                          : const SizedBox.shrink(),
                                      (data.status == 'Clear')
                                          ? Container(
                                              height: 25.sp,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 10.sp),
                                              decoration: BoxDecoration(
                                                color: AppColors()
                                                    .dynamicThemeColor
                                                    .withOpacity(.15),
                                                borderRadius:
                                                    BorderRadius.circular(5.sp),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  'Clear',
                                                  style: TextStyles.semiBold(
                                                    14.sp,
                                                    fontColor: AppColors()
                                                        .dynamicThemeColor,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : Container(
                                              height: 25.h,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 10.sp),
                                              decoration: BoxDecoration(
                                                color: AppColors.orange
                                                    .withOpacity(.15),
                                                borderRadius:
                                                    BorderRadius.circular(5.sp),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  'Unclear ${appController.currencySymbolOnly}${moneyFormatter(data.total ?? 0)}',
                                                  // 'Unclear ${appController.currencySymbolOnly}${data.total?.toStringAsFixed(2) ?? 0}',
                                                  style: TextStyles.semiBold(
                                                    14.sp,
                                                    fontColor: AppColors.orange,
                                                  ),
                                                ),
                                              ),
                                            ),
                                    ],
                                  ),
                                ),
                                Gap(5.h),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  )
                else
                  Center(
                    heightFactor: 2.5.sp,
                    child: Padding(
                      padding: EdgeInsets.only(right: 5.w),
                      child: SizedBox(
                        height: 200.h,
                        child: Lottie.asset(
                            'assets/animation/No_Data_Found.zip',
                            fit: BoxFit.cover),
                      ),
                    ),
                  ),
              ],
            ),
          );
        } else {
          return const Center(
              child: SizedBox(
                  height: 40, width: 40, child: CircularProgressIndicator()));
        }
        // if (controller.clientDetail != null) {
        //   return SingleChildScrollView(
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         Container(
        //           height: 135.sp,
        //           color: AppColors.blueShade2nd,
        //           child: Column(
        //             children: [
        //               Padding(
        //                 padding: EdgeInsets.only(top: 10.h),
        //                 child: Center(
        //                   child: Container(
        //                     height: 3.h,
        //                     width: 30.w,
        //                     color: AppColors.white.withOpacity(.15),
        //                   ),
        //                 ),
        //               ),
        //               Gap(29.h),
        //               ListTile(
        //                 leading: Container(
        //                   height: 50.sp,
        //                   width: 50.sp,
        //                   decoration:  BoxDecoration(
        //                     color: AppColors().dynamicThemeColor,
        //                     shape: BoxShape.circle,
        //                   ),
        //                   child: Center(
        //                     child: Text(
        //                       'T',
        //                       style: TextStyles.semiBold(
        //                         18.sp,
        //                         fontColor: AppColors.white,
        //                       ),
        //                     ),
        //                   ),
        //                 ),
        //                 title:  Text(
        //                   'Test Name',
        //                 ),
        //                 titleTextStyle: TextStyles.bold(
        //                   20.sp,
        //                   fontColor: AppColors.white,
        //                 ),
        //                 trailing: Row(
        //                   mainAxisSize: MainAxisSize.min,
        //                   children: [
        //                     Text(
        //                       'Balance:',
        //                       style: TextStyles.semiBold(
        //                         16.sp,
        //                         fontColor: AppColors.white,
        //                       ),
        //                     ),
        //                     Text(
        //                       ' $10000',
        //                       style: TextStyles.semiBold(
        //                         16.sp,
        //                         fontColor: AppColors().dynamicThemeColor,
        //                       ),
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             ],
        //           ),
        //         ),
        //         Gap(24.h),
        //         Padding(
        //           padding: EdgeInsets.symmetric(horizontal: 20.sp),
        //           child: RichText(
        //             text: TextSpan(
        //               text: 'Purchase',
        //               style: TextStyles.semiBold(16.sp,
        //                   fontColor: AppColors().dynamicThemeColor),
        //               children: [
        //                 TextSpan(
        //                   text: ' Statics',
        //                   style: TextStyles.semiBold(16.sp,
        //                       fontColor: AppColors.blueShade2nd),
        //                 ),
        //               ],
        //             ),
        //           ),
        //         ),
        //         Gap(17.h),
        //         Gap(24.h),
        //         Padding(
        //           padding: EdgeInsets.symmetric(horizontal: 20.sp),
        //           child: Text(
        //             'Overview',
        //             style: TextStyles.semiBold(
        //               16.sp,
        //               fontColor: AppColors.blueShade2nd,
        //             ),
        //           ),
        //         ),
        //         Gap(16.h),
        //         Gap(15.h),
        //         ListView.builder(
        //           shrinkWrap: true,
        //           physics:  NeverScrollableScrollPhysics(),
        //           itemCount: 3,
        //           itemBuilder: (BuildContext context, int index) {
        //             return Padding(
        //               padding:  EdgeInsets.all(10),
        //               child: Container(
        //                 height: 132.h,
        //                 width: Get.width,
        //                 decoration: BoxDecoration(
        //                   color: AppColors.white,
        //                   borderRadius: BorderRadius.circular(8.sp),
        //                   boxShadow: [
        //                     BoxShadow(
        //                       color: AppColors.boxShadow.withOpacity(.05),
        //                       blurRadius: 1,
        //                       spreadRadius: 1,
        //                       offset:  Offset(0.0, 2),
        //                     ),
        //                   ],
        //                 ),
        //                 child: Column(
        //                   children: [
        //                     Padding(
        //                       padding: EdgeInsets.only(
        //                         left: 18.sp,
        //                         top: 16.sp,
        //                         right: 12.sp,
        //                       ),
        //                       child: Row(
        //                         mainAxisAlignment:
        //                         MainAxisAlignment.spaceBetween,
        //                         children: [
        //                           Text(
        //                             'Supplier Name',
        //                             style: TextStyles.semiBold(
        //                               17.sp,
        //                               fontColor: AppColors.blueShade2nd,
        //                             ),
        //                           ),
        //                           Text(
        //                             '$ 5,00,000',
        //                             style: TextStyles.semiBold(
        //                               17.sp,
        //                               fontColor: AppColors().dynamicThemeColor,
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                     Gap(3.h),
        //                     Padding(
        //                       padding: EdgeInsets.only(
        //                         left: 18.sp,
        //                         right: 12.sp,
        //                       ),
        //                       child: Row(
        //                         mainAxisAlignment:
        //                         MainAxisAlignment.spaceBetween,
        //                         children: [
        //                           Text(
        //                             'Purchase Number : 025',
        //                             style: TextStyles.medium(
        //                               13.sp,
        //                               fontColor: AppColors.c666666,
        //                             ),
        //                           ),
        //                           Text.rich(
        //                             TextSpan(
        //                               text: 'Due Date: ',
        //                               style: TextStyles.semiBold(13.sp,
        //                                   fontColor: AppColors().dynamicThemeColor),
        //                               children: [
        //                                 TextSpan(
        //                                   text: 'Due Date',
        //                                   // text: DateFormat('yMMMMd')
        //                                   //     .format(data.dueDate!),
        //                                   style: TextStyles.semiBold(
        //                                     13.sp,
        //                                     fontColor: AppColors.grey929da9,
        //                                   ),
        //                                 )
        //                               ],
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                     Gap(15.h),
        //                      DottedLine(
        //                       dashColor: AppColors.d9d9d9,
        //                     ),
        //                     Gap(17.h),
        //                     Padding(
        //                       padding: EdgeInsets.only(
        //                         left: 14.sp,
        //                         right: 12.sp,
        //                       ),
        //                       child: Row(
        //                         crossAxisAlignment: CrossAxisAlignment.center,
        //                         mainAxisAlignment:
        //                         MainAxisAlignment.spaceBetween,
        //                         children: [
        //                           Text(
        //                             DateFormat('yMMMMd')
        //                                 .format(data.issueDate!),
        //                             style: TextStyles.medium(
        //                               13.sp,
        //                               fontColor: AppColors.c666666,
        //                             ),
        //                           ),
        //                           Container(
        //                             height: 30.h,
        //                             width: 62.w,
        //                             decoration: BoxDecoration(
        //                               color: data.invoiceStatus == 'Paid'
        //                                   ? AppColors().dynamicThemeColor.withOpacity(.15)
        //                                   : AppColors.orange.withOpacity(.15),
        //                               borderRadius: BorderRadius.circular(5.sp),
        //                             ),
        //                             child: Center(
        //                               child: Text(
        //                                 data.invoiceStatus == 'Paid'
        //                                     ? 'Paid'
        //                                     : 'Unpaid',
        //                                 style: TextStyles.semiBold(
        //                                   15.sp,
        //                                   fontColor:
        //                                   data.invoiceStatus == 'Paid'
        //                                       ? AppColors().dynamicThemeColor
        //                                       : AppColors.orange,
        //                                 ),
        //                               ),
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                     Gap(5.h),
        //                   ],
        //                 ),
        //               ),
        //             );
        //           },
        //         )
        //       ],
        //     ),
        //   );
        // } else {
        //   return Center(child: SizedBox(
        // height: 40, width: 40, child: CircularProgressIndicator()));
        // }
      }),
    );
  }
}
