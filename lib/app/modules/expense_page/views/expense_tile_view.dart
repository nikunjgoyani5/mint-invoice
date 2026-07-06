import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/expense_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../controllers/expense_page_controller.dart';
import 'create_expense_page.dart';

class ExpenseTileView extends StatelessWidget {
  final List<ExpenseData> expenseList;

  const ExpenseTileView({super.key, required this.expenseList});

  @override
  Widget build(BuildContext context) {
    HomePageController homePageController = Get.find();
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<ExpensePageController>(
      builder: (controller) => Expanded(
        child: (expenseList.isEmpty)
            ? Center(
                heightFactor: 2.5.sp,
                child: Padding(
                    padding: EdgeInsets.only(right: 5.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Keep Track of expenses',
                          style: TextStyles.semiBold(18.sp),
                        ),
                        Gap(5.h),
                        Text(
                          'Thank you expenses and incoming invoices',
                          style: TextStyles.medium(
                            16.sp,
                            fontColor: AppColors.grey929da9,
                          ),
                        ),
                      ],
                    )),
              )
            : ListView.separated(
                itemCount: expenseList.length,
                shrinkWrap: true,
                separatorBuilder: (BuildContext context, int index) =>
                    Gap(7.sp),
                itemBuilder: (context, index) {
                  ExpenseData expenseData = expenseList[index];
                  return GestureDetector(
                    onLongPress: () {
                      Get.bottomSheet(
                        CommonBottomSheet(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                            child: Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Get.back();
                                    Get.to(() => CreateExpensePage(
                                          expense: expenseData,
                                        ));
                                  },
                                  child: Container(
                                    height: 50,
                                    width: Get.width,
                                    color: AppColors.transparent,
                                    alignment: Alignment.centerLeft,
                                    child: Row(
                                      children: [
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Container(
                                            height: 42,
                                            width: 42,
                                            decoration: const BoxDecoration(
                                                color: AppColors.f9f9f9,
                                                shape: BoxShape.circle),
                                            alignment: Alignment.center,
                                            child: Assets.icons.editPenWhite
                                                .svg(
                                                    color: AppColors()
                                                        .dynamicThemeColor,
                                                    height: 20,
                                                    width: 20),
                                          ),
                                        ),
                                        Gap(30.w),
                                        Text(
                                          'Edit',
                                          style: TextStyles.semiBold(20.sp),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.back();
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
                                          controller.deleteExpense(
                                            pl,
                                            expenseId: expenseData.id!,
                                          );
                                        },
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 50,
                                    width: Get.width,
                                    color: AppColors.transparent,
                                    alignment: Alignment.centerLeft,
                                    child: Row(
                                      children: [
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Container(
                                            height: 42,
                                            width: 42,
                                            decoration: const BoxDecoration(
                                                color: AppColors.f9f9f9,
                                                shape: BoxShape.circle),
                                            alignment: Alignment.center,
                                            child: Assets.icons.deleteGreen.svg(
                                              color:
                                                  AppColors().dynamicThemeColor,
                                              height: 20,
                                              width: 20,
                                            ),
                                          ),
                                        ),
                                        Gap(30.w),
                                        Text(
                                          'Delete',
                                          style: TextStyles.semiBold(20.sp),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                // GestureDetector(
                                //   onTap: () {
                                //     log('EXPENSE');
                                //     homePageController
                                //         .onPressedDuplicateGenerateExpense(pl,
                                //             expenseData: expenseData);
                                //   },
                                //   child: Container(
                                //     height: 50,
                                //     width: Get.width,
                                //     color: AppColors.transparent,
                                //     alignment: Alignment.centerLeft,
                                //     child: Row(
                                //       children: [
                                //         Align(
                                //           alignment: Alignment.centerLeft,
                                //           child: Container(
                                //             height: 42,
                                //             width: 42,
                                //             decoration: const BoxDecoration(
                                //                 color: AppColors.f9f9f9,
                                //                 shape: BoxShape.circle),
                                //             alignment: Alignment.center,
                                //             child: Assets.icons.duplicate.svg(
                                //               color: AppColors().dynamicThemeColor,
                                //               height: 18,
                                //               width: 18,
                                //             ),
                                //           ),
                                //         ),
                                //         Gap(30.w),
                                //         Text(
                                //           'Duplicate',
                                //           style: TextStyles.semiBold(20.sp),
                                //         )
                                //       ],
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                        ),
                        isScrollControlled: true,
                      );
                    },
                    onTap: () async {
                      await adService.showInterAds(() async {
                        await Get.to(() => CreateExpensePage(
                              expense: expenseData,
                            ));
                      }, AdsLabel.expenseIntrestitial);
                    }, // onLongPress: () {
                    //   Get.bottomSheet(
                    //     ActionSheet(
                    //       type: Types.expanse,
                    //       id: expenseData.id!,
                    //       status: '',
                    //       data: expenseData,
                    //     ),
                    //     isScrollControlled: true,
                    //   );
                    // },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 8.sp),
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(8.r),
                          boxShadow: const [
                            BoxShadow(
                                color: AppColors.tileBoxShadow,
                                spreadRadius: 0,
                                blurRadius: 0,
                                offset: Offset(0, 3)),
                          ]),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 15.w, vertical: 10.h),
                            child: Column(
                              children: [
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          expenseData.expenceNumber ?? '',
                                          style: TextStyles.semiBold(16.sp,
                                              fontColor:
                                                  AppColors.blueShade2nd),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Gap(20.w),
                                      Text(
                                          '${appController.currencySymbol} ${moneyFormatter(double.parse(expenseData.taxAmount?.toString() ?? '0'))}',
                                          // '${appController.currencySymbol} ${expenseData.taxAmount?.toString() ?? ''}',
                                          style: TextStyles.semiBold(16.sp,
                                              fontColor: AppColors()
                                                  .dynamicThemeColor)),
                                    ]),
                                Gap(3.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        expenseData.description ?? '',
                                        maxLines: 2,
                                        style: TextStyles.regular(
                                          14.sp,
                                          fontColor: AppColors.grey929da9,
                                        ),
                                      ),
                                    ),
                                    Gap(5.sp),
                                    Text(
                                      DateFormat('d MMMM y').format(
                                          expenseData.date ?? DateTime.now()),
                                      style: TextStyles.medium(
                                        14.sp,
                                        fontColor: AppColors.grey616161,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Gap(10.h),
                          const Separator(color: AppColors.d9d9d9),
                          Gap(10.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(expenseData.categories!,
                                    style: TextStyles.medium(16.sp,
                                        fontColor: AppColors.blueShade2nd)),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 15.w, vertical: 5.h),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5.r),
                                      color: expenseData.isPaid!
                                          ? AppColors()
                                              .dynamicThemeColor
                                              .withOpacity(.15)
                                          : AppColors.orange.withOpacity(0.15)),
                                  child: Text(
                                      expenseData.isPaid! ? 'Paid' : 'Unpaid',
                                      style: TextStyles.semiBold(12.sp,
                                          fontColor: expenseData.isPaid!
                                              ? AppColors().dynamicThemeColor
                                              : AppColors.orange)),
                                ),
                              ],
                            ),
                          ),
                          Gap(12.h)
                        ],
                      ),
                    ),
                  );
                },
              ),
        // : ListView.builder(
        //     itemCount: expenseList.length,
        //     shrinkWrap: true,
        //     itemBuilder: (context, index) {
        //       final expenseData = expenseList[index];
        //       return InkWell(
        //         borderRadius: BorderRadius.circular(8.r),
        //         onLongPress: () {
        //           Get.bottomSheet(
        //             CommonBottomSheet(
        //               child: Padding(
        //                 padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        //                 child: Column(
        //                   children: [
        //                     GestureDetector(
        //                       onTap: () {
        //                         Get.to(() => CreateExpensePage(
        //                               expense: expenseData,
        //                             ));
        //                       },
        //                       child: Container(
        //                         height: 50,
        //                         width: Get.width,
        //                         color: AppColors.transparent,
        //                         alignment: Alignment.centerLeft,
        //                         child: Row(
        //                           children: [
        //                             Align(
        //                               alignment: Alignment.centerLeft,
        //                               child: Container(
        //                                 height: 42,
        //                                 width: 42,
        //                                 decoration: const BoxDecoration(
        //                                     color: AppColors.f9f9f9,
        //                                     shape: BoxShape.circle),
        //                                 alignment: Alignment.center,
        //                                 child: Assets.icons.editPenWhite
        //                                     .svg(
        //                                         color: AppColors().dynamicThemeColor,
        //                                         height: 20,
        //                                         width: 20),
        //                               ),
        //                             ),
        //                             Gap(30.w),
        //                             Text(
        //                               'Edit',
        //                               style: TextStyles.semiBold(20.sp),
        //                             )
        //                           ],
        //                         ),
        //                       ),
        //                     ),
        //                     GestureDetector(
        //                       child: Container(
        //                         height: 50,
        //                         width: Get.width,
        //                         color: AppColors.transparent,
        //                         alignment: Alignment.centerLeft,
        //                         child: Row(
        //                           children: [
        //                             Align(
        //                               alignment: Alignment.centerLeft,
        //                               child: Container(
        //                                 height: 42,
        //                                 width: 42,
        //                                 decoration: const BoxDecoration(
        //                                     color: AppColors.f9f9f9,
        //                                     shape: BoxShape.circle),
        //                                 alignment: Alignment.center,
        //                                 child: Assets.icons.deleteGreen.svg(
        //                                   color: AppColors().dynamicThemeColor,
        //                                   height: 20,
        //                                   width: 20,
        //                                 ),
        //                               ),
        //                             ),
        //                             Gap(30.w),
        //                             Text(
        //                               'Delete',
        //                               style: TextStyles.semiBold(20.sp),
        //                             )
        //                           ],
        //                         ),
        //                       ),
        //                     ),
        //                     // GestureDetector(
        //                     //   onTap: () {
        //                     //     log('EXPENSE');
        //                     //     homePageController
        //                     //         .onPressedDuplicateGenerateExpense(pl,
        //                     //             expenseData: expenseData);
        //                     //   },
        //                     //   child: Container(
        //                     //     height: 50,
        //                     //     width: Get.width,
        //                     //     color: AppColors.transparent,
        //                     //     alignment: Alignment.centerLeft,
        //                     //     child: Row(
        //                     //       children: [
        //                     //         Align(
        //                     //           alignment: Alignment.centerLeft,
        //                     //           child: Container(
        //                     //             height: 42,
        //                     //             width: 42,
        //                     //             decoration: const BoxDecoration(
        //                     //                 color: AppColors.f9f9f9,
        //                     //                 shape: BoxShape.circle),
        //                     //             alignment: Alignment.center,
        //                     //             child: Assets.icons.duplicate.svg(
        //                     //               color: AppColors().dynamicThemeColor,
        //                     //               height: 18,
        //                     //               width: 18,
        //                     //             ),
        //                     //           ),
        //                     //         ),
        //                     //         Gap(30.w),
        //                     //         Text(
        //                     //           'Duplicate',
        //                     //           style: TextStyles.semiBold(20.sp),
        //                     //         )
        //                     //       ],
        //                     //     ),
        //                     //   ),
        //                     // ),
        //                   ],
        //                 ),
        //               ),
        //             ),
        //             isScrollControlled: true,
        //           );
        //         },
        //         onTap: () {
        //           Get.to(() => CreateExpensePage(
        //                 expense: expenseData,
        //               ));
        //         },
        //         // onLongPress: () {
        //         //   Get.bottomSheet(
        //         //     ActionSheet(
        //         //       type: Types.expanse,
        //         //       id: expenseData.id!,
        //         //       status: '',
        //         //       data: expenseData,
        //         //     ),
        //         //     isScrollControlled: true,
        //         //   );
        //         // },
        //         child: Container(
        //           margin: EdgeInsets.only(bottom: 8.h),
        //           decoration: BoxDecoration(
        //               color: AppColors.white,
        //               borderRadius: BorderRadius.circular(8.r),
        //               boxShadow: const [
        //                 BoxShadow(
        //                     color: AppColors.tileBoxShadow,
        //                     spreadRadius: 0,
        //                     blurRadius: 0,
        //                     offset: Offset(0, 3)),
        //               ]),
        //           child: Column(
        //             children: [
        //               Padding(
        //                 padding: EdgeInsets.symmetric(
        //                     horizontal: 15.w, vertical: 10.h),
        //                 child: Column(
        //                   children: [
        //                     Row(
        //                         mainAxisAlignment:
        //                             MainAxisAlignment.spaceBetween,
        //                         children: [
        //                           Text(expenseData.vendorName ?? '',
        //                               style: TextStyles.semiBold(16.sp,
        //                                   fontColor:
        //                                       AppColors.blueShade2nd)),
        //                           Text(
        //                               '$ : ${expenseData.taxAmount.toString()}',
        //                               style: TextStyles.semiBold(16.sp,
        //                                   fontColor: AppColors().dynamicThemeColor)),
        //                         ]),
        //                     Gap(3.h),
        //                     Row(
        //                       mainAxisAlignment:
        //                           MainAxisAlignment.spaceBetween,
        //                       crossAxisAlignment: CrossAxisAlignment.start,
        //                       children: [
        //                         Expanded(
        //                           child: Text(
        //                             expenseData.description ?? '',
        //                             maxLines: 2,
        //                             style: TextStyles.medium(
        //                               16.sp,
        //                               fontColor: AppColors.grey929da9,
        //                             ),
        //                           ),
        //                         ),
        //                         Gap(5.sp),
        //                         Text(
        //                           DateFormat('d MMMM y')
        //                               .format(expenseData.date!),
        //                           style: TextStyles.medium(
        //                             14.sp,
        //                             fontColor: AppColors.grey616161,
        //                           ),
        //                         ),
        //                       ],
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //               Gap(10.h),
        //               const Separator(color: AppColors.d9d9d9),
        //               Gap(10.h),
        //               Padding(
        //                 padding: EdgeInsets.symmetric(horizontal: 15.w),
        //                 child: Row(
        //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                   children: [
        //                     Text(expenseData.categories!,
        //                         style: TextStyles.medium(14.sp,
        //                             fontColor: AppColors.blueShade2nd)),
        //                     Container(
        //                       padding: EdgeInsets.symmetric(
        //                           horizontal: 15.w, vertical: 5.h),
        //                       decoration: BoxDecoration(
        //                           borderRadius: BorderRadius.circular(5.r),
        //                           color: expenseData.isPaid!
        //                               ? AppColors().dynamicThemeColor.withOpacity(.15)
        //                               : AppColors.orange.withOpacity(0.15)),
        //                       child: Text(
        //                           expenseData.isPaid! ? 'Paid' : 'Unpaid',
        //                           style: TextStyles.semiBold(12.sp,
        //                               fontColor: expenseData.isPaid!
        //                                   ? AppColors().dynamicThemeColor
        //                                   : AppColors.orange)),
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //               Gap(12.h)
        //             ],
        //           ),
        //         ),
        //       );
        //     },
        //   ),
      ),
    );
  }
}
