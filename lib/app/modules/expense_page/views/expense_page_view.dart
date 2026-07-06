import '../../../../exports.dart';
import '../../../data/models/expense_model.dart';
import '../controllers/expense_page_controller.dart';
import 'create_expense_page.dart';
import 'expense_grid_view.dart';
import 'expense_tile_view.dart';

class ExpensePageView extends GetView<ExpensePageController> {
  const ExpensePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        controller.onPressedBackExpenseView();
        return true;
      },
      child: GestureDetector(
        onTap: appController.closeKeyboard,
        child: GetBuilder<ExpensePageController>(
          builder: (controller) => Scaffold(
            backgroundColor: AppColors.webBg,
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                child: Center(child: Assets.icons.backArrow.svg()),
                onTap: () {
                  controller.onPressedBackExpenseView();
                },
              ),
              title: Text(
                'Expenses',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              ),

              // actions: [
              //   IconButton(
              //     onPressed: () {
              //       controller.isSearchEnable = !controller.isSearchEnable;
              //       controller.update();
              //     },
              //     icon: Assets.icons.search.svg(),
              //   )
              // ],
            ),
            floatingActionButton: GestureDetector(
              onTap: () async {
                HapticFeedback.vibrate();
                await Get.to(() => const CreateExpensePage());
                controller.update();
              },
              child: Assets.images.createNewDarkBtn.svg(),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerFloat,
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: StreamBuilder<ExpenseModel>(
                  stream: controller.expenssDataStream,
                  builder: (context, snapshot) {
                    List<ExpenseData> res = [];
                    if (snapshot.data != null) {
                      res = snapshot.data!.data!;
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Text(snapshot.error.toString()),
                      );
                    } else if (snapshot.hasData) {
                      return Column(
                        children: [
                          Gap(20.h),
                          Visibility(
                            visible: controller.isSearchEnable,
                            child: CommonTextField(
                              hintText: 'Search...',
                              fillColor: AppColors.white,
                              controller: controller.searchControler,
                              prefixIcon: SizedBox(
                                height: 18.sp,
                                width: 18.sp,
                                child: Center(child: Assets.icons.search.svg()),
                              ),
                              onChanged: (newVal) async {
                                controller.searchExpenseList(
                                    newVal, snapshot.data!);
                              },
                            ),
                          ),
                          Gap(15.sp),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: controller.statusList.map(
                              (status) {
                                return GestureDetector(
                                  onTap: () {
                                    controller.onTabSelect(status);
                                  },
                                  child: AnimatedContainer(
                                    duration: 300.milliseconds,
                                    height: 35.sp,
                                    width: 120.sp,
                                    decoration: BoxDecoration(
                                      color: controller.selectedTab == status
                                          ? AppColors().dynamicThemeColor
                                          : AppColors.white,
                                      borderRadius: BorderRadius.circular(50.r),
                                    ),
                                    child: Center(
                                      child: Text(
                                        status,
                                        style: TextStyles.medium(
                                          15.sp,
                                          fontColor:
                                              controller.selectedTab == status
                                                  ? AppColors.white
                                                  : null,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ).toList(),
                          ),
                          Gap(20.h),
                          if (controller.expenseList.isNotEmpty)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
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
                                        fontColor:
                                            AppColors().dynamicThemeColor),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: controller.menuTypeChanged,
                                  child: Container(
                                    height: 30.sp,
                                    width: 30.sp,
                                    decoration: const BoxDecoration(
                                      color: AppColors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(child: Obx(() {
                                      if (controller.isGridView == false) {
                                        return Assets.icons.cardMenu.svg();
                                      } else {
                                        return Assets.icons.tileMenu.svg();
                                      }
                                    })),
                                  ),
                                ),
                              ],
                            ),
                          Gap(10.h),
                          Obx(() => controller.isGridView
                              ? ExpenseGridView(
                                  expenseList: controller.selectedTab == 'Paid'
                                      ? controller.expenseList
                                          .where((element) =>
                                              element.isPaid == true)
                                          .toList()
                                      : controller.selectedTab == 'Unpaid'
                                          ? controller.expenseList
                                              .where((element) =>
                                                  element.isPaid == false)
                                              .toList()
                                          : controller.expenseList)
                              : ExpenseTileView(
                                  expenseList: controller.selectedTab == 'Paid'
                                      ? controller.expenseList
                                          .where((element) =>
                                              element.isPaid == true)
                                          .toList()
                                      : controller.selectedTab == 'Unpaid'
                                          ? controller.expenseList
                                              .where((element) =>
                                                  element.isPaid == false)
                                              .toList()
                                          : controller.expenseList)),
                          Gap(100.h),
                        ],
                      );
                    } else {
                      controller.getAllExpense();
                      return const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Align(
                              alignment: Alignment.center,
                              child: SizedBox(
                                  height: 50,
                                  width: 50,
                                  child: CircularProgressIndicator()))
                        ],
                      );
                    }
                  }),
            ),
          ),
        ),
      ),
    );
  }
}
