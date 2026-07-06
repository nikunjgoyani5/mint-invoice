import '../../../../exports.dart';
import '../controllers/change_password_page_controller.dart';

class ChangePasswordPageView extends GetView<ChangePasswordPageController> {
  const ChangePasswordPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        title: Text(
          S.of(context).changePassword,
          style: TextStyles.bold(20, fontColor: AppColors.blueShade2nd),
        ),
        leading: InkWell(
          child: Center(child: Assets.icons.backArrow.svg()),
          onTap: () {
            Get.back();
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.sp),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CommonButton(
              onPressed: controller.resetPasswordClicked,
              widget: Text(
                S.of(context).changePassword,
                style: TextStyles.semiBold(18, fontColor: AppColors.white),
              ),
            ),
            Gap(40.sp)
          ],
        ),
      ),
      body: Form(
        key: controller.formKey,
        child: ListView(
          controller: controller.scrollController,
          padding: EdgeInsets.symmetric(horizontal: 20.sp),
          children: [
            Gap(36.sp),
            Text(
              S.of(context).oldPassword,
              style: TextStyles.semiBold(14.sp),
            ),
            Gap(10.sp),
            Obx(() => CommonTextField(
                  controller: controller.oldPasswordController,
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: controller.showOldPassword,
                  maxLines: 1,
                  hintText: S.of(context).oldPassword,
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
                  prefixIcon: SizedBox(
                    height: 18.sp,
                    width: 18.sp,
                    child: Center(
                        child:
                            Assets.icons.lock.svg(height: 18.sp, width: 18.sp)),
                  ),
                  suffixIcon: InkWell(
                    onTap: () {
                      controller.showOldPassword = !controller.showOldPassword;
                    },
                    child: SizedBox(
                      height: 18.sp,
                      width: 18.sp,
                      child: Center(
                          child: controller.showOldPassword
                              ? Assets.icons.invisible
                                  .svg(height: 18.sp, width: 18.sp)
                              : Assets.icons.visible
                                  .svg(height: 18.sp, width: 18.sp)),
                    ),
                  ),
                )),
            Gap(20.sp),
            Text(
              S.of(context).newPassword,
              style: TextStyles.semiBold(14.sp),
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
                  prefixIcon: SizedBox(
                    height: 18.sp,
                    width: 18.sp,
                    child: Center(
                        child:
                            Assets.icons.lock.svg(height: 18.sp, width: 18.sp)),
                  ),
                  suffixIcon: InkWell(
                    onTap: () {
                      controller.showNewPassword = !controller.showNewPassword;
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
              style: TextStyles.semiBold(14.sp),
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
                  prefixIcon: SizedBox(
                    height: 18.sp,
                    width: 18.sp,
                    child: Center(
                        child:
                            Assets.icons.lock.svg(height: 18.sp, width: 18.sp)),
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
    );
  }
}
