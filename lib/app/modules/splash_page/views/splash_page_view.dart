import '../../../../exports.dart';
import '../controllers/splash_page_controller.dart';

class SplashPageView extends GetView<SplashPageController> {
  const SplashPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashPageController>(initState: (state) {
      if (appController.isUserGuest) {
        StorageService.storage.erase();
        appController.getUserRole();
      }
    }, builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        // Cristmas Splash
        floatingActionButton: const LinearProgressIndicator(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(30.r),
                  child: Image.asset(
                      Platform.isIOS
                          ? Assets.images.mintLogoIos.path
                          : Assets.images.mintLogoPng.path,
                      width: 150.w)),
            ),
            Gap(15.h),
            Text(
              'Mint Invoice',
              style: TextStyles.bold(
                35.sp,
                fontColor: AppColors.black,
              ),
            ),
          ],
        ),
        // Animated Splash
        // body: SizedBox(
        //     height: Get.size.height,
        //     child: Lottie.asset('assets/animation/anm_splash_screen2.json',
        //         repeat: false, fit: BoxFit.fill)),
      );
    });
  }
}
