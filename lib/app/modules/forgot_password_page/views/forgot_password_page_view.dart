import '../../../../exports.dart';
import '../controllers/forgot_password_page_controller.dart';

class ForgotPasswordPageView extends GetView<ForgotPasswordPageController> {
  const ForgotPasswordPageView({super.key});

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
              S.of(context).forgotPassword,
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
                onPressed: controller.submitButtonClicked,
                widget: Text(
                  S.of(context).sendOtp,
                  style: TextStyles.semiBold(18, fontColor: AppColors.white),
                ),
              ),
              // Gap(40.sp)
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.sp),
          children: [
            Text(
              controller.isFromMail
                  ? S
                      .of(context)
                      .enterYourRegisteredEmailBelowToReceivePasswordResetInstruction
                  : S
                      .of(context)
                      .enterYourRegisteredPhoneNumberBelowToReceiveOtp,
              style: TextStyles.regular(
                19.sp,
                fontColor: AppColors.grey929da9,
              ),
            ),
            Gap(48.sp),
            Text(
              controller.isFromMail
                  ? S.of(context).emailAddress
                  : S.of(context).phoneNumber,
              style: TextStyles.semiBold(16.sp),
            ),
            Gap(10.sp),
            Form(
              key: controller.formKey,
              child: Builder(builder: (context) {
                if (controller.isFromMail) {
                  return CommonTextField(
                    /// DON'T UNCOMMENT OTHERWISE TEXT FIELD WILL BE SMALL
                    // height: 60,
                    onSubmitted: (p0) => controller.submitButtonClicked(),
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: S.of(context).enterYourEmail,
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red),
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
                          height: 13.sp,
                          width: 13.sp,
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
                                                controller
                                                        .country?.countryCode ??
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
                            controller: controller.phoneNumberController,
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
            ),
          ],
        ),
      ),
    );
  }
}
