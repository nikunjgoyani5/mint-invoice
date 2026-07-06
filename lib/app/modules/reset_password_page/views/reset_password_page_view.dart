import '../../../../exports.dart';
import '../controllers/reset_password_page_controller.dart';

class ResetPasswordPageView extends GetView<ResetPasswordPageController> {
  const ResetPasswordPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        appController.closeKeyboard();
      },
      child: Scaffold(
        appBar: AppBar(
            scrolledUnderElevation: 0,
            title: Text(
              S.of(context).resetPassword,
              style: TextStyles.bold(20, fontColor: AppColors.blueShade2nd),
            ),
            leading: InkWell(
              child: Center(child: Assets.icons.backArrow.svg()),
              onTap: () {
                Get.back();
              },
            )),
        floatingActionButton: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.sp),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonButton(
                onPressed: controller.resetPasswordClicked,
                widget: Text(
                  S.of(context).resetPassword,
                  style: TextStyles.semiBold(18, fontColor: AppColors.white),
                ),
              ),
              // Gap(40.sp)
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: Form(
          key: controller.formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 20.sp),
            children: [
              Gap(36.sp),
              Text(
                S.of(context).newPassword,
                style: TextStyles.semiBold(16.sp),
              ),
              Gap(10.sp),
              Obx(() => CommonTextField(
                    controller: controller.newPasswordController,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: controller.showNewPassword,
                    maxLines: 1,
                    hintText: S.of(context).newPassword,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return S.of(context).pleaseEnterAPassword;
                      }
                      if (p0.length < 8) {
                        return S
                            .of(context)
                            .pleaseEnterAPasswordWithAtLeast8Characters;
                      }
                      return null;
                    },
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red),
                    prefixIcon: SizedBox(
                      height: 18.sp,
                      width: 18.sp,
                      child: Center(
                          child: Assets.icons.lock
                              .svg(height: 18.sp, width: 18.sp)),
                    ),
                    suffixIcon: InkWell(
                      onTap: () {
                        controller.showNewPassword =
                            !controller.showNewPassword;
                      },
                      child: SizedBox(
                        height: 18.sp,
                        width: 18.sp,
                        child: Center(
                            child: controller.showNewPassword
                                ? Assets.icons.invisible
                                    .svg(height: 18.sp, width: 18.sp)
                                : Assets.icons.visible
                                    .svg(height: 18.sp, width: 18.sp)),
                      ),
                    ),
                  )),
              Gap(20.sp),
              Text(
                S.of(context).confirmNewPassword,
                style: TextStyles.semiBold(16.sp),
              ),
              Gap(10.sp),
              Obx(() => CommonTextField(
                    controller: controller.confirmNewPasswordController,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: controller.showConfirmNewPassword,
                    maxLines: 1,
                    hintText: S.of(context).confirmNewPassword,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return S.of(context).pleaseEnterAConfirmPassword;
                      }
                      if (p0 != controller.newPasswordController.text) {
                        return S.of(context).confirmNewPasswordIsNotMatches;
                      }
                      return null;
                    },
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red),
                    prefixIcon: SizedBox(
                      height: 18.sp,
                      width: 18.sp,
                      child: Center(
                          child: Assets.icons.lock
                              .svg(height: 18.sp, width: 18.sp)),
                    ),
                    suffixIcon: InkWell(
                      onTap: () {
                        controller.showConfirmNewPassword =
                            !controller.showConfirmNewPassword;
                      },
                      child: SizedBox(
                        height: 18.sp,
                        width: 18.sp,
                        child: Center(
                            child: controller.showConfirmNewPassword
                                ? Assets.icons.invisible
                                    .svg(height: 18.sp, width: 18.sp)
                                : Assets.icons.visible
                                    .svg(height: 18.sp, width: 18.sp)),
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
