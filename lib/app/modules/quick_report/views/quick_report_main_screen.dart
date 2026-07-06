import '../../../data/firebase_config.dart';
import '../../../theme/common_widget/common_app_dialog.dart';
import '../../../utils/animation_strings.dart';

import '../../home_page/controllers/home_page_controller.dart';

import '../../../../exports.dart';
import '../controllers/quick_report_controller.dart';

class QuickReportMainScreen extends GetView<QuickReportController> {
  const QuickReportMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        HomePageController controller = Get.find();
        controller.selectedType = Types.invoice;
        controller.selectedInvoiceFilter = InvoiceFilter.all;
        controller.update();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              HomePageController controller = Get.find();
              controller.selectedType = Types.invoice;
              controller.selectedInvoiceFilter = InvoiceFilter.all;
              controller.update();
              Get.back();
            },
          ),
          title: Text(
            'Rapid Bills',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
          actions: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Get.dialog(
                      HelpVideoDialog(
                        videoId: firebaseRemoteConfigService
                                .getYouTubeVideoId()
                                .createNewPosBill ??
                            youtubePlaceHolderId,
                        subTitleText: 'How to create a POS bills?',
                      ),
                    );
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 5.w, left: 5.w),
                    child: Lottie.asset(
                        AppAnimationJsonString.guidPlayButtonGreen,
                        height: 50.h,
                        width: 50.w),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Get.toNamed(Routes.QUICK_REPORT_HISTORY_SCREEN);
                  },
                  icon: Icon(
                    Icons.history,
                    size: 35.sp,
                  ),
                ),
              ],
            ),
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(Assets.images.imgRapidBillBgWebp.path),
                  fit: BoxFit.cover)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 180.h,
                width: Get.size.width,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    boxShadow: const [
                      BoxShadow(
                          offset: Offset(7.74, 7.74),
                          blurRadius: 19.35,
                          spreadRadius: 0,
                          color: AppColors.tileBoxShadow)
                    ],
                    borderRadius: BorderRadius.circular(11.r)),
                child: InkWell(
                  borderRadius: BorderRadius.circular(11.r),
                  onTap: () {
                    Get.toNamed(Routes.QUICK_REPORT);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        'assets/animation/anm_quick_bill_ic.json',
                        height: 60,
                        width: 60,
                      ),
                      // SizedBox(height: 60, width: 60, child: Assets.icons.icOrderQuickOrder.svg()),
                      Gap(15.h),
                      Text(
                        'Start Ordering',
                        style: TextStyle(
                            fontSize: 19.sp, fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
                ),
              ).paddingSymmetric(horizontal: 70.w),
              Gap(20.h),
              Container(
                height: 180.h,
                width: Get.size.width,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    boxShadow: const [
                      BoxShadow(
                          offset: Offset(7.74, 7.74),
                          blurRadius: 10.35,
                          spreadRadius: 0,
                          color: AppColors.tileBoxShadow)
                    ],
                    borderRadius: BorderRadius.circular(11.r)),
                child: InkWell(
                  onTap: () {
                    Get.toNamed(Routes.QUICK_REPORT_DRAFT_SCREEN);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        'assets/animation/anm_quick_draft_ic.json',
                        height: 60,
                        width: 60,
                      ),
                      // SizedBox(height: 60, width: 60, child: Assets.icons.icDraftQuickOrder.svg()),
                      Gap(15.h),
                      Text(
                        'Draft',
                        style: TextStyle(
                            fontSize: 19.sp, fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
                ),
              ).paddingSymmetric(horizontal: 70.w)
            ],
          ),
        ),
      ),
    );
  }
}
