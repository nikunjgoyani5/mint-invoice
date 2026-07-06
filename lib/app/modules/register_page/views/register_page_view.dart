import '../../../../exports.dart';
import '../../../utils/firebase_events.dart';
import '../controllers/register_page_controller.dart';

class RegisterPageView extends GetView<RegisterPageController> {
  const RegisterPageView({super.key});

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
            Assets.images.authBottomImage.svg(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  S.of(context).alreadyHaveAnAccount,
                  style: TextStyles.medium(16.sp),
                ),
                Gap(4.sp),
                GestureDetector(
                  onTap: controller.loginButtonPressed,
                  child: Text(
                    S.of(context).login,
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
        body: SafeArea(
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
                      S.of(context).registerAccount,
                      style: TextStyles.bold(22.sp),
                    ),
                    Gap(4.sp),
                    Text(
                      'Hello, welcome',
                      style: TextStyles.regular(16,
                          fontColor: AppColors.grey929da9),
                    ),
                    Gap(10.sp),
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
                    // Gap(22.sp),
                  ],
                ),
              ),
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
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(10.sp),
                      CommonTextField(
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        // focusNode: controller.registerEmailFocus,
                        hintText: S.of(context).enterYourEmail,
                        onChanged: (p0) {
                          appController.user?.email = p0;
                        },
                        inputFormatters: [appController.emailTextInput],
                        validator: (p0) {
                          if (p0 == null || p0.isEmpty) {
                            return S.of(context).pleaseEnterYourEmail;
                          }
                          if (!p0.isEmail) {
                            return S.of(context).pleaseEnterAValidEmail;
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
                              child: Assets.icons.mail
                                  .svg(height: 13.sp, width: 13.sp)),
                        ),
                      ),
                      Gap(20.sp),
                      Text(
                        S.of(context).password,
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(10.sp),
                      Obx(() => CommonTextField(
                            controller: controller.passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            obscureText: controller.showPassword,
                            maxLines: 1,
                            hintText: S.of(context).password,
                            validator: (p0) {
                              if (p0 == null || p0.isEmpty) {
                                return S.of(context).pleaseEnterAPassword;
                              }
                              if (p0.length < 8) {
                                return S
                                    .of(context)
                                    .pleaseEnterAPasswordWithAtLeast8Characters;
                              }
                              if (controller.validatePassword(p0) == false) {
                                return 'Please Enter Single Character & Digit';
                              }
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
                                        : Assets.icons.visible
                                            .svg(height: 18.sp, width: 18.sp)),
                              ),
                            ),
                          )),
                      Gap(20.sp),
                      Text(
                        S.of(context).confirmPassword,
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(10.sp),
                      Obx(() => CommonTextField(
                            controller: controller.confirmPasswordController,
                            keyboardType: TextInputType.visiblePassword,
                            obscureText: controller.showConfirmPassword,
                            maxLines: 1,
                            hintText: S.of(context).confirmPassword,
                            validator: (p0) {
                              if (p0 == null || p0.isEmpty) {
                                return S
                                    .of(context)
                                    .pleaseEnterAConfirmPassword;
                              }
                              if (p0 != controller.passwordController.text) {
                                return S
                                    .of(context)
                                    .pleaseCheckYourPasswordAndConfirmPassword;
                              }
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
                                controller.showConfirmPassword =
                                    !controller.showConfirmPassword;
                              },
                              child: SizedBox(
                                height: 18.sp,
                                width: 18.sp,
                                child: Center(
                                    child: controller.showConfirmPassword
                                        ? Assets.icons.invisible
                                            .svg(height: 18.sp, width: 18.sp)
                                        : Assets.icons.visible
                                            .svg(height: 18.sp, width: 18.sp)),
                              ),
                            ),
                          )),
                      Gap(20.sp),
                    ],
                  ),
                ),
              ).paddingSymmetric(vertical: 30.h),
              Gap(15.h),
              // SizedBox(
              //   height: 400.sp,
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
              //                 style: TextStyles.semiBold(16.sp),
              //               ),
              //               Gap(10.sp),
              //               CommonTextField(
              //                 controller: controller.emailController,
              //                 keyboardType: TextInputType.emailAddress,
              //                 hintText: S.of(context).enterYourEmail,
              //                 onChanged: (p0) {
              //                   appController.user?.email = p0;
              //                 },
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
              //                 style: TextStyles.semiBold(16.sp),
              //               ),
              //               Gap(10.sp),
              //               Obx(() => CommonTextField(
              //                     controller: controller.passwordController,
              //                     keyboardType: TextInputType.visiblePassword,
              //                     obscureText: controller.showPassword,
              //                     maxLines: 1,
              //                     hintText: S.of(context).password,
              //                     validator: (p0) {
              //                       if (p0 == null || p0.isEmpty) {
              //                         return S.of(context).pleaseEnterAPassword;
              //                       }
              //                       if (p0.length < 8) {
              //                         return S
              //                             .of(context)
              //                             .pleaseEnterAPasswordWithAtLeast8Characters;
              //                       }
              //                       return null;
              //                     },
              //                     prefixIcon: SizedBox(
              //                       height: 18.sp,
              //                       width: 18.sp,
              //                       child: Center(
              //                           child: Assets.icons.lock
              //                               .svg(height: 18.sp, width: 18.sp)),
              //                     ),
              //                     suffixIcon: InkWell(
              //                       onTap: () {
              //                         controller.showPassword =
              //                             !controller.showPassword;
              //                       },
              //                       child: SizedBox(
              //                         height: 18.sp,
              //                         width: 18.sp,
              //                         child: Center(
              //                             child: controller.showPassword
              //                                 ? Assets.icons.invisible.svg(
              //                                     height: 18.sp, width: 18.sp)
              //                                 : Assets.icons.visible.svg(
              //                                     height: 18.sp, width: 18.sp)),
              //                       ),
              //                     ),
              //                   )),
              //               Gap(20.sp),
              //               Text(
              //                 S.of(context).confirmPassword,
              //                 style: TextStyles.semiBold(16.sp),
              //               ),
              //               Gap(10.sp),
              //               Obx(() => CommonTextField(
              //                     controller:
              //                         controller.confirmPasswordController,
              //                     keyboardType: TextInputType.visiblePassword,
              //                     obscureText: controller.showConfirmPassword,
              //                     maxLines: 1,
              //                     hintText: S.of(context).confirmPassword,
              //                     validator: (p0) {
              //                       if (p0 == null || p0.isEmpty) {
              //                         return S
              //                             .of(context)
              //                             .pleaseEnterAConfirmPassword;
              //                       }
              //                       if (p0 !=
              //                           controller.passwordController.text) {
              //                         return S
              //                             .of(context)
              //                             .pleaseCheckYourPasswordAndConfirmPassword;
              //                       }
              //                       return null;
              //                     },
              //                     prefixIcon: SizedBox(
              //                       height: 18.sp,
              //                       width: 18.sp,
              //                       child: Center(
              //                           child: Assets.icons.lock
              //                               .svg(height: 18.sp, width: 18.sp)),
              //                     ),
              //                     suffixIcon: InkWell(
              //                       onTap: () {
              //                         controller.showConfirmPassword =
              //                             !controller.showConfirmPassword;
              //                       },
              //                       child: SizedBox(
              //                         height: 18.sp,
              //                         width: 18.sp,
              //                         child: Center(
              //                             child: controller.showConfirmPassword
              //                                 ? Assets.icons.invisible.svg(
              //                                     height: 18.sp, width: 18.sp)
              //                                 : Assets.icons.visible.svg(
              //                                     height: 18.sp, width: 18.sp)),
              //                       ),
              //                     ),
              //                   )),
              //               Gap(20.sp),
              //               Row(
              //                 crossAxisAlignment: CrossAxisAlignment.center,
              //                 children: [
              //                   /// NEEL
              //                   CustomCheckbox(
              //                       size: 18.sp,
              //                       value: controller.agreed,
              //                       activeColor: AppColors().dynamicThemeColor,
              //                       onChanged: (value) {
              //                         controller.agreed = value;
              //                       }),

              //                   /// ORIGINAL
              //                   // Obx(() => Container(
              //                   //       margin: EdgeInsets.only(top: 5.sp),
              //                   //       height: 24.sp,
              //                   //       width: 24.sp,
              //                   //       child: Checkbox(
              //                   //         value: controller.agreed,
              //                   //         activeColor: AppColors().dynamicThemeColor,
              //                   //         onChanged: (value) {
              //                   //           controller.agreed = value ?? false;
              //                   //         },
              //                   //       ),
              //                   //     )),
              //                   const Gap(10),
              //                   Text(
              //                     'Remember Password',
              //                     style: TextStyles.bold(14,
              //                         fontColor: AppColors.grey929da9),
              //                   ),
              //                 ],
              //               )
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
              //                 style: TextStyles.semiBold(16.sp),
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
              //                             appController.update();
              //                           },
              //                         );
              //                       },
              //                       child: Container(
              //                         /// NEEL
              //                         width: 57.5.sp,
              //                         height: 57.5.sp,

              //                         /// ORIGINAL
              //                         // width: 64,
              //                         // height: 64,
              //                         decoration: BoxDecoration(
              //                           color: AppColors.f9f9f9,
              //                           borderRadius: BorderRadius.circular(10.r),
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
              //                                             appController.country
              //                                                     ?.countryCode ??
              //                                                 'IN'),
              //                                     style: const TextStyle(
              //                                         fontSize: 14),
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
              //                             FilteringTextInputFormatter.digitsOnly,
              //                             LengthLimitingTextInputFormatter(
              //                                 appController
              //                                         .country?.example.length ??
              //                                     10),
              //                           ],
              //                           onChanged: (p0) {
              //                             appController.user?.mobileNumber = p0;
              //                           },
              //                           controller:
              //                               controller.phoneNumberController,
              //                           hintText: S.of(context).phoneNumber,
              //                           prefixIcon: SizedBox(
              //                             height: 18.sp,
              //                             width: 18.sp,
              //                             child: Center(
              //                               child: Assets.icons.call
              //                                   .svg(height: 18.sp, width: 18.sp),
              //                             ),
              //                           ),
              //                         );
              //                       }),
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //               Gap(20.sp),
              //               Text(
              //                 S.of(context).password,
              //                 style: TextStyles.semiBold(16.sp),
              //               ),
              //               Gap(10.sp),
              //               Obx(() => CommonTextField(
              //                     controller: controller.passwordController,
              //                     keyboardType: TextInputType.visiblePassword,
              //                     obscureText: controller.showPassword,
              //                     maxLines: 1,
              //                     hintText: S.of(context).password,
              //                     validator: (p0) {
              //                       if (p0 == null || p0.isEmpty) {
              //                         return S.of(context).pleaseEnterAPassword;
              //                       }
              //                       if (p0.length < 8) {
              //                         return S
              //                             .of(context)
              //                             .pleaseEnterAPasswordWithAtLeast8Characters;
              //                       }
              //                       return null;
              //                     },
              //                     prefixIcon: SizedBox(
              //                       height: 18.sp,
              //                       width: 18.sp,
              //                       child: Center(
              //                           child: Assets.icons.lock
              //                               .svg(height: 18.sp, width: 18.sp)),
              //                     ),
              //                     suffixIcon: InkWell(
              //                       onTap: () {
              //                         controller.showPassword =
              //                             !controller.showPassword;
              //                       },
              //                       child: SizedBox(
              //                         height: 18.sp,
              //                         width: 18.sp,
              //                         child: Center(
              //                             child: controller.showPassword
              //                                 ? Assets.icons.invisible.svg(
              //                                     height: 18.sp, width: 18.sp)
              //                                 : Assets.icons.visible.svg(
              //                                     height: 18.sp, width: 18.sp)),
              //                       ),
              //                     ),
              //                   )),
              //               Gap(20.sp),
              //               Text(
              //                 S.of(context).confirmPassword,
              //                 style: TextStyles.semiBold(16.sp),
              //               ),
              //               Gap(10.sp),
              //               Obx(() => CommonTextField(
              //                     controller:
              //                         controller.confirmPasswordController,
              //                     keyboardType: TextInputType.visiblePassword,
              //                     obscureText: controller.showConfirmPassword,
              //                     maxLines: 1,
              //                     hintText: S.of(context).confirmPassword,
              //                     validator: (p0) {
              //                       if (p0 == null || p0.isEmpty) {
              //                         return S
              //                             .of(context)
              //                             .pleaseEnterAConfirmPassword;
              //                       }
              //                       if (p0 !=
              //                           controller.passwordController.text) {
              //                         return S
              //                             .of(context)
              //                             .pleaseCheckYourPasswordAndConfirmPassword;
              //                       }
              //                       return null;
              //                     },
              //                     prefixIcon: SizedBox(
              //                       height: 18.sp,
              //                       width: 18.sp,
              //                       child: Center(
              //                           child: Assets.icons.lock
              //                               .svg(height: 18.sp, width: 18.sp)),
              //                     ),
              //                     suffixIcon: InkWell(
              //                       onTap: () {
              //                         controller.showConfirmPassword =
              //                             !controller.showConfirmPassword;
              //                       },
              //                       child: SizedBox(
              //                         height: 18.sp,
              //                         width: 18.sp,
              //                         child: Center(
              //                             child: controller.showConfirmPassword
              //                                 ? Assets.icons.invisible.svg(
              //                                     height: 18.sp, width: 18.sp)
              //                                 : Assets.icons.visible.svg(
              //                                     height: 18.sp, width: 18.sp)),
              //                       ),
              //                     ),
              //                   )),
              //               Gap(20.sp),
              //               Row(
              //                 mainAxisSize: MainAxisSize.min,
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   /// NEEL
              //                   CustomCheckbox(
              //                       size: 18.sp,
              //                       value: controller.agreed,
              //                       activeColor: AppColors().dynamicThemeColor,
              //                       onChanged: (value) {
              //                         controller.agreed = value;
              //                       }),

              //                   /// ORIGINAL
              //                   // Obx(() => Container(
              //                   //       margin: EdgeInsets.only(top: 5.sp),
              //                   //       height: 24.sp,
              //                   //       width: 24.sp,
              //                   //       child: Checkbox(
              //                   //         value: controller.agreed,
              //                   //         activeColor: AppColors().dynamicThemeColor,
              //                   //         onChanged: (value) {
              //                   //           controller.agreed = value ?? false;
              //                   //         },
              //                   //       ),
              //                   //     )),
              //                   const Gap(10),
              //                   Text(
              //                     'Remember Password',
              //                     style: TextStyles.regular(14,
              //                         fontColor: AppColors.grey929da9),
              //                   ),
              //                 ],
              //               )
              //             ],
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: CommonButton(
                  onPressed: () {
                    controller.registerButtonClicked(pl);
                  },
                  widget: Text(
                    'Register Now',
                    style: TextStyles.semiBold(18, fontColor: AppColors.white),
                  ),
                ),
              ),
              Gap(28.sp),
              Assets.images.orUse.svg(),
              Gap(20.h),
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
                          FirebaseEvents.setFirebaseEvent(
                              'register_google_button_click', {});
                          controller.onGoogleClicked(pl);
                        },
                        child: Assets.icons.google.svg(),
                      ),
                      if (Platform.isIOS) ...[
                        Gap(20.sp),
                        InkWell(
                          onTap: () {
                            controller.signInWithApple(pl);
                          },
                          child: Assets.icons.apple.svg(),
                        ),
                      ]
                    ],
                  ),
                ],
              ),
              // Gap(46.sp),
            ],
          ),
        ),
      ),
    );
  }
}
