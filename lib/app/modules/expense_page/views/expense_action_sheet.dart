import '../../../data/models/expense_model.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../../exports.dart';
import '../controllers/expense_page_controller.dart';
import 'create_expense_page.dart';

class ExpenseActionSheet extends StatelessWidget {
  final ExpenseData expenseData;
  final bool isAllData;
  const ExpenseActionSheet({
    super.key,
    required this.expenseData,
    this.isAllData = false,
  });

  @override
  Widget build(BuildContext context) {
    ExpensePageController controller;
    if (ExpensePageController().initialized) {
      controller = Get.find<ExpensePageController>();
    } else {
      controller = Get.put(ExpensePageController());
    }
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: false);
    return CommonBottomSheet(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
                Get.to(() => CreateExpensePage(expense: expenseData));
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
                            color: AppColors.f9f9f9, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Assets.icons.editPenWhite.svg(
                            color: AppColors().dynamicThemeColor,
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
                        isAllData: isAllData,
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
                            color: AppColors.f9f9f9, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Assets.icons.deleteGreen.svg(
                          color: AppColors().dynamicThemeColor,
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
          ],
        ),
      ),
    );
  }
}
