import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../theme/common_widget/common_button.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingController>(builder: (controller) {
      return Scaffold(
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 20.sp, right: 20.sp, bottom: 50.h),
              child: CommonButton(
                  height: 65.h,
                  onPressed: () {
                    if (controller.currentPage < 2) {
                      controller.pageController.nextPage(
                          duration: const Duration(milliseconds: 100),
                          curve: Curves.bounceInOut);
                    } else {
                      StorageService.saveSelectedTempId(
                          controller.selectedIndex.toString());
                      StorageService.saveIsIntro(false);
                      if (subActive == true) {
                        Get.offAllNamed(Routes.HOME_PAGE);
                      } else {
                        Get.offAllNamed(Routes.FORTH_IAP_SCREEN,
                            arguments: 'Intro');
                      }
                    }
                  },
                  widget: Text(
                    (controller.currentPage == 0)
                        ? 'Continue'
                        : (controller.currentPage == 1)
                            ? 'Begin Your Transformation'
                            : 'Continue',
                    style: TextStyles.bold(20.sp, fontColor: AppColors.white),
                  )),
            )
          ],
        ),
        body: PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: controller.pageController,
          children: [
            onBoardingPage1(),
            onBoardingPage2(context),
            onBoardingPage3(context),
          ],
        ),
      );
    });
  }

  Widget onBoardingPage1() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Gap(80.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Platform.isAndroid
                ? Assets.images.mintLogoNew.image(height: 50.h)
                : ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Assets.images.mintLogoIos.image(height: 50.h)),
            Gap(10.w),
            Text(
              'Mint Invoice',
              style: TextStyles.semiBold(25.sp),
            )
          ],
        ),
        Gap(50.h),
        Text(
          'Generate Invoices in \nJust 3 Clicks!',
          style: TextStyles.bold(26.sp),
          textAlign: TextAlign.center,
        ),
        Gap(50.h),
        Assets.images.onboarding1.image(),
      ],
    );
  }

  Widget onBoardingPage2(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Gap(80.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Platform.isAndroid
                ? Assets.images.mintLogoNew.image(height: 50.h)
                : ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Assets.images.mintLogoIos.image(height: 50.h)),
            Gap(10.w),
            Text(
              'Mint Invoice',
              style: TextStyles.semiBold(25.sp),
            )
          ],
        ),
        Gap(50.h),
        Text(
          'Become the best version of \nyourself!',
          style: TextStyles.bold(26.sp),
          textAlign: TextAlign.center,
        ),
        Gap(20.h),
        Assets.images.onboarding2
            .image(height: MediaQuery.of(context).size.height * 0.60),
      ],
    );
  }

  Widget onBoardingPage3(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Gap(80.h),
        Text(
          'Select Templates That Suit\nYour Business',
          style: TextStyles.bold(26.sp),
          textAlign: TextAlign.center,
        ),
        Gap(5.h),
        Text(
          'Choose from professionally crafted\ntemplates that align with your brand.',
          style: TextStyles.light(16.sp),
          textAlign: TextAlign.center,
        ),
        Gap(50.h),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: controller.templates.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              mainAxisSpacing: 15,
              crossAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              final isSelected = controller.selectedIndex == index;
              return GestureDetector(
                onTap: () {
                  controller.selectedIndex = index;
                  controller.update();
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: isSelected
                        ? Border.all(color: Colors.green, width: 2)
                        : Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.asset(
                          controller.templates[index]['image']!,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Gap(10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isSelected)
                            const Icon(Icons.check_circle,
                                color: Colors.green, size: 18),
                          if (isSelected) const SizedBox(width: 4),
                          Text(
                            controller.templates[index]['label']!,
                            style: TextStyle(
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      Gap(10.h),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
