part of '../settings_page_view.dart';

class ChangePasswordView extends GetView<SettingsPageController> {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: () {
                Get.back();
              },
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Change Password',
              style: TextStyles.semiBold(
                20.spMax,
                fontColor: AppColors.blueShade2nd,
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: CommonButton(
              onPressed: () {
                controller.changePassword(pl);
              },
              widget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Save',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                  Gap(20.h),
                ],
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Form(
                key: controller.changePasswordFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(20.h),
                    Text(
                      'Old Password',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(10.h),
                    CommonTextField(
                      maxLines: 1,
                      hintText: 'Old Password',
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: controller.isPassVisible,
                      controller: controller.passController,
                      prefixIcon: Assets.icons.lock
                          .svg(height: 12, width: 15, fit: BoxFit.scaleDown),
                      suffixIcon: InkWell(
                        onTap: () {
                          controller.isPassVisible = !controller.isPassVisible;
                          controller.update();
                        },
                        child: controller.isPassVisible == true
                            ? Assets.icons.visible.svg(
                                height: 18, width: 18, fit: BoxFit.scaleDown)
                            : Assets.icons.invisible.svg(
                                height: 18, width: 18, fit: BoxFit.scaleDown),
                      ),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Please Enter Old Password';
                        }
                        return null;
                      },
                    ),
                    Gap(20.h),
                    Text(
                      'New Password',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(10.h),
                    CommonTextField(
                      maxLines: 1,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: controller.isNPassVisible,
                      hintText: 'New Password',
                      controller: controller.newPassController,
                      prefixIcon: Assets.icons.lock
                          .svg(height: 12, width: 15, fit: BoxFit.scaleDown),
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      suffixIcon: InkWell(
                        onTap: () {
                          controller.isNPassVisible =
                              !controller.isNPassVisible;
                          controller.update();
                        },
                        child: controller.isNPassVisible == true
                            ? Assets.icons.visible.svg(
                                height: 18, width: 18, fit: BoxFit.scaleDown)
                            : Assets.icons.invisible.svg(
                                height: 18, width: 18, fit: BoxFit.scaleDown),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Please Enter New Password';
                        }

                        if (val.length < 8) {
                          return S
                              .of(context)
                              .pleaseEnterAPasswordWithAtLeast8Characters;
                        }
                        return null;
                      },
                    ),
                    Gap(20.h),
                    Text(
                      'Confirm New Password',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(10.h),
                    CommonTextField(
                      maxLines: 1,
                      obscureText: controller.isCNPassVisible,
                      keyboardType: TextInputType.visiblePassword,
                      hintText: 'Confirm New Password',
                      controller: controller.cNewPassController,
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      prefixIcon: Assets.icons.lock
                          .svg(height: 12, width: 15, fit: BoxFit.scaleDown),
                      suffixIcon: InkWell(
                        onTap: () {
                          controller.isCNPassVisible =
                              !controller.isCNPassVisible;
                          controller.update();
                        },
                        child: controller.isCNPassVisible == true
                            ? Assets.icons.visible.svg(
                                height: 18, width: 18, fit: BoxFit.scaleDown)
                            : Assets.icons.invisible.svg(
                                height: 18, width: 18, fit: BoxFit.scaleDown),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Please Enter Confirm New Password';
                        } else if (val != controller.newPassController.text) {
                          return 'Confirm Password Does Not Match';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
