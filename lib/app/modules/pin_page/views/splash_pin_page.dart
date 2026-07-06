import '../../../../exports.dart';
import '../controllers/pin_page_controller.dart';
import 'pin_number_pad.dart';

class SplashPinPage extends StatelessWidget {
  SplashPinPage({super.key});
  final PinController controller = Get.put(PinController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GetBuilder<PinController>(builder: (ctrl) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Center(
              child: Column(
                children: [
                  Gap(50.h),
                  Assets.icons.mintLock.svg(
                    height: 64.h,
                    width: 128.w,
                  ),
                  Gap(58.h),
                  Assets.icons.lockPin.svg(
                    height: 50.h,
                    width: 50.w,
                  ),
                  Gap(10.h),
                  Text(
                    'Enter Lock Screen Password',
                    style: TextStyles.semiBold(
                      16.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                  ),
                  Gap(30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 7.w),
                        width: 28.w,
                        height: 28.h,
                        decoration: BoxDecoration(
                          color: (index < controller.input.length)
                              ? (controller.storedPin.isNotEmpty &&
                                      controller.input.length == 4 &&
                                      (controller.storedPin !=
                                          controller.input))
                                  ? AppColors.redE31D40
                                  : AppColors().dynamicThemeColor
                              : Colors.grey.shade300,
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ),
                  Gap(30.h),
                  GetBuilder<PinController>(builder: (ctrl) {
                    return (controller.isSplash == true &&
                            controller.bioMetricType.isNotEmpty &&
                            StorageService.getBioMetricToUnlock() == true)
                        ? IconButton(
                            onPressed: () {
                              controller.authenticate();
                            },
                            icon: Icon(
                              (Platform.isAndroid)
                                  ? Icons.fingerprint
                                  : (controller.bioMetricType
                                          .contains(BiometricType.face))
                                      ? Icons.face
                                      : Icons.fingerprint,
                              size: 60.sp,
                              color: AppColors.blueShade2nd,
                            ),
                          )
                        : const SizedBox.shrink();
                  }),
                  SplashPinPad(),
                  TextButton(
                    onPressed: () {
                      Get.toNamed(
                        Routes.FORGOT_PASSWORD_PAGE,
                        arguments: {
                          'fromMail': true,
                          'isPinForgot': true,
                          'email': '',
                          'phoneNumber': '',
                          'country': appController.country,
                        },
                      );
                    },
                    child: Text(
                      'Forgot Password?',
                      style:
                          TextStyles.semiBold(18.sp, fontColor: AppColors.red),
                    ),
                  ),
                  Gap(10.h),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
