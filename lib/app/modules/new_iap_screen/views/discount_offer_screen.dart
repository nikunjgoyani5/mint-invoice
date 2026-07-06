import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../privacy_policy_page/privacy_policy_page.dart';
import '../../terms_of_use_page/terms_of_use_page.dart';
import '../controllers/new_iap_screen_controller.dart';

class DiscountOfferScreen extends StatefulWidget {
  final String page;
  const DiscountOfferScreen({super.key, required this.page});

  @override
  State<DiscountOfferScreen> createState() => _DiscountOfferScreenState();
}

class _DiscountOfferScreenState extends State<DiscountOfferScreen> {
  bool showCloseButton = false;

  closeBtnUnhide() async {
    try {
      Future.delayed(
        const Duration(seconds: 3),
        () {
          if (mounted) {
            setState(() {
              showCloseButton = true;
            });
          }
        },
      );
    } catch (e) {
      log('Error hiding close button: $e');
    }
  }

  @override
  void initState() {
    closeBtnUnhide();
    super.initState();
  }

  Widget rowText({required String content}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Assets.icons.checked.svg(height: 20.h),
        Gap(10.w),
        Text(
          content,
          style: TextStyles.semiBold(20.sp),
        ),
      ],
    ).paddingSymmetric(horizontal: 20.w);
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return Scaffold(
      appBar: AppBar(
        leading: showCloseButton
            ? IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(
                  Icons.close,
                  color: AppColors.black.withValues(alpha: 0.15),
                ))
            : null,
        title: Assets.images.mintLogoOffer.svg(height: 50.h),
        automaticallyImplyLeading: false,
      ),
      body: Stack(
        children: [
          Padding(
              padding: EdgeInsets.only(top: 20.h),
              child: Assets.images.offerBg.image()),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Gap(20.h),
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Align(
                        alignment: Alignment.topCenter,
                        child: Assets.images.offerGift.svg()),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style:
                            const TextStyle(fontSize: 30, color: Colors.black),
                        children: [
                          TextSpan(
                            text: ' Flat ',
                            style: TextStyles.bold(30.sp),
                          ),
                          TextSpan(
                            text:
                                '${(100 - double.parse((((RevenueCatService.silverYearlyPackage?.introductoryPrice?.price ?? 0) * 100) / (RevenueCatService.silverYearlyPackage?.price ?? 0)).toStringAsFixed(0))).toStringAsFixed(0)}% OFF ',
                            style: TextStyles.bold(
                              30.sp,
                              fontColor: AppColors.green,
                            ),
                          ),
                          TextSpan(
                            text: '– Limited \nTime Offer!',
                            style: TextStyles.bold(
                              30.sp,
                              fontColor: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Gap(10.h),
              Text(
                'Create professional invoices in just a few clicks with Mint Invoice! For a limited time, enjoy FLAT 50% OFF on our premium features.',
                style: TextStyles.medium(
                  18.sp,
                  fontColor: AppColors.grey929da9,
                ),
                textAlign: TextAlign.center,
              ).paddingSymmetric(horizontal: 20.w),
              Gap(20.h),
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    rowText(content: 'Generate invoices in seconds'),
                    Gap(10.h),
                    rowText(content: 'Customize with your brand'),
                    Gap(10.h),
                    rowText(content: 'Track payments easily'),
                    Gap(10.h),
                    rowText(content: 'Hassle-free & user-friendly')
                  ],
                ),
              ).paddingSymmetric(horizontal: 50.w),
              const Spacer(),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyles.bold(24, fontColor: Colors.black),
                  children: [
                    TextSpan(
                      text: "Don't miss out!  ",
                      style: TextStyles.bold(
                        24.sp,
                        fontColor: AppColors.green,
                      ),
                    ),
                    TextSpan(
                      text: 'Offer valid \nfor a short time only. ',
                      style: TextStyles.bold(
                        24.sp,
                        fontColor: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              CommonButton(
                  radius: 50.r,
                  onPressed: () async {
                    if (isFree) {
                      alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverYearlyPlan(
                            pl, widget.page);
                      }
                    }
                  },
                  widget: Text(
                    appController.offerScreenBtnName,
                    style: TextStyles.semiBold(
                      20.sp,
                      fontColor: AppColors.white,
                    ),
                  )).paddingSymmetric(horizontal: 20.w),
              Gap(5.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => const PrivacyPolicyPage());
                    },
                    child: Text(
                      'Privacy policy',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.grey929da9,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.grey929da9),
                    ),
                  ),
                  Gap(7.w),
                  Text('|',
                      style: TextStyles.semiBold(
                        16.sp,
                        fontColor: AppColors.grey929da9,
                      )),
                  Gap(7.w),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => const TermsOfUsePage());
                    },
                    child: Text(
                      'Terms of use',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.grey929da9,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.grey929da9),
                    ),
                  ),
                ],
              ),
              Gap(40.h),
            ],
          )
        ],
      ),
    );
  }
}
