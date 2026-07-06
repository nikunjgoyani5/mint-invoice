import '../../../data/firebase_config.dart';
import '../../../theme/common_widget/common_app_dialog.dart';
import '../../../theme/common_widget/tutorial_video_widget.dart';
import '../../../../exports.dart';
import '../controllers/inventory_page_controller.dart';

class InventoryPageView extends GetView<InventoryPageController> {
  const InventoryPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            'Inventory',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
                child: Stack(
              children: [
                InkWell(
                  onTap: () async {
                    appController.getAllProductsOfCurrentBusiness('');
                    Get.toNamed(Routes.PRODUCT_LIST_PAGE,
                        arguments: 'Inventory');
                  },
                  child: Container(
                      width: Get.width,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                        image: AssetImage(Assets.images.invProductVector.path),
                        fit: BoxFit.cover,
                      )),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: AppColors.white,
                              child: Assets.icons.product.svg(
                                  colorFilter: ColorFilter.mode(
                                AppColors().dynamicThemeColor,
                                BlendMode.srcIn,
                              )),
                            ),
                            Gap(20.h),
                            Text(
                              'Product',
                              style: TextStyles.semiBold(20.sp,
                                  fontColor: AppColors.white),
                            )
                          ],
                        ),
                      )),
                ),
                Positioned(
                  bottom: 0,
                  child: TutorialVideoWidget(
                      bgColor: AppColors.white.withOpacity(0.25),
                      fontColor1: AppColors.white,
                      fontColor2: AppColors.white.withOpacity(0.7),
                      onTap: () {
                        Get.dialog(
                            HelpVideoDialog(
                              videoId: firebaseRemoteConfigService
                                  .getYouTubeVideoId()
                                  .createNewProduct ??
                                  youtubePlaceHolderId,
                            subTitleText: 'How to create a new product ?',
                          ),
                        );
                      },
                      text: 'How to Create Product in Mint Invoice App?'),
                )
              ],
            )),
            Expanded(
                child: Stack(
              children: [
                InkWell(
                  onTap: () async {
                    appController.getAllServicesOfCurrentBusiness();
                    Get.toNamed(Routes.SERVICE_LIST_PAGE,
                        arguments: 'Inventory');
                  },
                  child: Container(
                      width: Get.width,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                        image: AssetImage(Assets.images.serviceVector.path),
                        fit: BoxFit.cover,
                      )),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: AppColors.white,
                              radius: 40,
                              child: Assets.icons.service.svg(
                                  colorFilter: ColorFilter.mode(
                                AppColors().dynamicThemeColor,
                                BlendMode.srcIn,
                              )),
                            ),
                            Gap(20.h),
                            Text(
                              'Service',
                              style: TextStyles.semiBold(20.sp,
                                  fontColor: AppColors.white),
                            )
                          ],
                        ),
                      )),
                ),
                Positioned(
                  bottom: 0,
                  child: TutorialVideoWidget(
                      bgColor: AppColors.white.withOpacity(0.25),
                      fontColor1: AppColors.white,
                      fontColor2: AppColors.white.withOpacity(0.7),
                      onTap: () {
                        Get.dialog(
                            HelpVideoDialog(
                              videoId: firebaseRemoteConfigService
                                  .getYouTubeVideoId()
                                  .createNewService ??
                                  youtubePlaceHolderId,
                            subTitleText: 'How to create a new service ?',
                          ),
                        );
                      },
                      text: 'How to Create Service in Mint Invoice App?'),
                )
              ],
            )),
          ],
        )
        // Container(
        //   decoration: BoxDecoration(
        //       image: DecorationImage(
        //           image: AssetImage(Assets.images.imgRapidBillBgPng.path),
        //           fit: BoxFit.cover)),
        //   child: Column(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     children: [
        //       Container(
        //         height: 180.h,
        //         width: Get.size.width,
        //         decoration: BoxDecoration(
        //             color: AppColors.white,
        //             boxShadow: const [
        //               BoxShadow(
        //                   offset: Offset(7.74, 7.74),
        //                   blurRadius: 19.35,
        //                   spreadRadius: 0,
        //                   color: AppColors.tileBoxShadow)
        //             ],
        //             borderRadius: BorderRadius.circular(11.r)),
        //         child: InkWell(
        //           borderRadius: BorderRadius.circular(11.r),
        //           onTap: () {
        //             appController.getAllProductsOfCurrentBusiness('');
        //             Get.toNamed(Routes.PRODUCT_LIST_PAGE, arguments: 'Inventory');
        //           },
        //           child: Column(
        //             mainAxisAlignment: MainAxisAlignment.center,
        //             children: [
        //               Lottie.asset(
        //                 'assets/animation/anm_quick_bill_ic.json',
        //                 height: 60,
        //                 width: 60,
        //               ),
        //               // SizedBox(height: 60, width: 60, child: Assets.icons.icOrderQuickOrder.svg()),
        //               Gap(15.h),
        //               Text(
        //                 'Product',
        //                 style: TextStyles.semiBold(20.sp),
        //               )
        //             ],
        //           ),
        //         ),
        //       ).paddingSymmetric(horizontal: 70.w),
        //       Gap(20.h),
        //       Container(
        //         height: 180.h,
        //         width: Get.size.width,
        //         decoration: BoxDecoration(
        //             color: AppColors.white,
        //             boxShadow: const [
        //               BoxShadow(
        //                   offset: Offset(7.74, 7.74),
        //                   blurRadius: 10.35,
        //                   spreadRadius: 0,
        //                   color: AppColors.tileBoxShadow)
        //             ],
        //             borderRadius: BorderRadius.circular(11.r)),
        //         child: InkWell(
        //           onTap: () {
        //             appController.getAllServicesOfCurrentBusiness();
        //             Get.toNamed(Routes.SERVICE_LIST_PAGE, arguments: 'Inventory');
        //           },
        //           child: Column(
        //             mainAxisAlignment: MainAxisAlignment.center,
        //             children: [
        //               Lottie.asset(
        //                 'assets/animation/anm_quick_draft_ic.json',
        //                 height: 60,
        //                 width: 60,
        //               ),
        //               // SizedBox(height: 60, width: 60, child: Assets.icons.icDraftQuickOrder.svg()),
        //               Gap(15.h),
        //               Text(
        //                 'Service',
        //                 style: TextStyles.semiBold(20.sp),
        //               )
        //             ],
        //           ),
        //         ),
        //       ).paddingSymmetric(horizontal: 70.w)
        //     ],
        //   ),
        // ),
        );
  }
}
