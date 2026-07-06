import '../../../../exports.dart';
import '../controllers/expense_page_controller.dart';

class EditExpenseNumberSheet extends StatelessWidget {
  const EditExpenseNumberSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExpensePageController>(
      builder: (controller) => CommonBottomSheet(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Expense Date & Number',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ),
              Gap(10.h),
              Text(
                'Expense Name',
                style: TextStyles.bold(16.sp),
              ),
              Gap(12.sp),
              CommonTextField(
                  controller: controller.expenseNumberControler,
                  hintText: 'Enter expense name',
                  keyboardType: TextInputType.name,
                  readOnly: false),
              Gap(12.sp),
              Text(
                'Expense date',
                style: TextStyles.bold(16.sp),
              ),
              Gap(12.sp),
              CommonTextField(
                controller: controller.expenseDateController,
                hintText: 'Select Date',
                readOnly: true,
                onTap: controller.pickExpenseDate,
                suffixIcon: const Icon(
                  Icons.calendar_today,
                  color: AppColors.grey929da9,
                ),
              ),
              Gap(35.sp),
              CommonButton(
                widget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Save',
                      style: TextStyles.semiBold(
                        18,
                        fontColor: AppColors.white,
                      ),
                    ),
                    const Gap(10),
                    Assets.icons.nextArrow.svg(),
                  ],
                ),
                onPressed: controller.onSavePressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
