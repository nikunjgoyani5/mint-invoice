import 'dart:io';
import '../../data/ads_service/ad_label.dart';
import '../../data/ads_service/ads_service.dart';
import '../../data/connectivity_check/connectivity.dart';
import '../../data/models/user_model.dart';
import '../../modules/business_details_page/views/business_name_create_view.dart';
import '../../modules/home_page/controllers/home_page_controller.dart';
import '../../modules/splash_page/controllers/splash_page_controller.dart';
import '../../service/in_app_purchase_rc.dart';
import '../../utils/animation_strings.dart';

import '../../../exports.dart';
import '../../utils/firebase_events.dart';
import 'common_snack_bar.dart';

class NoInternetScreen extends StatefulWidget {
  final String? page;
  const NoInternetScreen({super.key, this.page});

  @override
  State<NoInternetScreen> createState() => _NoInternetScreenState();
}

class _NoInternetScreenState extends State<NoInternetScreen>
    with TickerProviderStateMixin {
  static const clickAnimationDurationMillis = 100;
  double _scaleTransformValue = 1;
  late final AnimationController animationController;
  bool _isLoading = false; // Flag to track loading state
  late SplashPageController splashPageController;

  @override
  void initState() {
    super.initState();
    FirebaseEvents.setFirebaseEvent('no_internet_screen', {});
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: clickAnimationDurationMillis),
      lowerBound: 0.0,
      upperBound: 0.05,
    )..addListener(() {
        setState(() => _scaleTransformValue = 1 - animationController.value);
      });
    if (widget.page == 'Splash') {
      splashPageController = Get.find();
    }
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  void _shrinkButtonSize() {
    animationController.forward();
  }

  void _restoreButtonSize() {
    Future.delayed(
      const Duration(milliseconds: clickAnimationDurationMillis),
      () {
        if (animationController.isAnimating == false) {
          if (mounted) {
            animationController.reverse();
          }
        }
      },
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isLoading = true; // Show loader
    });

    // Simulating network-related actions
    if (networkConnectionServices.isNetworkConnected) {
      if (appController.selectedBusiness == null) {
        await appController.getAllBusinessInfo();
      }
      if (appController.businessClients.isEmpty) {
        await appController.getAllClientsOfCurrentBusiness();
      }
      await RevenueCatService.initRevenueCat();
      await appController.getAllBusinessInvoices();
      await appController.getAllPaymentDetails();
      await appController.getAllTax();
      appController.update();
      Get.back();
      setState(() {
        _isLoading = false;
      });
    } else {
      Future.delayed(const Duration(seconds: 2), () {
        _isLoading = false;
        setState(() {});
      });
    }
  }

  Future<void> _handleSplashRefresh() async {
    setState(() {
      _isLoading = true;
    });

    if (networkConnectionServices.isNetworkConnected) {
      try {
        FirebaseEvents.setFirebaseEvent(
            'anonymous_requested', {'deviceId': appController.deviceId ?? ''});

        // Attempt to log in as a guest
        UsersModel? res = await AuthRepository.loginWithGuest(
          deviceId: appController.deviceId ?? '',
        );

        FirebaseEvents.setFirebaseEvent('anonymous_response_success', {});

        // Store token and log it
        StorageService.storeToken(res?.data?.token ?? '');
        log('Get Token :- ${StorageService.getToken()}');

        // Save user details with type safety
        StorageService.saveEmail(res?.data?.user?.email ?? '');
        StorageService.saveWithoutIAPUsingFeatureCount(
          int.tryParse(
                  res?.data?.user?.withoutIAPUsingFeatureCounts?.toString() ??
                      '0') ??
              0,
        );
        log('Get withoutIAPUsingFeatureCounts :- ${StorageService.getWithoutIAPUsingFeatureCount()}');

        appController.user = res?.data?.user;

        // Ensure businesses are not null before accessing them
        if ((res?.data?.user?.businesses?.isNotEmpty ?? false)) {
          appController.selectedBusiness = res?.data?.user?.businesses?.first;
          appController.userBusinessList
              .addAll(res?.data?.user?.businesses ?? []);

          StorageService.saveBusinessId(
            res?.data?.user?.businesses?.first.id ?? '',
          );

          if (appController.userBusinessList.isNotEmpty) {
            StorageService.saveIsBusinessCreated(true);
            StorageService.saveSelectedBusinessName(
              res?.data?.user?.businesses?.first.name ?? '',
            );
          }

          // Initialize HomePageController if registered
          if (Get.isRegistered<HomePageController>()) {
            HomePageController homeController = Get.find();
            homeController.selectedDashboardTab = DashboardTab.invoice;
            homeController.selectedType = Types.invoice;
            homeController.selectedInvoiceFilter = InvoiceFilter.all;
            homeController.onInit();
          }

          // Handle guest user flow
          if (res?.data?.user?.role == 'guest') {
            StorageService.saveUserRole(res?.data?.user?.role ?? 'guest');
            log('Get Role :- ${StorageService.getUserRole()}');
            FirebaseEvents.setFirebaseEvent('guest_mode_home_redirect', {});

            // If business name is null, go to business name creation page
            if ((res?.data?.user?.businesses?.first.name?.isEmpty ?? true)) {
              await Get.offAll(() => const BusinessNameCreateView());
            } else {
              if (appController.isShowSplashAdAfterIAP) {
                splashPageController.navigateToFunction();
              } else {
                adService.loadSplashOpenAd(
                  AdsLabel.splashOpenApp,
                  () async {
                    splashPageController.navigateToFunction();
                  },
                  storedPin: splashPageController.storedPin,
                );
              }
            }
          } else {
            // For non-guest user
            if (appController.isShowSplashAdAfterIAP) {
              splashPageController.navigateToFunction();
            } else {
              adService.loadSplashOpenAd(
                AdsLabel.splashOpenApp,
                () async {
                  splashPageController.navigateToFunction();
                },
                storedPin: splashPageController.storedPin,
              );
            }
          }
        } else {
          // Handle case when business is not found
          if (StorageService.getIsIntro() == true &&
              !appController.onbordingAfterSplash) {
            if (appController.isShowIntroAndIAP) {
              Get.offAllNamed(Routes.INTRO_SCREEN);
            } else {
              Get.offAllNamed(Routes.HOME_PAGE);
            }
          } else {
            Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
          }
        }
      } on DioException catch (e) {
        FirebaseEvents.setFirebaseEvent('anonymous_response_failed', {});
        showSnackBar(
          title: 'Guest Login!',
          message: e.response != null
              ? e.response?.data != null
                  ? e.response?.data['message']?.toString() ??
                      'Something went wrong.'
                  : 'Something went wrong.'
              : 'Something went wrong.',
          bgColor: AppColors.red,
        );
      } catch (e) {
        log('Error: $e');
      }

      setState(() {
        _isLoading = false;
      });
    } else {
      // Handle no internet connection scenario
      Future.delayed(const Duration(seconds: 2), () {
        _isLoading = false;
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return true;
      },
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Assets.icons.logo.svg(),
                Gap(10.w),
                Text(
                  'Mint Invoice',
                  style: TextStyles.bold(30.sp),
                ),
              ],
            ),
            Gap(50.h),
            Lottie.asset(AppAnimationJsonString.noInternetAnimation,
                height: 300.h, width: 300.w),
            Gap(40.h),
            Text(
              'You are offline',
              style: TextStyles.semiBold(28.sp),
            ),
            Gap(5.h),
            Text(
              'Please check your internet connection or try again later.',
              style: TextStyles.medium(
                18.sp,
                fontColor: AppColors.grey929da9,
              ),
              textAlign: TextAlign.center,
            ).paddingSymmetric(horizontal: 25.w),
            Gap(40.h),
            _isLoading
                ? CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors().dynamicThemeColor),
                  ).paddingSymmetric(horizontal: 5.h)
                : GestureDetector(
                    onTap: () async {
                      if (!_isLoading) {
                        _shrinkButtonSize();
                        if (widget.page == 'Splash') {
                          await _handleSplashRefresh();
                        } else {
                          await _handleRefresh();
                        }
                        _restoreButtonSize();
                      }
                    },
                    onTapDown: (_) => _shrinkButtonSize(),
                    onTapCancel: _restoreButtonSize,
                    child: Transform.scale(
                      scale: _scaleTransformValue,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        height: 50.h,
                        width: 200.w,
                        decoration: BoxDecoration(
                          color: AppColors().dynamicThemeColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            'Refresh',
                            style: TextStyles.semiBold(
                              20.sp,
                              fontColor: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
