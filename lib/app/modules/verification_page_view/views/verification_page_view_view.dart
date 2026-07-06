import '../../../../exports.dart';
import '../controllers/verification_page_view_controller.dart';

class VerificationPageViewView extends GetView<VerificationPageViewController> {
  const VerificationPageViewView({super.key});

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
            controller.args.isEmail
                ? S.of(context).verifyEmailAddress
                : S.of(context).verifyPhoneNumber,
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
                onPressed: controller.verifyButtonPressed,
                widget: Text(
                  S.of(context).verify,
                  style: TextStyles.semiBold(18, fontColor: AppColors.white),
                ),
              ),
              Gap(40.sp)
            ],
          ),
        ),
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.sp),
          children: [
            Text(
              S.of(context).enterTheVerificationCodeWeJustSentOnYour,
              style: TextStyles.regular(
                16,
                fontColor: AppColors.grey929da9,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  controller.args,
                  style: TextStyles.medium(
                    16,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ),
              ],
            ),
            Gap(50.sp),
            Assets.images.verification.svg(height: 200.sp),
            Gap(50.sp),
            Form(
              key: controller.formKey,
              child: Pinput(
                inputFormatters: [appController.digitWithoutPoint],
                keyboardType: const TextInputType.numberWithOptions(
                    signed: true, decimal: true),
                controller: controller.otpController,
                autofocus: true,
                onSubmitted: (value) {
                  controller.verifyButtonPressed();
                },
                onCompleted: (value) {
                  controller.verifyButtonPressed();
                },
                focusedPinTheme: PinTheme(
                  height: 60.sp,
                  width: 60.sp,
                  decoration: BoxDecoration(
                    color: AppColors().dynamicThemeColor,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  textStyle: TextStyles.medium(
                    22,
                    fontColor: AppColors.white,
                  ),
                ),
                errorPinTheme: PinTheme(
                  height: 60.sp,
                  width: 60.sp,
                  decoration: BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  textStyle: TextStyles.medium(
                    22,
                    fontColor: AppColors.white,
                  ),
                ),
                validator: (p0) {
                  if (p0!.isEmpty) {
                    return 'Enter OTP';
                  }
                  return null;
                },
                submittedPinTheme: PinTheme(
                  height: 60.sp,
                  width: 60.sp,
                  decoration: BoxDecoration(
                    color: AppColors().dynamicThemeColor,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  textStyle: TextStyles.medium(
                    22,
                    fontColor: AppColors.white,
                  ),
                ),
                defaultPinTheme: PinTheme(
                  height: 60.sp,
                  width: 60.sp,
                  decoration: BoxDecoration(
                    color: AppColors.f9f9f9,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  textStyle: TextStyles.medium(
                    22,
                    fontColor: AppColors.white,
                  ),
                ),
              ),
            ),
            Gap(25.sp),
            Center(
              child: Obx(
                () => Text(
                  (controller.enableResend == false)
                      ? '${controller.formatTime(controller.resendRemainingSeconds)} Sec'
                      : '',
                  style: TextStyles.medium(
                    16,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Haven\'t Received a code?',
                  style:
                      TextStyles.medium(16.sp, fontColor: AppColors.grey929da9),
                ),
                Obx(() => TextButton(
                      onPressed: controller.enableResend
                          ? controller.resendButtonPressed
                          : null,
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      child: Text(
                        S.of(context).resend,
                        style: TextStyles.medium(
                          16,
                          fontColor: controller.enableResend
                              ? AppColors().dynamicThemeColor
                              : AppColors.grey929da9,
                        ).copyWith(
                          decoration: controller.enableResend
                              ? TextDecoration.underline
                              : null,
                          decorationColor: controller.enableResend
                              ? AppColors().dynamicThemeColor
                              : AppColors.grey929da9,
                        ),
                      ),
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class EditBottomSheet extends GetView<VerificationPageViewController> {
  const EditBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: InkWell(
            child: Assets.icons.close.svg(),
            onTap: () {
              Get.back();
            },
          ),
        ),
        Center(
          child: Text(
            controller.args.isEmail
                ? S.of(context).editEmailAddress
                : S.of(context).editPhoneNumber,
            style: TextStyles.semiBold(20.sp),
          ),
        ),
        Gap(34.sp),
        Text(
          controller.args.isEmail
              ? S.of(context).emailAddress
              : S.of(context).phoneNumber,
          style: TextStyles.semiBold(14.sp),
        ),
        Gap(10.sp),
        Builder(builder: (context) {
          if (controller.editController.text.isEmail) {
            return CommonTextField(
              height: 60,
              controller: controller.editController,
              keyboardType: TextInputType.emailAddress,
              hintText: S.of(context).enterYourEmail,
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return S.of(context).pleaseEnterYourEmail;
                }
                if (!p0.isEmail) {
                  return S.of(context).pleaseEnterAValidEmail;
                }
                return null;
              },
              prefixIcon: SizedBox(
                height: 18.sp,
                width: 18.sp,
                child: Center(
                  child: Assets.icons.mail.svg(
                    height: 18.sp,
                    width: 18.sp,
                    colorFilter: const ColorFilter.mode(
                        AppColors.grey929da9, BlendMode.srcIn),
                  ),
                ),
              ),
            );
          } else {
            return SizedBox(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      showCountryPicker(
                        context: context,
                        searchAutofocus: true,
                        showPhoneCode: true,
                        onSelect: (Country country) {
                          controller.country = country;
                          log('${country.toJson()}');
                        },
                      );
                    },
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.f9f9f9,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Obx(() => Text(
                                  controller.country?.iswWorldWide == true
                                      ? '\uD83C\uDF0D'
                                      : Utils.countryCodeToEmoji(
                                          controller.country?.countryCode ??
                                              'IN'),
                                  style: const TextStyle(fontSize: 14),
                                )),
                            const Gap(5),
                            Assets.icons.dropdown.svg(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Gap(5),
                  Expanded(
                    child: CommonTextField(
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(
                            controller.country?.example.length ?? 10),
                      ],
                      controller: controller.editController,
                      hintText: S.of(context).phoneNumber,
                      prefixIcon: SizedBox(
                        height: 18.sp,
                        width: 18.sp,
                        child: Center(
                          child: Assets.icons.call.svg(
                            height: 18.sp,
                            width: 18.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        }),
        const Gap(30),
        CommonButton(
          onPressed: controller.onSaveButtonPressed,
          widget: Text(
            S.of(context).save,
            style: TextStyles.semiBold(18, fontColor: AppColors.white),
          ),
        ),
      ],
    );
  }
}
