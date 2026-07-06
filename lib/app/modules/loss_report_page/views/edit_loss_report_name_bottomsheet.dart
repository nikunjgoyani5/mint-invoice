import '../../../../exports.dart';
import '../controllers/loss_report_page_controller.dart';

class EditLossReportNameBottomsheet extends StatelessWidget {
  const EditLossReportNameBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LossReportPageController>(
      builder: (controller) => GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: CommonBottomSheet(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Loss Report Name',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(10.sp),
                Text(
                  'Loss Report Name',
                  style: TextStyles.bold(16.sp),
                ),
                Gap(12.sp),
                CommonTextField(
                    controller: controller.lossReportNameController,
                    hintText: 'Enter Loss Report Name',
                    keyboardType: TextInputType.name,
                    readOnly: false),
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
                  onPressed: controller.onPressedSaveReportName,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
