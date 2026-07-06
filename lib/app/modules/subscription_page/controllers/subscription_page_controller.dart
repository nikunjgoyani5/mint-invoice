import '../../../../exports.dart';
import '../../../service/in_app_purchase_rc.dart';
import '../views/subscription_premium_bottomsheet.dart';

class SubscriptionPageController extends GetxController {
  int current = 0;

  bool isShowCloseBtn = false;

  final CarouselSliderController carouselController =
      CarouselSliderController();

  ScrollController controller = ScrollController();

  String isFreeTrial = 'Trial';
  String isMonthly = 'Monthly';
  String isSelectedFreeTrial = 'Monthly';

  List<Map<String, String>> premiumPlanFetureList = [
    {
      'label': 'Invoice',
      'plan': 'Unlimited',
    },
    {
      'label': 'Estimate',
      'plan': 'Unlimited',
    },
    {
      'label': 'Delivery Note',
      'plan': 'Unlimited',
    },
    {
      'label': 'Expenses',
      'plan': 'Unlimited',
    },
    {
      'label': 'Purchase Order',
      'plan': 'Unlimited',
    },
    {
      'label': 'Payment Out',
      'plan': 'Unlimited',
    },
    {
      'label': 'Purchase Return',
      'plan': 'Unlimited',
    },
    {
      'label': 'Purchase List',
      'plan': 'Unlimited',
    },
    {
      'label': 'POS',
      'plan': 'Unlimited',
    },
    {
      'label': 'Inventory',
      'plan': 'Unlimited',
    },
    {
      'label': 'All Report',
      'plan': 'Unlimited',
    },
  ];

  List<String> featuresList = [
    'Mint Invoice Made my invoicing easy and quick. It saves me so much time!',
    'Great tool to organize payments and send reminders. Very simple to use.',
    'User-friendly and reliable, even for non-tech users. Highly recommend it!',
    'Perfect for freelancers like me to manage invoices on the go. Keeps me organized!',
    'I find billing so smooth and stress-free with Mint Invoice. It’s a must-have!',
    'I can create invoices and track payments easily. It really saves me time!',
  ];

  alreadyPurchasedDialog() {
    Get.defaultDialog(
      radius: 20.r,
      contentPadding: EdgeInsets.zero,
      title: '',
      titlePadding: EdgeInsets.zero,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Assets.icons.alreadyPurchased.svg(
            height: 100.h,
            width: 100.w,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 35.w),
            child: Text(
              'You’ve Already Purchased This Subscription.',
              textAlign: TextAlign.center,
              style: TextStyles.bold(
                20.sp,
                fontColor: AppColors.black,
              ),
            ),
          ),
          Gap(14.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 35.w),
            child: Text(
              'Enjoy all the premium features you need with complete ease!',
              textAlign: TextAlign.center,
              style: TextStyles.medium(
                16.sp,
                fontColor: AppColors.grey929da9,
              ),
            ),
          ),
          Gap(20.h),
          Container(
            height: 60.h,
            width: Get.width,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: AppColors.transparent,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xffDAE5F0)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20.w),
                    child: Text(
                      'Plan',
                      style: TextStyles.medium(
                        16.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                  ),
                ),
                const VerticalDivider(),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20.sp),
                    child: Text(
                      (RevenueCatService.identifire ?? '')
                              .toLowerCase()
                              .contains('month')
                          ? '${RevenueCatService.planName ?? ''} (Monthly)'
                          : (RevenueCatService.identifire ?? '')
                                  .toLowerCase()
                                  .contains('year')
                              ? '${RevenueCatService.planName ?? ''} (Yearly)'
                              : RevenueCatService.planName ?? '',
                      style: TextStyles.medium(
                        14.sp,
                        fontColor: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(10.h),
          Container(
            height: 60.h,
            width: Get.width,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: AppColors.transparent,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xffDAE5F0)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20.w),
                    child: Text(
                      'Next Billing Date ',
                      style: TextStyles.medium(
                        16.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                  ),
                ),
                const VerticalDivider(),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20.sp),
                    child: Text(
                      DateFormat('dd/MM/yyyy')
                          .format(RevenueCatService.lastDate ?? DateTime.now()),
                      style: TextStyles.medium(
                        14.sp,
                        fontColor: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CommonButton(
              onPressed: () {
                Get.back();
              },
              widget: Text(
                'Cancel',
                style: TextStyles.semiBold(
                  18.sp,
                  fontColor: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  showPremiumBottomsheet() {
    Get.bottomSheet(
      const SubscriptionPremiumBottomsheet(),
      isScrollControlled: true,
    );
  }

  void scrollDown() {
    controller.animateTo(
      controller.position.maxScrollExtent,
      duration: const Duration(seconds: 4),
      curve: Curves.fastOutSlowIn,
    );
  }

  void scrollUp() {
    controller.animateTo(
      controller.position.minScrollExtent,
      duration: const Duration(seconds: 4),
      curve: Curves.fastOutSlowIn,
    );
  }

  @override
  onReady() {
    // Timer(
    //   const Duration(milliseconds: 500),
    //   () {
    //     scrollDown();
    //   },
    // );
    Timer(
      const Duration(seconds: 3),
      () {
        isShowCloseBtn = true;
        update();
      },
    );
    super.onReady();
  }

  bool isFreeSelected = true;
  bool isMonthlySelected = false;
  bool isYearlySelected = true;

  List<String> subscriptionsTopImageList = [
    Assets.images.iapTop1.path,
    Assets.images.iapTop2.path,
    Assets.images.iapTop3.path,
    Assets.images.iapTop4.path,
    Assets.images.iapTop5.path,
  ];
}
