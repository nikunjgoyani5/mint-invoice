import '../../../../exports.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../controllers/delete_account_controller.dart';
import 'account_removed_screen.dart';

class SelectReasonScreen extends GetView<DeleteAccountController> {
  const SelectReasonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Center(child: Assets.icons.backArrow.svg()),
        ),
        title: Text(
          'Delete account',
          style: TextStyles.semiBold(
            20.spMax,
            fontColor: AppColors.blueShade2nd,
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20.sp),
        child: CommonButton(
          onPressed: () {
            if (controller.reasonList.every((e) => e['isSelected'] == false)) {
              showSnackBar(
                title: 'Delete Account',
                message: 'Select a reason',
                bgColor: AppColors.red,
              );
            } else {
              if (controller.formKey.currentState!.validate()) {
                Get.to(() => const AccountRemovedScreen());
              }
            }
          },
          color: AppColors.red,
          widget: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Done',
                style: TextStyles.semiBold(18.sp, fontColor: AppColors.white),
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 22.w, right: 22.w, top: 30.h),
        child: SingleChildScrollView(
          controller: controller.scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Why did you decide to leave this app?',
                style: TextStyles.bold(
                  24.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              Gap(5.h),
              Text(
                'Give an optional feedback to help us improve!',
                style: TextStyles.medium(
                  16.sp,
                  fontColor: AppColors.grey929da9,
                ),
              ),
              Gap(35.h),
              GetBuilder<DeleteAccountController>(builder: (ctrl) {
                return ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (BuildContext context, int index) =>
                      Gap(30.h),
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.reasonList.length,
                  itemBuilder: (BuildContext context, int index) {
                    Map<String, dynamic> data = controller.reasonList[index];
                    return Row(
                      children: [
                        CustomCheckbox(
                          size: 20.sp,
                          value: data['isSelected'],
                          activeColor: AppColors().dynamicThemeColor,
                          onChanged: (newVal) {
                            data['isSelected'] = newVal;
                            controller.update();
                          },
                        ),
                        Gap(16.w),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              data['isSelected'] = !data['isSelected'];
                              controller.update();
                            },
                            child: Text(
                              data['reason'],
                              maxLines: 2,
                              style: TextStyles.medium(
                                18.sp,
                                fontColor: AppColors.blueShade2nd,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              }),
              Gap(10.h),
              GetBuilder<DeleteAccountController>(builder: (ctrl) {
                return Form(
                  key: controller.formKey,
                  child: Visibility(
                    visible: controller.reasonList.last['isSelected'],
                    child: CommonTextField(
                      hintText: 'Enter Break Here',
                      controller: controller.otherReasonController,
                      maxLines: 3,
                      validator: (val) {
                        if (controller.reasonList.last['isSelected'] == true &&
                            val!.isEmpty) {
                          return 'Enter Reason';
                        } else {
                          return null;
                        }
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
