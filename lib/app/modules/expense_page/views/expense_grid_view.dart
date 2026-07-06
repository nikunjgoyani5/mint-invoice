import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/expense_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../controllers/expense_page_controller.dart';
import 'create_expense_page.dart';

class ExpenseGridView extends StatelessWidget {
  final List<ExpenseData> expenseList;
  const ExpenseGridView({super.key, required this.expenseList});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return (expenseList.isEmpty)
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
        : GetBuilder<ExpensePageController>(
            builder: (controller) => Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                itemCount: expenseList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio: 3 / 3.6),
                itemBuilder: (context, index) {
                  final expenseData = expenseList[index];
                  return GestureDetector(
                    onTap: () async {
                      // Get.back();
                      await adService.showInterAds(() async {
                        await Get.to(
                            () => CreateExpensePage(expense: expenseData));
                      }, AdsLabel.backIntrestitial);
                    },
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
                    child: Card(
                      margin: EdgeInsets.zero,
                      color: AppColors.white,
                      elevation: 1,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Gap(15.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Container(
                                      alignment: Alignment.centerRight,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12.w, vertical: 4.h),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5.r),
                                          color: expenseData.isPaid!
                                              ? AppColors()
                                                  .dynamicThemeColor
                                                  .withOpacity(.15)
                                              : AppColors.orange
                                                  .withOpacity(0.15)),
                                      child: Text(
                                          expenseData.isPaid!
                                              ? 'Paid'
                                              : 'Unpaid',
                                          style: TextStyles.semiBold(11.sp,
                                              fontColor: expenseData.isPaid!
                                                  ? AppColors()
                                                      .dynamicThemeColor
                                                  : AppColors.orange)),
                                    ),
                                  ],
                                ),
                                Text(
                                  expenseData.expenceNumber ?? '',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors.blueShade2nd),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Gap(3.h),
                                Text(expenseData.categories ?? '',
                                    style: TextStyles.medium(14.sp,
                                        fontColor: AppColors.c545454)),
                                Gap(5.h),
                                Text(
                                  expenseData.description ?? '',
                                  style: TextStyles.regular(14.sp,
                                      fontColor: AppColors.grey929da9),
                                  textAlign: TextAlign.start,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          // Gap(10.h),
                          const Spacer(),
                          const Separator(color: AppColors.d9d9d9),
                          Gap(10.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    '${appController.currencySymbolOnly} ${moneyFormatter(double.parse(expenseData.taxAmount?.toString() ?? '0'))}',
                                    // '${appController.currencySymbolOnly} : ${expenseData.taxAmount?.toString() ?? ''}',
                                    style: TextStyles.semiBold(16.sp,
                                        fontColor:
                                            AppColors().dynamicThemeColor)),
                                Gap(5.h),
                                Text(
                                    DateFormat('d MMMM y').format(
                                        expenseData.date ?? DateTime.now()),
                                    style: TextStyles.medium(14.sp,
                                        fontColor: AppColors.grey616161)),
                              ],
                            ),
                          ),
                          Gap(10.h),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
  }
}
