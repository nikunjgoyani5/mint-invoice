part of 'gst_report_page_view.dart';

class EditGstReportNameBottomsheet extends StatelessWidget {
  const EditGstReportNameBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GstReportPageController>(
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
                  'Edit Gst Report Name',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(10.h),
                Text(
                  'Gst Report Name',
                  style: TextStyles.bold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                    controller: controller.gstReportNameController,
                    hintText: 'Enter Gst Report Name',
                    keyboardType: TextInputType.name,
                    readOnly: false),
                Gap(35.h),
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
