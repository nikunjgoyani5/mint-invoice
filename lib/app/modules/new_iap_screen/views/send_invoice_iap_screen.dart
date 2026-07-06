import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../../../utils/firebase_events.dart';
import '../../privacy_policy_page/privacy_policy_page.dart';
import '../../terms_of_use_page/terms_of_use_page.dart';
import '../controllers/new_iap_screen_controller.dart';

class SendInvoiceIapScreen extends GetView<NewIapScreenController> {
  final String page;
  const SendInvoiceIapScreen({super.key, required this.page});
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<NewIapScreenController>(initState: (i) {
      FirebaseEvents.setFirebaseEvent('new_subscription_screen', {});
      Get.put(NewIapScreenController());
      controller.hideCloseBtnFunc();
      controller.manageIApCloseCount();
    }, builder: (ctrl) {
      return WillPopScope(
        onWillPop: () async {
          controller.onCloseTap(pl);
          return true;
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            scrolledUnderElevation: 0,
            centerTitle: false,
            backgroundColor: AppColors.white,
            leading: (controller.isShowCloseIcon)
                ? IconButton(
                    onPressed: () {
                      controller.onCloseTap(pl);
                    },
                    icon: const Icon(Icons.close_rounded),
                    color: AppColors.green.withOpacity(0.4),
                    iconSize: 26.sp,
                  )
                : const SizedBox.shrink(),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Gap(5.h),
                Text(
                  (RevenueCatService.silverWeeklyPackage?.introductoryPrice ==
                          null)
                      ? 'Your Free Trial is Off, ${RevenueCatService.silverWeeklyPackage?.currencyCode ?? ''} ${(RevenueCatService.silverWeeklyPackage?.price ?? 0).toStringAsFixed(2)}/Week'
                      : '3-Days Free Trial, then ${RevenueCatService.silverWeeklyPackage?.currencyCode ?? ''} ${(RevenueCatService.silverWeeklyPackage?.price ?? 0).toStringAsFixed(2)}/Week',
                  style: TextStyles.semiBold(
                    16.sp,
                    fontColor: AppColors.grey929da9,
                  ),
                ),
                Gap(8.h),
                (RevenueCatService.silverWeeklyPackage?.introductoryPrice ==
                        null)
                    ? const SizedBox.shrink()
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            Assets.icons.check.path,
                            height: 20.h,
                            width: 20.w,
                          ),
                          Gap(6.w),
                          Text(
                            'No Payment Now',
                            style: TextStyles.semiBold(
                              18.sp,
                              fontColor: AppColors.green,
                            ),
                          ),
                        ],
                      ),
                Gap(10.h),
                CommonButton(
                  height: 70.h,
                  onPressed: () async {
                    FirebaseEvents.setFirebaseEvent(
                        'new_subscription_continue_button_event', {});
                    if (isFree) {
                      alreadyPurchasedDialog();
                    } else {
                      if (subActive ?? false) {
                        alreadyPurchasedDialog();
                      } else {
                        await RevenueCatService.purchaseSilverWeeklyPlan(
                            pl, controller.page ?? 'Home');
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
                TextButton(
                  onPressed: () {
                    FirebaseEvents.setFirebaseEvent(
                        'new_subscription_view_plan_button_event', {});
                    controller.viewAllPlan();
                  },
                  child: Text(
                    'View All Plan',
                    style: TextStyles.semiBold(
                      20.sp,
                      fontColor: AppColors.black222222,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.black222222,
                    ),
                  ),
                ),
                // Gap(20.h),
                Text(
                  'Auto-renew, can be canceled at any time',
                  style: TextStyles.semiBold(
                    16.sp,
                    fontColor: AppColors.grey929da9,
                  ),
                ),
                Gap(4.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const TermsOfUsePage());
                      },
                      child: Text(
                        'Terms & Conditions',
                        style: TextStyles.semiBold(16.sp,
                            fontColor: AppColors.green),
                      ),
                    ),
                    Container(
                      height: 14.h,
                      width: 1.5.w,
                      color: AppColors.green,
                      margin: EdgeInsets.symmetric(horizontal: 8.w),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const PrivacyPolicyPage());
                      },
                      child: Text(
                        'Privacy Policy',
                        style: TextStyles.semiBold(16.sp,
                            fontColor: AppColors.green),
                      ),
                    ),
                  ],
                ),
                Gap(30.h),
              ],
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32.w),
                      child: Text(
                        '$page your invoice \n in a second',
                        textAlign: TextAlign.center,
                        style: TextStyles.bold(
                          30.sp,
                          fontColor: AppColors.blueShade2nd,
                        ),
                      ),
                    ),
                  ),
                  Gap(35.h),
                  Align(
                    alignment: Alignment.center,
                    child: Image.asset(
                      Assets.images.sampleInvoice.path,
                      height: MediaQuery.of(context).size.height * 0.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
