import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/firebase_events.dart';

class BusinessNameCreateView extends StatefulWidget {
  final String? page;
  const BusinessNameCreateView({super.key, this.page});

  @override
  State<BusinessNameCreateView> createState() => _BusinessNameCreateViewState();
}

class _BusinessNameCreateViewState extends State<BusinessNameCreateView> {
  final TextEditingController businessNameController = TextEditingController();
  final FocusNode businessNameFocusNode = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> editbusinessName(ProgressLoader pl) async {
    await pl.show();
    try {
      final res = await BusinessDetailsRepository.updateBusinessDetails(
        businessId: appController.selectedBusiness!.id,
        businessName: businessNameController.text,
      );
      await appController.getAllBusinessInfo();
      StorageService.saveSelectedBusinessName(businessNameController.text);
      await pl.hide();
      if (widget.page == 'Login Option') {
        Get.offAllNamed(Routes.HOME_PAGE);
      } else {
        if (appController.isShowIntroAndIAP) {
          Get.offAllNamed(Routes.INTRO_SCREEN);
        } else {
          if (appController.isShowIAPOnSplash) {
            if (subActive == false) {
              if (appController.iapScreenIndex == 0) {
                Get.offAllNamed(
                  Routes.SUBSCRIPTION_PAGE,
                );
              } else if (appController.iapScreenIndex == 1) {
                await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
                    arguments: 'Intro');
              } else if (appController.iapScreenIndex == 2) {
                Get.offAllNamed(Routes.SECOUND_IAP_SCREEN, arguments: 'Intro');
              } else if (appController.iapScreenIndex == 3) {
                Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Intro');
              } else if (appController.iapScreenIndex == 4) {
                Get.offAllNamed(Routes.FORTH_IAP_SCREEN, arguments: 'Intro');
              } else {
                Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Intro');
              }
            }
          } else {
            Get.offAllNamed(Routes.HOME_PAGE);
          }
        }
      }
      appController.update();
      Get.back();
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
          title: 'Business',
          message: e.response?.data['message'] ?? '',
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  @override
  initState() {
    FirebaseEvents.setFirebaseEvent('Business_name_create_view', {});
    businessNameFocusNode.requestFocus();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {},
      child: GestureDetector(
        onTap: appController.closeKeyboard,
        child: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.webBg,
            ),
            floatingActionButtonAnimator:
                FloatingActionButtonAnimator.noAnimation,
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: (businessNameController.text.isNotEmpty &&
                    businessNameController.text.trim().isNotEmpty)
                ? CommonButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await editbusinessName(pl);
                      }
                    },
                    radius: 10.r,
                    widget: Text(
                      'Continue',
                      style: TextStyles.semiBold(
                        20.sp,
                        fontColor: AppColors.white,
                      ),
                    ),
                  ).paddingSymmetric(horizontal: 20.w, vertical: 20.h)
                : null,
            backgroundColor: AppColors.webBg,
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: Text(
                          'What\'s your \nbusiness name?',
                          style: TextStyles.bold(30.sp),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Gap(40.h),
                      CommonTextField(
                        suffixIcon: (businessNameController.text.isNotEmpty &&
                                businessNameController.text.trim().isNotEmpty)
                            ? IconButton(
                                onPressed: () {
                                  businessNameController.clear();
                                  setState(() {});
                                },
                                icon: Assets.icons.close.svg(),
                              )
                            : null,
                        hintText: 'Business name',
                        controller: businessNameController,
                        focusNode: businessNameFocusNode,
                        onChanged: (p0) {
                          setState(() {});
                        },
                        validator: (p0) {
                          if (p0!.isEmpty) {
                            return 'Please enter business name';
                          }
                          if (p0.trim().isEmpty) {
                            return 'Please enter valid business name';
                          }
                          return null;
                        },
                      ),
                      Gap(5.h),
                      Text('Or use your own name instead. You can change it later in setting.',
                              style: TextStyles.regular(14.sp))
                          .paddingSymmetric(horizontal: 10.w),
                    ],
                  ),
                ),
              ),
            )),
      ),
    );
  }
}
