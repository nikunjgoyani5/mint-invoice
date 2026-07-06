import 'change_password_view.dart';
import '../../../../exports.dart';
import '../controllers/privacy_page_controller.dart';

class PrivacyPageView extends GetView<PrivacyPageController> {
  const PrivacyPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PrivacyPageController>(builder: (ctrl) {
      return Scaffold(
        appBar: AppBar(
            scrolledUnderElevation: 0,
            title: Text(
              'Screen Lock',
              style: TextStyles.bold(20, fontColor: AppColors.blueShade2nd),
            ),
            leading: InkWell(
              child: Center(child: Assets.icons.backArrow.svg()),
              onTap: () {
                Get.back();
              },
            )),
        body: GetBuilder<PrivacyPageController>(builder: (ctrl) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Column(
                children: [
                  controller.storedPin != '0'
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Lock Type',
                              style: TextStyles.semiBold(
                                18.sp,
                                fontColor: AppColors.blueShade2nd,
                              ),
                            ),
                            Gap(10.h),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const ChangePasswordView());
                              },
                              child: Container(
                                height: 80.h,
                                width: Get.width,
                                padding: EdgeInsets.symmetric(horizontal: 22.w),
                                decoration: BoxDecoration(
                                  color: AppColors.f9f9f9,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'PIN',
                                          style: TextStyles.semiBold(
                                            18.sp,
                                            fontColor: AppColors.blueShade2nd,
                                          ),
                                        ),
                                        Text(
                                          'Medium-high security',
                                          style: TextStyles.medium(
                                            16.sp,
                                            fontColor: AppColors.grey929da9,
                                          ),
                                        ),
                                      ],
                                    ),

                                    CustomCupertinoSwitch(
                                      value: StorageService.getUsePinToUnlock(),
                                      onChanged: (bool value) {
                                        StorageService.saveUsePinToUnlock(
                                            value);
                                        StorageService.getUsePinToUnlock();
                                        StorageService.saveBioMetricToUnlock(
                                            false);
                                        StorageService.getBioMetricToUnlock();
                                        ctrl.update();
                                      },
                                    ),
                                    // const Icon(Icons.navigate_next),
                                  ],
                                ),
                              ),
                            ),
                            Gap(20.h),
                            if (controller.bioMetricType.isNotEmpty)
                              Text(
                                'Biometrics',
                                style: TextStyles.semiBold(
                                  18.sp,
                                  fontColor: AppColors.blueShade2nd,
                                ),
                              ),
                            Gap(10.h),
                            if (controller.bioMetricType.isNotEmpty)
                              Container(
                                height: 80.h,
                                width: Get.width,
                                padding: EdgeInsets.symmetric(horizontal: 22.w),
                                decoration: BoxDecoration(
                                  color: AppColors.f9f9f9,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      (Platform.isAndroid)
                                          ? 'Finger Print'
                                          : (controller.bioMetricType
                                                  .contains(BiometricType.face))
                                              ? 'Face'
                                              : 'Finger Print',
                                      style: TextStyles.semiBold(
                                        18.sp,
                                        fontColor: (StorageService
                                                    .getUsePinToUnlock() ==
                                                true)
                                            ? AppColors.blueShade2nd
                                            : AppColors.grey929da9,
                                      ),
                                    ),
                                    CustomCupertinoSwitch(
                                      value: StorageService
                                              .getUsePinToUnlock() &&
                                          StorageService.getBioMetricToUnlock(),
                                      onChanged: (bool value) {
                                        StorageService.saveBioMetricToUnlock(
                                            value);
                                        StorageService.getBioMetricToUnlock();
                                        ctrl.update();
                                      },
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        )
                      : InkWell(
                          onTap: () {
                            Get.toNamed(Routes.PIN_PAGE);
                          },
                          child: Container(
                            height: 55,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: AppColors.f9f9f9,
                                borderRadius: BorderRadius.circular(10.r)),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Assets.icons.lock.svg(),
                                  Gap(15.w),
                                  Text(
                                    'App Lock',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                ],
              ),
            ),
          );
        }),
      );
    });
  }

// Widget privacyTiles(
//     {required SvgGenImage leadingIcon,
//     required String title,
//     required Function onTap}) {
//   return ListTile(
//     onTap: () {
//       onTap.call();
//     },
//     leading: SizedBox(
//       height: 24,
//       width: 24.w,
//       child: leadingIcon.svg(height: 20, width: 16, fit: BoxFit.scaleDown),
//     ),
//     title: Text(
//       title,
//       style: TextStyles.medium(
//         18.sp,
//       ),
//     ),
//     trailing: Assets.icons.nextArrow.svg(),
//   );
// }
}
