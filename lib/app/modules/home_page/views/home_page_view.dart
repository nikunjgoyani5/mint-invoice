import 'dart:convert';
import 'package:upgrader/upgrader.dart';
import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/all_purchase_record_model.dart';
import '../../../data/models/all_type_invoice_data_model.dart';
import '../../../data/models/delivery_note_model.dart';
import '../../../data/models/estimate_list_response_model.dart';
import '../../../data/models/expense_model.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../data/models/type_wise_data_model.dart';
import '../../../data/repositories/dashboard_repository.dart';
import '../../../data/repositories/delivery_note_repository.dart';
import '../../../data/repositories/estimate_repository.dart';
import '../../../data/repositories/expense_repository.dart';
import '../../../data/repositories/invoice_repository.dart';
import '../../../data/repositories/purchase_record_repository.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../theme/common_widget/status_label.dart';
import '../../../theme/table_calender_view/calendar_builders.dart';
import '../../../theme/table_calender_view/calendar_style.dart';
import '../../../theme/table_calender_view/days_of_week_style.dart';
import '../../../theme/table_calender_view/header_style.dart';
import '../../../theme/table_calender_view/table_calender.dart';
import '../../../theme/table_calender_view/utils.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../../utils/firebase_events.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../create_purchase_record_page/views/create_purchase_record_page_view.dart';
import '../../expense_page/controllers/expense_page_controller.dart';
import '../../expense_page/views/create_expense_page.dart';
import '../../expense_page/views/expense_action_sheet.dart';
import '../../new_iap_screen/controllers/new_iap_screen_controller.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../../quick_report_history_screen/controllers/quick_report_history_screen_controller.dart';
import '../controllers/home_page_controller.dart';
import 'action_sheet.dart';
import 'dashboard_estimate_screen.dart';
import 'dashboard_invoice_screen.dart';
import 'home_screen_more_view.dart';
part 'all_types_invoice_data.dart';
part 'bottom_nav_light_view.dart';
part 'dashboard_calender_view.dart';

class HomePageView extends GetView<HomePageController> {
  const HomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    DateTime? lastPressed;
    Get.put(HomePageController());
    Get.put(NewIapScreenController());

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (appController.isUserGuest) {
          controller.showDemoExitPopUp(context: context);
        } else {
          controller.showExitPopUp(context: context);
        }
      },
      child: GetBuilder<HomePageController>(
          initState: (state) {},
          builder: (controller) {
            return UpgradeAlert(
              barrierDismissible: false,
              showIgnore: false,
              showLater: false,
              child: Stack(
                children: [
                  Scaffold(
                    backgroundColor: AppColors.f1f4f9,
                    bottomNavigationBar: const LightBottomNavBar(),
                    appBar: appController.isUserGuest
                        ? PreferredSize(
                            preferredSize: const Size.fromHeight(65.0),
                            child: AppBar(
                              automaticallyImplyLeading: false,
                              scrolledUnderElevation: 0,
                              backgroundColor: AppColors.f1f4f9,
                              title: Column(
                                children: [
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Gap(30.w),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 8.w, vertical: 2.h),
                                        decoration: BoxDecoration(
                                          color: AppColors
                                              .green, // Highlight background color
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                        child: Text(
                                          "You're in demo mode",
                                          style: TextStyles.semiBold(
                                            18.sp,
                                            fontColor: AppColors.white,
                                          ),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          controller.onPressedCloseDemoMode(
                                              onTapYes: () {
                                            StorageService.storage.erase();
                                            appController.getUserRole();
                                            Get.offAllNamed(
                                                Routes.LOG_IN_OPTION_PAGE);
                                          });
                                        },
                                        child: const Icon(
                                          Icons.close,
                                          size: 25,
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          )
                        : AppBar(
                            automaticallyImplyLeading: false,
                            scrolledUnderElevation: 0,
                            centerTitle: false,
                            backgroundColor: AppColors.f1f4f9,
                            leading: Visibility(
                              visible: !appController.isUserGuest,
                              child: IconButton(
                                icon: Assets.icons.settings.svg(),
                                onPressed: () {
                                  log(jsonEncode(
                                      appController.selectedBusiness));
                                  Get.toNamed(Routes.SETTINGS_PAGE);
                                },
                              ),
                            ),
                            title: (controller.selectedDashboardTab ==
                                    DashboardTab.invoice)
                                ? Align(
                                    alignment: Alignment.topCenter,
                                    child: Text(
                                      'Mint Invoice',
                                      style: TextStyles.bold(28.sp),
                                    ),
                                  )
                                : (controller.selectedDashboardTab ==
                                        DashboardTab.estimate)
                                    ? Align(
                                        alignment: Alignment.topCenter,
                                        child: Text(
                                          'Mint Estimate',
                                          style: TextStyles.bold(28.sp),
                                        ),
                                      )
                                    : Align(
                                        alignment: Alignment.topCenter,
                                        child: Text(
                                          'All Features',
                                          style: TextStyles.bold(28.sp),
                                        ),
                                      ),
                            // title: Align(
                            //   alignment: Alignment.centerLeft,
                            //   child: GestureDetector(
                            //     // onTap: controller.editBusinessInfo,
                            //     child: SizedBox(
                            //         height: 50.h,
                            //         child: Row(
                            //           children: [
                            //             (appController.selectedBusiness !=
                            //                         null &&
                            //                     appController.selectedBusiness
                            //                             ?.logo ==
                            //                         null)
                            //                 ? CircleAvatar(
                            //                     radius: 17,
                            //                     backgroundColor:
                            //                         AppColors.green,
                            //                     child: Text(
                            //                       appController.getFirstLetter(
                            //                         (appController
                            //                                     .selectedBusiness
                            //                                     ?.name ??
                            //                                 'Mint Invoice')
                            //                             .substring(
                            //                                 0,
                            //                                 (appController
                            //                                                 .selectedBusiness
                            //                                                 ?.name
                            //                                                 ?.length ??
                            //                                             0) >
                            //                                         20
                            //                                     ? 20
                            //                                     : (appController
                            //                                             .selectedBusiness
                            //                                             ?.name
                            //                                             ?.length ??
                            //                                         'Mint Invoice'
                            //                                             .length)),
                            //                       ),
                            //                       style: TextStyles.bold(
                            //                         18.sp,
                            //                         fontColor: AppColors.white,
                            //                       ),
                            //                     ),
                            //                   )
                            //                 : (appController.selectedBusiness ==
                            //                             null ||
                            //                         appController
                            //                                 .selectedBusiness!
                            //                                 .logo ==
                            //                             '')
                            //                     ? CircleAvatar(
                            //                         radius: 17,
                            //                         backgroundColor:
                            //                             AppColors.green,
                            //                         child: Text(
                            //                           appController
                            //                               .getFirstLetter(
                            //                             (appController
                            //                                         .selectedBusiness
                            //                                         ?.name ??
                            //                                     'Mint Invoice')
                            //                                 .substring(
                            //                                     0,
                            //                                     (appController.selectedBusiness?.name?.length ??
                            //                                                 0) >
                            //                                             20
                            //                                         ? 20
                            //                                         : (appController
                            //                                                 .selectedBusiness
                            //                                                 ?.name
                            //                                                 ?.length ??
                            //                                             'Mint Invoice'
                            //                                                 .length)),
                            //                           ),
                            //                           style: TextStyles.bold(
                            //                             18.sp,
                            //                             fontColor:
                            //                                 AppColors.white,
                            //                           ),
                            //                         ),
                            //                       )
                            //                     : Container(
                            //                         height: 45.h,
                            //                         width: 45.w,
                            //                         decoration: BoxDecoration(
                            //                           shape: BoxShape.circle,
                            //                           image: DecorationImage(
                            //                             image: NetworkImage(
                            //                               appController
                            //                                       .selectedBusiness
                            //                                       ?.logo ??
                            //                                   '',
                            //                             ),
                            //                             fit: BoxFit.cover,
                            //                           ),
                            //                         ),
                            //                       ),
                            //             Gap(10.w),
                            //             Text(
                            //               (appController.selectedBusiness ==
                            //                           null &&
                            //                       appController.selectedBusiness
                            //                               ?.name ==
                            //                           null)
                            //                   ? 'Business Name'
                            //                   : ((appController.selectedBusiness
                            //                                   ?.name?.length ??
                            //                               0) >
                            //                           20
                            //                       ? '${appController.selectedBusiness?.name?.substring(0, 20) ?? ''}...'
                            //                       : appController
                            //                               .selectedBusiness
                            //                               ?.name ??
                            //                           ''),
                            //               style: TextStyles.bold(20.sp),
                            //               maxLines: 1,
                            //               overflow: TextOverflow.ellipsis,
                            //             ),
                            //           ],
                            //         )),
                            //   ),
                            // ),
                            actions: [
                              Visibility(
                                visible: !appController.isUserGuest,
                                child: GetBuilder<HomePageController>(
                                    builder: (ctrl) {
                                  if (StorageService.getSubStatus() == false) {
                                    return GestureDetector(
                                      onTap: () async {
                                        FirebaseEvents.setFirebaseEvent(
                                            'home_top_IAP_button_event', {});
                                        if (appController.iapScreenIndex == 0) {
                                          Get.toNamed(
                                            Routes.SUBSCRIPTION_PAGE,
                                          );
                                        } else if (appController
                                                .iapScreenIndex ==
                                            1) {
                                          Get.delete<NewIapScreenController>();
                                          await Get.toNamed(
                                              Routes.NEW_IAP_SCREEN,
                                              arguments: 'Home');
                                        } else if (appController
                                                .iapScreenIndex ==
                                            2) {
                                          Get.toNamed(Routes.SECOUND_IAP_SCREEN,
                                              arguments: 'Home');
                                        } else if (appController
                                                .iapScreenIndex ==
                                            3) {
                                          Get.toNamed(Routes.THIRD_IAP_SCREEN,
                                              arguments: 'Home');
                                        } else if (appController
                                                .iapScreenIndex ==
                                            4) {
                                          Get.toNamed(Routes.FORTH_IAP_SCREEN,
                                              arguments: 'Home');
                                        } else {
                                          Get.toNamed(Routes.THIRD_IAP_SCREEN,
                                              arguments: 'Home');
                                        }
                                      },
                                      child: Image.asset(
                                        'assets/animation/dimound_animation.gif',
                                        height: 35.h,
                                        width: 35.w,
                                      ),
                                    );
                                  } else {
                                    return Gap(50.w);
                                  }
                                }),
                              ),
                              Gap(20.w)
                            ],
                          ),
                    floatingActionButton: ((controller.selectedDashboardTab ==
                                    DashboardTab.invoice ||
                                controller.selectedDashboardTab ==
                                    DashboardTab.estimate) &&
                            controller.isPanelOpen == false)
                        ? Align(
                            alignment: Alignment.bottomCenter,
                            child: CommonButton(
                                onPressed: controller.onCreateInvoicePressed,
                                radius: 25.r,
                                height: 60.h,
                                widget: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: AppColors.white,
                                      size: 28.sp,
                                    ),
                                    Gap(5.w),
                                    Text(
                                      'Create ${(controller.selectedDashboardTab == DashboardTab.invoice) ? 'Invoice' : 'Estimate'}',
                                      style: TextStyles.semiBold(22.sp,
                                          fontColor: AppColors.white),
                                    ),
                                  ],
                                )).paddingSymmetric(horizontal: 40.w),
                          )
                        : const SizedBox.shrink(),
                    floatingActionButtonLocation:
                        FloatingActionButtonLocation.centerFloat,
                    body: (controller.selectedDashboardTab ==
                            DashboardTab.invoice)
                        ? const DashboardInvoiceScreen()
                        : (controller.selectedDashboardTab ==
                                DashboardTab.estimate)
                            ? const DashboardEstimateScreen()
                            : const HomeScreenMoreView(),
                  ),
                  // if (StorageService.getSubStatus() == false &&
                  //     RevenueCatService
                  //             .silverYearlyPackage?.introductoryPrice !=
                  //         null)
                  //   Positioned(
                  //     bottom: 130.h,
                  //     left: 5.w,
                  //     child: GetBuilder<NewIapScreenController>(
                  //         builder: (controller) {
                  //       return (!controller.isShowGift &&
                  //                   controller.minutes == 0 &&
                  //                   controller.seconds == 0 ||
                  //               appController.isUserGuest)
                  //           ? const SizedBox.shrink()
                  //           : Stack(
                  //               children: [
                  //                 Column(
                  //                   children: [
                  //                     Gap(10.h),
                  //                     GestureDetector(
                  //                       onTap: () {
                  //                         if (RevenueCatService
                  //                                 .silverYearlyPackage
                  //                                 ?.introductoryPrice !=
                  //                             null) {
                  //                           if (appController.iapScreenIndex ==
                  //                                   0 ||
                  //                               appController.iapScreenIndex ==
                  //                                   1) {
                  //                             Get.dialog(
                  //                                 controller.offerDialog(pl));
                  //                           } else if (appController
                  //                                   .iapScreenIndex ==
                  //                               2) {
                  //                             Get.dialog(controller
                  //                                 .newOfferDialog(pl));
                  //                           }
                  //                         }
                  //                         controller.update();
                  //                       },
                  //                       child: Lottie.asset(
                  //                         AppAnimationJsonString.giftAnimation,
                  //                       ),
                  //                     ),
                  //                     Gap(10.h),
                  //                   ],
                  //                 ),
                  //                 Positioned(
                  //                   bottom: 0,
                  //                   left: 0,
                  //                   right: 0,
                  //                   child: Align(
                  //                     alignment: Alignment.bottomCenter,
                  //                     child: Text(
                  //                       "${controller.minutes.toString().padLeft(2, '0')}:${controller.seconds.toString().padRight(2, '0')}",
                  //                       style: TextStyles.semiBold(14.sp,
                  //                           decoration: TextDecoration.none),
                  //                     ),
                  //                   ),
                  //                 ),
                  //                 GestureDetector(
                  //                   onTap: () async {
                  //                     await adService.showInterAds(() {
                  //                       controller.hideGiftBox();
                  //                       controller.update();
                  //                     }, AdsLabel.homeIntrestitial);
                  //                   },
                  //                   child: Container(
                  //                     height: 25.h,
                  //                     width: 25.w,
                  //                     alignment: Alignment.center,
                  //                     decoration: const BoxDecoration(
                  //                       color: AppColors.white,
                  //                       shape: BoxShape.circle,
                  //                     ),
                  //                     child: const Align(
                  //                       alignment: Alignment.center,
                  //                       child: Icon(
                  //                         Icons.close_rounded,
                  //                         size: 12,
                  //                       ),
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ],
                  //             );
                  //     }),
                  //   )
                ],
              ),
            );
          }),
    );
  }
}
