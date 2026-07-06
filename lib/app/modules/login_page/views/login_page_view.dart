import '../../../../exports.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../../register_page/controllers/register_page_controller.dart';
import '../controllers/login_page_controller.dart';

class LoginPageView extends GetView<LoginPageController> {
  const LoginPageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GestureDetector(
      onTap: () {
        appController.closeKeyboard();
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        bottomNavigationBar: Stack(
          alignment: Alignment.topCenter,
          children: [
            // Opacity(
            //     opacity: 0.2,
            //     child: Lottie.asset('assets/animation/anm_log_In_shap.zip')),
            Assets.images.authBottomImage.svg(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  S.of(context).dontHaveAnAccount,
                  style: TextStyles.semiBold(16.sp),
                ),
                GestureDetector(
                  onTap: () {
                    if (Get.isRegistered<RegisterPageController>()) {
                      Get.back();
                    } else {
                      Get.toNamed(Routes.REGISTER_PAGE);
                    }
                    // Get.offAndToNamed(Routes.REGISTER_PAGE);
                  },
                  child: Text(
                    S.of(context).register,
                    style: TextStyles.semiBold(16.sp,
                            fontColor: AppColors().dynamicThemeColor)
                        .copyWith(
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors().dynamicThemeColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        body: Stack(
          children: [
            SafeArea(
              child: ListView(
                controller: controller.scrollController,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(18.sp),
                        Text(
                          S.of(context).loginAccount,
                          style: TextStyles.bold(22.sp),
                        ),
                        Gap(30.sp),
                        // Container(
                        //   height: 60.sp,
                        //   padding: EdgeInsets.all(8.sp),
                        //   decoration: BoxDecoration(
                        //     color: AppColors.f5f5f5,
                        //     borderRadius: BorderRadius.circular(50.r),
                        //   ),
                        //   child: Theme(
                        //     data: ThemeData(
                        //       useMaterial3: false,
                        //     ),
                        //     child: TabBar(
                        //       controller: controller.tabController,
                        //       indicator: BoxDecoration(
                        //         borderRadius: BorderRadius.circular(
                        //           25.0,
                        //         ),
                        //         color: AppColors().dynamicThemeColor,
                        //       ),
                        //       labelColor: AppColors.white,
                        //       unselectedLabelColor: AppColors.blueShade2nd,
                        //       labelStyle: TextStyles.semiBold(16.sp),
                        //       tabs: [
                        //         Tab(
                        //           text: S.of(context).email,
                        //         ),
                        //         Tab(
                        //           text: S.of(context).phoneNumber,
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        // Gap(30.sp),
                      ],
                    ),
                  ),
                  // SizedBox(
                  //   height: 320.sp,
                  //   child: TabBarView(
                  //     controller: controller.tabController,
                  //     children: [
                  //       Padding(
                  //         padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  //         child: Form(
                  //           key: controller.formKeyEmailNPasssword,
                  //           child: Column(
                  //             mainAxisSize: MainAxisSize.min,
                  //             crossAxisAlignment: CrossAxisAlignment.start,
                  //             children: [
                  //               Text(
                  //                 S.of(context).emailAddress,
                  //                 style: TextStyles.bold(16.sp),
                  //               ),
                  //               Gap(10.sp),
                  //               CommonTextField(
                  //                 controller: controller.emailController,
                  //                 keyboardType: TextInputType.emailAddress,
                  //                 hintText: S.of(context).enterYourEmail,
                  //                 validator: (p0) {
                  //                   if (p0 == null || p0.isEmpty) {
                  //                     return S.of(context).pleaseEnterYourEmail;
                  //                   }
                  //                   if (!p0.isEmail) {
                  //                     return S.of(context).pleaseEnterAValidEmail;
                  //                   }
                  //                   return null;
                  //                 },
                  //                 prefixIcon: SizedBox(
                  //                   height: 18.sp,
                  //                   width: 18.sp,
                  //                   child: Center(
                  //                       child: Assets.icons.mail
                  //                           .svg(height: 18.sp, width: 18.sp)),
                  //                 ),
                  //               ),
                  //               Gap(20.sp),
                  //               Text(
                  //                 S.of(context).password,
                  //                 style: TextStyles.bold(16.sp),
                  //               ),
                  //               Gap(10.h),
                  //               Obx(
                  //                 () => CommonTextField(
                  //                   controller: controller.passwordController,
                  //                   keyboardType: TextInputType.visiblePassword,
                  //                   obscureText: controller.showPassword,
                  //                   maxLines: 1,
                  //                   hintText: S.of(context).password,
                  //                   onSubmitted: (p0) =>
                  //                       controller.submitButtonClicked(pl),
                  //                   validator: (p0) {
                  //                     if (p0 == null || p0.isEmpty) {
                  //                       return S.of(context).pleaseEnterAPassword;
                  //                     }
                  //                     if (p0.length < 8) {
                  //                       return S
                  //                           .of(context)
                  //                           .pleaseEnterAPasswordWithAtLeast8Characters;
                  //                     }
                  //                     return null;
                  //                   },
                  //                   prefixIcon: SizedBox(
                  //                     height: 18.sp,
                  //                     width: 18.sp,
                  //                     child: Center(
                  //                         child: Assets.icons.lock
                  //                             .svg(height: 18.sp, width: 18.sp)),
                  //                   ),
                  //                   suffixIcon: InkWell(
                  //                     onTap: () {
                  //                       controller.showPassword =
                  //                           !controller.showPassword;
                  //                     },
                  //                     child: SizedBox(
                  //                       height: 18.sp,
                  //                       width: 18.sp,
                  //                       child: Center(
                  //                           child: controller.showPassword
                  //                               ? Assets.icons.invisible.svg(
                  //                                   height: 18.sp, width: 18.sp)
                  //                               : Assets.icons.visible.svg(
                  //                                   height: 18.sp, width: 18.sp)),
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ),
                  //               Align(
                  //                 alignment: Alignment.centerRight,
                  //                 child: TextButton(
                  //                   onPressed: controller.onForgotPasswordPressed,
                  //                   child: Text(
                  //                     S.of(context).forgotPassword,
                  //                     style: TextStyles.semiBold(15.sp,
                  //                             fontColor: AppColors().dynamicThemeColor)
                  //                         .copyWith(
                  //                       decoration: TextDecoration.underline,
                  //                       decorationColor: AppColors().dynamicThemeColor,
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //         ),
                  //       ),
                  //       Padding(
                  //         padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  //         child: Form(
                  //           key: controller.formKeyPhoneNumber,
                  //           child: Column(
                  //             mainAxisSize: MainAxisSize.min,
                  //             crossAxisAlignment: CrossAxisAlignment.start,
                  //             children: [
                  //               Text(
                  //                 S.of(context).phoneNumber,
                  //                 style: TextStyles.bold(16.sp),
                  //               ),
                  //               Gap(10.sp),
                  //               SizedBox(
                  //                 child: Row(
                  //                   crossAxisAlignment: CrossAxisAlignment.start,
                  //                   children: [
                  //                     InkWell(
                  //                       onTap: () {
                  //                         showCountryPicker(
                  //                           context: context,
                  //                           searchAutofocus: true,
                  //                           showPhoneCode: true,
                  //                           onSelect: (Country country) {
                  //                             appController.country = country;
                  //                             log('${country.toJson()}');
                  //                             appController.update();
                  //                           },
                  //                         );
                  //                       },
                  //                       child: Container(
                  //                         width: 64,
                  //                         height: 58.sp,
                  //                         decoration: BoxDecoration(
                  //                           color: AppColors.f9f9f9,
                  //                           borderRadius:
                  //                               BorderRadius.circular(10.r),
                  //                         ),
                  //                         child: Center(
                  //                           child: Row(
                  //                             mainAxisSize: MainAxisSize.min,
                  //                             children: [
                  //                               Obx(() => Text(
                  //                                     appController.country
                  //                                                 ?.iswWorldWide ==
                  //                                             true
                  //                                         ? '\uD83C\uDF0D'
                  //                                         : Utils.countryCodeToEmoji(
                  //                                             appController
                  //                                                     .country
                  //                                                     ?.countryCode ??
                  //                                                 'IN'),
                  //                                     style: TextStyle(
                  //                                         fontSize: 16.sp),
                  //                                   )),
                  //                               const Gap(5),
                  //                               Assets.icons.dropdown.svg(),
                  //                             ],
                  //                           ),
                  //                         ),
                  //                       ),
                  //                     ),
                  //                     const Gap(5),
                  //                     Expanded(
                  //                       child: Obx(() {
                  //                         return CommonTextField(
                  //                           keyboardType: TextInputType.phone,
                  //                           inputFormatters: [
                  //                             FilteringTextInputFormatter
                  //                                 .digitsOnly,
                  //                             LengthLimitingTextInputFormatter(
                  //                                 appController.country?.example
                  //                                         .length ??
                  //                                     10),
                  //                           ],
                  //                           controller:
                  //                               controller.phoneNumberController,
                  //                           hintText: S.of(context).phoneNumber,
                  //                           prefixIcon: SizedBox(
                  //                             height: 18.sp,
                  //                             width: 18.sp,
                  //                             child: Center(
                  //                                 child: Assets.icons.call.svg(
                  //                                     height: 18.sp,
                  //                                     width: 18.sp)),
                  //                           ),
                  //                         );
                  //                       }),
                  //                     ),
                  //                   ],
                  //                 ),
                  //               ),
                  //               Gap(20.h),
                  //               Text(
                  //                 S.of(context).password,
                  //                 style: TextStyles.bold(16.sp),
                  //               ),
                  //               Gap(10.sp),
                  //               Obx(
                  //                 () => CommonTextField(
                  //                   controller: controller.passwordController,
                  //                   keyboardType: TextInputType.visiblePassword,
                  //                   obscureText: controller.showPassword,
                  //                   maxLines: 1,
                  //                   hintText: S.of(context).password,
                  //                   onSubmitted: (p0) =>
                  //                       controller.submitButtonClicked(pl),
                  //                   validator: (p0) {
                  //                     if (p0 == null || p0.isEmpty) {
                  //                       return S.of(context).pleaseEnterAPassword;
                  //                     }
                  //                     if (p0.length < 8) {
                  //                       return S
                  //                           .of(context)
                  //                           .pleaseEnterAPasswordWithAtLeast8Characters;
                  //                     }
                  //                     return null;
                  //                   },
                  //                   prefixIcon: SizedBox(
                  //                     height: 18.sp,
                  //                     width: 18.sp,
                  //                     child: Center(
                  //                         child: Assets.icons.lock
                  //                             .svg(height: 18.sp, width: 18.sp)),
                  //                   ),
                  //                   suffixIcon: InkWell(
                  //                     onTap: () {
                  //                       controller.showPassword =
                  //                           !controller.showPassword;
                  //                     },
                  //                     child: SizedBox(
                  //                       height: 18.sp,
                  //                       width: 18.sp,
                  //                       child: Center(
                  //                           child: controller.showPassword
                  //                               ? Assets.icons.invisible.svg(
                  //                                   height: 18.sp, width: 18.sp)
                  //                               : Assets.icons.visible.svg(
                  //                                   height: 18.sp, width: 18.sp)),
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ),
                  //               Align(
                  //                 alignment: Alignment.centerRight,
                  //                 child: TextButton(
                  //                   onPressed: controller.onForgotPasswordPressed,
                  //                   child: Text(
                  //                     S.of(context).forgotPassword,
                  //                     style: TextStyles.semiBold(15.sp,
                  //                             fontColor: AppColors().dynamicThemeColor)
                  //                         .copyWith(
                  //                       decoration: TextDecoration.underline,
                  //                       decorationColor: AppColors().dynamicThemeColor,
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: Form(
                      key: controller.formKeyEmailNPasssword,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).emailAddress,
                            style: TextStyles.bold(16.sp),
                          ),
                          Gap(10.sp),
                          CommonTextField(
                            controller: controller.emailController,
                            keyboardType: TextInputType.emailAddress,
                            focusNode: controller.emailFocusNode,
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
                            inputFormatters: [appController.emailTextInput],
                            prefixIcon: SizedBox(
                              height: 18.sp,
                              width: 18.sp,
                              child: Center(
                                  child: Assets.icons.mail
                                      .svg(height: 13.sp, width: 13.sp)),
                            ),
                            errorBorderSide:
                                const BorderSide(color: AppColors.red),
                            focusedErrorBorderSide:
                                const BorderSide(color: AppColors.red),
                          ),
                          Gap(20.sp),
                          Text(
                            S.of(context).password,
                            style: TextStyles.bold(16.sp),
                          ),
                          Gap(10.h),
                          Obx(
                            () => CommonTextField(
                              controller: controller.passwordController,
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: controller.showPassword,
                              maxLines: 1,
                              hintText: S.of(context).password,
                              onSubmitted: (p0) =>
                                  controller.submitButtonClicked(pl),
                              validator: (p0) {
                                if (p0 == null || p0.isEmpty) {
                                  return S.of(context).pleaseEnterAPassword;
                                }
                                /*if (p0.length < 8) {
                                  return S
                                      .of(context)
                                      .pleaseEnterAPasswordWithAtLeast8Characters;
                                }*/
                                return null;
                              },
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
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
                                  controller.showPassword =
                                      !controller.showPassword;
                                },
                                child: SizedBox(
                                  height: 18.sp,
                                  width: 18.sp,
                                  child: Center(
                                      child: controller.showPassword
                                          ? Assets.icons.invisible
                                              .svg(height: 18.sp, width: 18.sp)
                                          : Assets.icons.visible.svg(
                                              height: 18.sp, width: 18.sp)),
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: controller.onForgotPasswordPressed,
                              child: Text(
                                S.of(context).forgotPassword,
                                style: TextStyles.semiBold(15.sp,
                                        fontColor:
                                            AppColors().dynamicThemeColor)
                                    .copyWith(
                                  decoration: TextDecoration.underline,
                                  decorationColor:
                                      AppColors().dynamicThemeColor,
                                ),
                              ),
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GetBuilder<LoginPageController>(builder: (ctrl) {
                                return CustomCheckbox(
                                    size: 18.sp,
                                    value: controller.agreed,
                                    activeColor: AppColors().dynamicThemeColor,
                                    onChanged: (value) {
                                      controller.agreed = value;
                                    });
                              }),
                              const Gap(10),
                              GestureDetector(
                                onTap: () {
                                  controller.agreed = !controller.agreed;
                                  controller.update();
                                },
                                child: Text(
                                  'Remember Password',
                                  style: TextStyles.medium(14,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ),
                            ],
                          ).paddingOnly(
                            left: 10.w,
                          ),
                        ],
                      ),
                    ),
                  ).paddingSymmetric(vertical: 40.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.sp),
                    child: CommonButton(
                      onPressed: () {
                        controller.submitButtonClicked(pl);
                      },
                      widget: Text(
                        controller.selectedTab == 0
                            ? S.of(context).login
                            : S.of(context).sendOtp,
                        style: TextStyles.semiBold(20.sp,
                            fontColor: AppColors.white),
                      ),
                    ),
                  ),
                  Gap(50.sp),
                  Assets.images.orUse.svg(),
                  Gap(30.sp),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Lottie.asset('assets/animation/anm_log_in_google_bg.zip'),
                      // Assets.images.starAndLine.svg(),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              controller.onGoogleClicked(pl);
                            },
                            child: Assets.icons.google.svg(),
                          ),
                          if (Platform.isIOS) ...[
                            Gap(20.sp),
                            InkWell(
                              onTap: () async {
                                await controller.signInWithApple(pl);
                              },
                              child: Assets.icons.apple.svg(),
                            ),
                          ]
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
