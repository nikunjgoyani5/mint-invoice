import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../privacy_policy_page/privacy_policy_page.dart';
import '../../terms_of_use_page/terms_of_use_page.dart';
import '../controllers/secound_iap_screen_controller.dart';

class SecoundIapScreenView extends GetView<SecoundIapScreenController> {
  const SecoundIapScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(SecoundIapScreenController());
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.light,
    ));
    return Scaffold(
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Gap(10),
            Text(
              'Your journey to self-improvement starts here',
              style: TextStyles.medium(14.sp, fontColor: AppColors.blueShade2nd
                  // Default text color
                  ),
            ),
            const Gap(10),
            CommonButton(
              height: 70.h,
              onPressed: () async {
                if (controller.selectedIndex == 3) {
                  if (isFree) {
                    controller.alreadyPurchasedDialog();
                  } else {
                    if (subActive ?? false) {
                      controller.alreadyPurchasedDialog();
                    } else {
                      await RevenueCatService.purchaseSilverYearlyPlan(
                          pl, controller.page ?? 'Home');
                    }
                  }
                } else if (controller.selectedIndex == 2) {
                  if (isFree) {
                    controller.alreadyPurchasedDialog();
                  } else {
                    if (subActive ?? false) {
                      controller.alreadyPurchasedDialog();
                    } else {
                      await RevenueCatService.purchaseSilverWeeklyPlan(
                          pl, controller.page ?? 'Home');
                    }
                  }
                }
              },
              widget: Text(
                appController.iapScreenBtnName.toUpperCase(),
                style: TextStyles.semiBold(
                  26.sp,
                  fontColor: AppColors.white,
                ),
              ),
            ).paddingSymmetric(horizontal: 14.w),
            const Gap(10),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style:
                    TextStyles.medium(12.sp, fontColor: AppColors.blueShade2nd
                        // Default text color
                        ),
                children: [
                  const TextSpan(
                    text: 'By purchasing a subscription, you agree to the\n',
                  ),
                  TextSpan(
                    text: 'Terms of Service',
                    style: const TextStyle(
                      color: AppColors.green01B763, // Text color
                      decoration: TextDecoration.underline, // Underline text
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Get.to(() => const TermsOfUsePage());
                      },
                  ),
                  const TextSpan(
                    text: ' and acknowledge the ',
                  ),
                  TextSpan(
                    text: 'Privacy Policy\n',
                    style: const TextStyle(
                      color: AppColors.green01B763, // Text color
                      decoration: TextDecoration.underline, // Underline text
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Get.to(() => const PrivacyPolicyPage());
                      },
                  ),
                  const TextSpan(
                    text:
                        '. Your subscription will automatically renew / Cancel Anytime.',
                  ),
                ],
              ),
            ),
            const Gap(10),
          ],
        ),
        body: GetBuilder<SecoundIapScreenController>(builder: (controller) {
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              children: [
                Stack(
                  children: [
                    Assets.images.iapImage.image(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 45.sp, left: 20.sp),
                          child: (controller.isShowCloseIcon)
                              ? IconButton(
                                  onPressed: () async {
                                    await adService.showInterAds(() async {
                                      await controller.onCloseTap(pl);
                                    }, AdsLabel.iapBackIntrestitial);
                                  },
                                  icon: const Icon(Icons.close_rounded),
                                  color: AppColors.white.withOpacity(0.2),
                                  iconSize: 30.sp,
                                )
                              : const SizedBox.shrink(),
                        ),
                        const Spacer(),
                        Padding(
                            padding: EdgeInsets.only(top: 45.sp, left: 20.sp),
                            child: TextButton(
                                onPressed: () async {
                                  await RevenueCatService.restorePurchase(pl);
                                },
                                child: Text(
                                  'Restore \nPurchase',
                                  style: TextStyles.semiBold(14.sp,
                                      fontColor: AppColors.white),
                                  textAlign: TextAlign.center,
                                )))
                      ],
                    )
                  ],
                ),
                Gap(30.h),
                Text(
                  'Choose Your Plan',
                  style: TextStyles.bold(25.sp, fontColor: AppColors.black),
                ),
                Text(
                  'Unlock full potential with Premium',
                  style: TextStyles.semiBold(16.sp,
                      fontColor: AppColors.grey929da9),
                ),
                const Gap(15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 60),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Expanded(
                      //   child: GestureDetector(
                      //     onTap: () {
                      //       controller.selectIndex(1);
                      //     },
                      //     child: Container(
                      //       height:
                      //           controller.selectedIndex == 1 ? 185.h : 175.h,
                      //       padding: const EdgeInsets.all(5),
                      //       margin: const EdgeInsets.only(left: 5, right: 5),
                      //       decoration: BoxDecoration(
                      //         borderRadius: BorderRadius.circular(10),
                      //         border:
                      //             Border.all(color: AppColors.borderGreyD8DDE),
                      //         color: controller.selectedIndex == 1
                      //             ? AppColors.green01B763
                      //             : null,
                      //       ),
                      //       child: Column(
                      //         mainAxisAlignment: MainAxisAlignment.end,
                      //         children: [
                      //           Text(
                      //             'Basic',
                      //             style: TextStyles.semiBold(16.sp,
                      //                 fontColor: (controller.selectedIndex == 1)
                      //                     ? AppColors.white
                      //                     : AppColors.blueShade2nd),
                      //           ),
                      //           const Gap(10),
                      //           Container(
                      //             // height: double.infinity,
                      //             // width: double.infinity,
                      //             padding: const EdgeInsets.all(5),
                      //             decoration: BoxDecoration(
                      //               borderRadius: BorderRadius.circular(10),
                      //               color: controller.selectedIndex == 1
                      //                   ? AppColors.white
                      //                   : AppColors.borderGreyD8DDE
                      //                       .withOpacity(0.2),
                      //             ),
                      //             child: Column(
                      //               children: [
                      //                 Text(
                      //                   'Weekly\nJoy',
                      //                   textAlign: TextAlign.center,
                      //                   style: TextStyles.semiBold(16.sp,
                      //                       fontColor: AppColors.blueShade2nd),
                      //                 ),
                      //                 const Gap(15),
                      //                 const Divider(
                      //                   color: AppColors.borderGreyD8DDE,
                      //                   thickness: 2,
                      //                 ),
                      //                 Text(
                      //                   '₹1,299',
                      //                   style: TextStyles.semiBold(20.sp,
                      //                       fontColor: AppColors.blueShade2nd),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // ),

                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.selectIndex(2);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(left: 5, right: 5),
                            // height: 200.h,
                            height:
                                controller.selectedIndex == 2 ? 205.h : 195.h,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: controller.selectedIndex == 2
                                  ? null
                                  : Border.all(
                                      color: AppColors.borderGreyD8DDE),
                              color: controller.selectedIndex == 2
                                  ? AppColors.green01B763
                                  : null,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'Popular',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: (controller.selectedIndex == 2)
                                          ? AppColors.white
                                          : AppColors.blueShade2nd),
                                ),
                                (controller.selectedIndex == 2)
                                    ? const Gap(10)
                                    : const Gap(5),
                                Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: controller.selectedIndex == 2
                                        ? AppColors.white
                                        : AppColors.borderGreyD8DDE
                                            .withOpacity(0.2),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Gap(10.h),
                                      Text(
                                        'Weekly',
                                        textAlign: TextAlign.center,
                                        style: TextStyles.semiBold(16.sp,
                                            fontColor: AppColors.blueShade2nd),
                                      ),
                                      Gap(12.h),
                                      Text.rich(
                                        TextSpan(
                                          text:
                                              '${RevenueCatService.silverWeeklyPackage?.currencyCode ?? ''} ${double.parse(RevenueCatService.silverWeeklyPackage?.price.toStringAsFixed(2) ?? '0')}',
                                          children: <InlineSpan>[
                                            TextSpan(
                                              text: ' / Week',
                                              style: TextStyles.semiBold(
                                                12.sp,
                                                fontColor: AppColors.grey929da9,
                                              ),
                                            ),
                                          ],
                                        ),
                                        style: TextStyles.semiBold(
                                          14.sp,
                                          fontColor: AppColors.grey929da9,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      // Text(
                                      //   '3 Days Free Trial',
                                      //   style: TextStyles.semiBold(
                                      //     14.sp,
                                      //     fontColor: AppColors.grey929da9,
                                      //   ),
                                      //   textAlign: TextAlign.center,
                                      // ),
                                      Gap(15.h),
                                      const Divider(
                                        color: AppColors.borderGreyD8DDE,
                                        thickness: 1,
                                      ),
                                      Gap(10.h),
                                      Text(
                                        '${RevenueCatService.silverWeeklyPackage?.currencyCode ?? ''} ${double.parse(RevenueCatService.silverWeeklyPackage?.price.toStringAsFixed(2) ?? '0')}',
                                        style: TextStyles.semiBold(18.sp,
                                            fontColor: AppColors.blueShade2nd),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.selectIndex(3);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(left: 5, right: 5),
                            // height: 200.h,
                            height:
                                controller.selectedIndex == 3 ? 205.h : 195.h,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: controller.selectedIndex == 3
                                  ? null
                                  : Border.all(
                                      color: AppColors.borderGreyD8DDE),
                              color: controller.selectedIndex == 3
                                  ? AppColors.green01B763
                                  : null,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'Premium',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: (controller.selectedIndex == 3)
                                          ? AppColors.white
                                          : AppColors.blueShade2nd),
                                ),
                                (controller.selectedIndex == 3)
                                    ? const Gap(10)
                                    : const Gap(5),
                                Stack(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: controller.selectedIndex == 3
                                            ? AppColors.white
                                            : AppColors.borderGreyD8DDE
                                                .withOpacity(0.2),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Gap(10.h),
                                          Text(
                                            'Yearly',
                                            textAlign: TextAlign.center,
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor:
                                                    AppColors.blueShade2nd),
                                          ),
                                          Gap(12.h),
                                          (RevenueCatService.silverYearlyPackage
                                                      ?.introductoryPrice !=
                                                  null)
                                              ? Text(
                                                  '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${(double.parse(RegExp(r'\d+(\.\d+)?').firstMatch(RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString ?? '0')?.group(0) ?? '0') / 52).toStringAsFixed(2)} / Week',
                                                  style: TextStyles.semiBold(
                                                    14.sp,
                                                    fontColor:
                                                        AppColors.grey929da9,
                                                  ),
                                                )
                                              : Text(
                                                  '${RevenueCatService.silverYearlyPackage?.currencyCode ?? ''} ${((RevenueCatService.silverYearlyPackage?.price ?? 0) / 52).toStringAsFixed(2)} / Week',
                                                  style: TextStyles.semiBold(
                                                    14.sp,
                                                    fontColor:
                                                        AppColors.grey929da9,
                                                  ),
                                                ),
                                          Gap(15.h),
                                          const Divider(
                                            color: AppColors.borderGreyD8DDE,
                                            thickness: 1,
                                          ),
                                          Gap(10.h),
                                          (RevenueCatService.silverYearlyPackage
                                                      ?.introductoryPrice ==
                                                  null)
                                              ? Text(
                                                  RevenueCatService
                                                          .silverYearlyPackage
                                                          ?.priceString ??
                                                      '0',
                                                  style: TextStyles.semiBold(
                                                      18.sp,
                                                      fontColor:
                                                          AppColors.black),
                                                )
                                              : Text(
                                                  '${RevenueCatService.silverYearlyPackage?.introductoryPrice?.priceString}',
                                                  style: TextStyles.semiBold(
                                                      18.sp,
                                                      fontColor:
                                                          AppColors.black),
                                                ),
                                        ],
                                      ),
                                    ),
                                    if (RevenueCatService.silverYearlyPackage
                                            ?.introductoryPrice !=
                                        null)
                                      Positioned(
                                        bottom: 30,
                                        right: 15,
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional.bottomCenter,
                                          child: Container(
                                            height: 25.h,
                                            width: 85.w,
                                            decoration: BoxDecoration(
                                              color: AppColors.red,
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                            ),
                                            child: Align(
                                              alignment: Alignment.center,
                                              child: Text(
                                                '${(100 - double.parse((((RevenueCatService.silverYearlyPackage?.introductoryPrice?.price ?? 0) * 100) / (RevenueCatService.silverYearlyPackage?.price ?? 0)).toStringAsFixed(0))).toStringAsFixed(0)}% OFF',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor: AppColors.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(35),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 80),
                  child: Assets.images.rattingImage.image(),
                ),
              ],
            ),
          );
        }));
  }
}
