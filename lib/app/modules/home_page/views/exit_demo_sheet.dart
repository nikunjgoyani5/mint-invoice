import 'package:in_app_review/in_app_review.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../../../exports.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../settings_page/views/feedback/feedback_screen.dart';
import '../controllers/home_page_controller.dart';

class ExitDemoSheet extends StatelessWidget {
  const ExitDemoSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final HomePageController controller = Get.find();
    return Padding(
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 4.h,
        bottom: 2.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(
                Icons.close,
                size: 24.sp,
              ),
            ),
          ),
          Text(
            'Do you really want to exit the demo?',
            textAlign: TextAlign.center,
            style: TextStyles.semiBold(22.sp),
          ),
          Gap((StorageService.getRateStatus() == false)
              ? 50.h
              : (ADService.nativeAd == null ||
                      ADService.isNativeAdShowing == false)
                  ? 26.h
                  : 50.h),
          ADService.nativeAd == null || ADService.isNativeAdShowing == false
              ? (StorageService.getRateStatus() == false)
                  ? Column(
                      children: [
                        Text(
                          'RATE US',
                          style: TextStyles.semiBold(
                            20.sp,
                            fontColor: AppColors.grey929da9,
                          ),
                        ),
                        Gap(10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RatingBar(
                              onRatingChanged: (val) {
                                // controller.rating = val;

                                Get.back();
                                if (StorageService.getRateStatus() == false) {
                                  if (val < 3.0) {
                                    Get.to(() => FeedbackScreen(rating: val));
                                  } else {
                                    StorageService.saveRateStatus(true);
                                    // bool isAvailable = await inAppReview.isAvailable();
                                    // if (isAvailable) {
                                    //   await inAppReview.requestReview();
                                    // } else {
                                    final InAppReview inAppReview =
                                        InAppReview.instance;
                                    inAppReview.openStoreListing(
                                      appStoreId:
                                          Platform.isIOS ? iosId : androidId,
                                    );
                                    // }
                                  }
                                }
                              },
                              isHalfAllowed: false,
                              size: 62.sp,
                              initialRating: /*controller.rating*/ 0,
                              maxRating: 5,
                              filledIcon: Icons.star_sharp,
                              filledColor: AppColors.yellowFEAF06,
                              emptyIcon: Icons.star_border_sharp,
                              emptyColor: AppColors.grey929da9,
                            ),
                          ],
                        ),
                      ],
                    )
                  : const SizedBox.shrink()
              : SizedBox(
                  height: 240.h,
                  width: Get.width * .93,
                  child: Stack(
                    children: [
                      AdWidget(ad: ADService.nativeAd!),
                    ],
                  ),
                ),
          Gap((StorageService.getRateStatus() == false)
              ? 30.h
              : (ADService.nativeAd == null ||
                      ADService.isNativeAdShowing == false)
                  ? 0.h
                  : 40.h),
          const Divider(
            color: AppColors.webBg,
            thickness: 1,
          ),
          Gap(2.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      StorageService.storage.erase();
                      appController.getUserRole();
                      Get.offAllNamed(Routes.LOG_IN_OPTION_PAGE);
                      // controller.onDemoExitApp();
                    },
                    child: Text(
                      'Yes',
                      style: TextStyles.semiBold(
                        22.sp,
                        fontColor: AppColors.green,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                height: 60.h,
                width: 1.w,
                color: AppColors.webBg,
              ),
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Text(
                      'No',
                      style: TextStyles.semiBold(
                        22.sp,
                        fontColor: AppColors.grey929da9,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Gap(20.h),
        ],
      ),
    );
  }
}
