part of '../settings_page_view.dart';

class CraeteNewTeamPage extends GetView<SettingsPageController> {
  const CraeteNewTeamPage({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<SettingsPageController>(initState: (state) {
      FirebaseEvents.setFirebaseEvent('create_team_screen', {});
      controller.teamMemberNameFocusNode.requestFocus();
    }, builder: (controller) {
      return GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: Scaffold(
          appBar: AppBar(
            shape: const Border(
                bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: () {
                Get.back();
              },
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'New Team Member',
              style: TextStyles.semiBold(20.spMax,
                  fontColor: AppColors.blueShade2nd),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: CommonButton(
                onPressed: () {
                  if (controller.formkey.currentState!.validate()) {
                    if (controller.isUpdateMyTeam) {
                      controller.onPressedupdateTeamData(context, pl);
                    } else {
                      controller.onPressedInviteNewMember(context, pl);
                    }
                  }
                },
                widget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      (controller.isUpdateMyTeam) ? 'Update' : 'Invite',
                      style: TextStyles.semiBold(20.sp,
                          fontColor: AppColors.white),
                    ),
                    // Gap(20.h),
                    // Assets.icons.nextArrow.svg()
                  ],
                )),
          ),
          body: SingleChildScrollView(
            controller: controller.scrollController,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Form(
                key: controller.formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(10.h),
                    Text(
                      'Name',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Name',
                      controller: controller.teamMemberNameController,
                      focusNode: controller.teamMemberNameFocusNode,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Please Enter Team Member Name.';
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      inputFormatters: [appController.onlyStringTextInput],
                    ),
                    Gap(20.h),
                    Text(
                      'Email',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Email Address',
                      keyboardType: TextInputType.emailAddress,
                      controller: controller.teamMemberEmailController,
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
                      inputFormatters: [appController.emailTextInput],
                    ),
                    Gap(20.h),
                    Text(
                      'Phone Number',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonPhoneField(
                      hintText: 'Phone Number',
                      initialCountryCode: controller.countryCode,
                      controller: controller.teamMemberPhoneController,
                      autoValidateMode: AutovalidateMode.disabled,
                      onCountryChanged: (country) {
                        controller.countryCode = country.code;
                        controller.phoneCode = country.dialCode;
                        controller.maxMobileLength = country.maxLength;
                        controller.teamMemberPhoneController.clear();
                      },
                      validator: (val) {
                        if (controller.teamMemberPhoneController.text.isEmpty) {
                          return 'Please Enter Contact number.502';
                        }
                        if (val!.number.isEmpty) {
                          return 'Please Enter Contact number.';
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      inputFormatters: [appController.onlyDigitTextInput],
                    ),
                    // CommonTextField(
                    //   hintText: 'Enter Phone Number',
                    //   inputFormatters: [
                    //     FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                    //     LengthLimitingTextInputFormatter(10),
                    //   ],
                    //   keyboardType: const TextInputType.numberWithOptions(
                    //     signed: true,
                    //     decimal: true,
                    //   ),
                    //   validator: (val) {
                    //     if (val == null || val.isEmpty) {
                    //       return 'Please Enter Contact number.';
                    //     }
                    //     return null;
                    //   },
                    //   errorBorderSide: const BorderSide(color: AppColors.red),
                    //   focusedErrorBorderSide:
                    //       const BorderSide(color: AppColors.red),
                    //   controller: controller.teamMemberPhoneController,
                    // ),
                    Gap(20.h),
                    Text(
                      'Choose a Role',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Select Role',
                      controller: controller.roleController,
                      readOnly: true,
                      onTap: () {
                        appController.closeKeyboard();
                        controller.isTouchedRole = !controller.isTouchedRole;
                        controller.update();
                      },
                      validator: (p0) {
                        if (p0 == null || p0.isEmpty) {
                          return 'Please choose a role';
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                      suffixIcon: Icon(
                        controller.isTouchedRole
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: AppColors().dynamicThemeColor,
                        size: 30.h,
                      ),
                    ),
                    // InkWell(
                    //   onTap: () {
                    //     appController.closeKeyboard();
                    //     controller.isTouchedRole = !controller.isTouchedRole;
                    //     controller.update();
                    //   },
                    //   child: Container(
                    //     height: 60.h,
                    //     alignment: Alignment.center,
                    //     padding: EdgeInsets.symmetric(horizontal: 15.w),
                    //     decoration: BoxDecoration(
                    //       color: AppColors.f9f9f9,
                    //       borderRadius: BorderRadius.circular(10.r),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           controller.isSelectedRole,
                    //           style: TextStyles.semiBold(
                    //             16.sp,
                    //             fontColor: AppColors.black,
                    //           ),
                    //         ),
                    //         Icon(
                    //           controller.isTouchedRole
                    //               ? Icons.keyboard_arrow_up
                    //               : Icons.keyboard_arrow_down,
                    //           color: AppColors().dynamicThemeColor,
                    //           size: 30.h,
                    //         )
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    Gap(5.h),
                    if (controller.isTouchedRole)
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: AppColors.f9f9f9,
                            borderRadius: BorderRadius.circular(10.r)),
                        child: Column(
                          children: [
                            for (int i = 0;
                                i < controller.teamRoleList.length;
                                i++)
                              SizedBox(
                                height: 70.h,
                                child: RadioListTile(
                                  activeColor: AppColors().dynamicThemeColor,
                                  visualDensity: VisualDensity.compact,
                                  contentPadding: EdgeInsets.zero,
                                  value: controller.teamRoleList[i]['role'],
                                  groupValue: controller.isSelectedRole,
                                  onChanged: (val) {
                                    controller.isSelectedRole = val;
                                    controller.roleController.text =
                                        controller.isSelectedRole;
                                    controller.isTouchedRole = false;
                                    controller.update();
                                  },
                                  title: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        controller.teamRoleList[i]['role'],
                                        style: TextStyles.semiBold(16.sp),
                                      ),
                                      Text(
                                        controller.teamRoleList[i]
                                            ['discription'],
                                        style: TextStyles.semiBold(14.sp,
                                            fontColor: AppColors.grey929da9),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                          ],
                        ),
                      )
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
