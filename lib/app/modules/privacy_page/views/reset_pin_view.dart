import '../../../../exports.dart';

class ResetPinPageView extends StatefulWidget {
  const ResetPinPageView({super.key});

  @override
  State<ResetPinPageView> createState() => _ResetPinPageViewState();
}

class _ResetPinPageViewState extends State<ResetPinPageView> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  FocusNode pinFocusNode = FocusNode();
  String? newPass;
  String? cNewPass;
  RxBool nPassEntered = false.obs;
  TextEditingController controller = TextEditingController();

  changePass() {
    try {
      String pin = controller.text;
      StorageService.savePin(pin);
      appController.showToast('Password Changed Successfully');
      Get.offAllNamed(Routes.HOME_PAGE);
    } catch (e) {
      log('CHANGE PASS ERROR :: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          scrolledUnderElevation: 0,
          title: Text(
            'App Lock',
            style: TextStyles.bold(20, fontColor: AppColors.blueShade2nd),
          ),
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          )),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20.sp),
        child: CommonButton(
          onPressed: () {
            formKey.currentState!.validate();
          },
          widget: Center(
            child: Obx(() {
              return Text(
                nPassEntered.value == true ? 'Change Password' : 'Next',
                style: TextStyles.medium(
                  21.sp,
                  fontColor: AppColors.white,
                ),
              );
            }),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(15.h),
              Text(
                'Hello, ${appController.selectedBusiness?.name ?? ''}',
                style: TextStyles.medium(
                  18.sp,
                  fontColor: AppColors.grey929da9,
                ),
              ),
              Text(
                'Change Password',
                style: TextStyles.bold(
                  20.sp,
                ),
              ),
              Text(
                'Your password must be at least 4 characters',
                style: TextStyles.medium(
                  18.sp,
                  fontColor: AppColors.grey929da9,
                ),
              ),
              Gap(200.h),
              Obx(() {
                return Center(
                  child: Text(
                    nPassEntered.value == true
                        ? 'Confirm New Password'
                        : 'New Password',
                    style: TextStyles.semiBold(18.sp),
                  ),
                );
              }),
              Gap(38.h),
              Center(
                child: Form(
                  key: formKey,
                  child: Pinput(
                    onTap: () {
                      if ((nPassEntered.value == true) &&
                          (newPass != cNewPass)) {
                        controller.clear();
                      }
                    },
                    focusNode: pinFocusNode,
                    controller: controller,
                    autofocus: true,
                    validator: (val) {
                      if ((nPassEntered.value == false) &&
                          (controller.text.isEmpty)) {
                        return 'Enter New Password';
                      }
                      if ((nPassEntered.value == false) &&
                          (controller.text.length < 4)) {
                        return 'Password length must be 4 digit';
                      }
                      // if ((cPassEntered.value == false) &&
                      //     (currentPass != storedPin)) {
                      //   return 'Current Password is wrong';
                      // }
                      // if (cPassEntered.value == true &&
                      //     nPassEntered.value == false &&
                      //     controller.text.isEmpty) {
                      //   return 'Enter New Password';
                      // }
                      if (nPassEntered.value == true &&
                          controller.text.length < 4) {
                        return 'Password length must be 4 digit';
                      }
                      if ((nPassEntered.value == true) &&
                          (controller.text.isNotEmpty) &&
                          (newPass != controller.text)) {
                        return 'Password does not match';
                      }
                      return null;
                    },
                    errorTextStyle: TextStyles.semiBold(
                      18.sp,
                      fontColor: AppColors.red,
                    ),
                    onCompleted: (value) {
                      if (nPassEntered.value == false) {
                        newPass = controller.text;
                        nPassEntered.value = true;
                        controller.clear();
                        Timer(const Duration(milliseconds: 100), () {
                          pinFocusNode.requestFocus();
                        });
                      } else {
                        if (newPass == controller.text) {
                          cNewPass = controller.text;
                          changePass();
                        }
                      }
                    },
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
