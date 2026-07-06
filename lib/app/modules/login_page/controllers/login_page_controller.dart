import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/user_model.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/location_bottomsheet.dart';
import '../../../utils/firebase_events.dart';
import '../../home_page/controllers/home_page_controller.dart';

class LoginPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final formKeyEmailNPasssword = GlobalKey<FormState>();
  final formKeyPhoneNumber = GlobalKey<FormState>();

  FocusNode emailFocusNode = FocusNode();

  ScrollController scrollController = ScrollController();

  final _agreed = false.obs;

  bool get agreed => _agreed.value;

  set agreed(bool value) => _agreed.value = value;

  // For Tab
  late TabController tabController;

  final _selectedTab = 0.obs;

  int get selectedTab => _selectedTab.value;

  set selectedTab(int value) => _selectedTab.value = value;

  // for data input
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();

  // for Country Pick
  // final _country = Rx<Country?>(null);
  // Country? get country => _country.value;
  // set country(Country? value) => _country.value = value;

  final _showPassword = true.obs;

  bool get showPassword => _showPassword.value;

  set showPassword(bool value) => _showPassword.value = value;

  static final GoogleSignIn _googleSignIn = GoogleSignIn();

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('Login_screen', {});
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      if (tabController.index == 0) {
        selectedTab = 0;
      } else {
        selectedTab = 1;
      }
    });
    setUserCredentials();
    phoneNumberController = TextEditingController();
    emailFocusNode.requestFocus();
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  void setUserCredentials() {
    bool isRemember = StorageService.getIsRemember();
    if (isRemember == true) {
      emailController.text = StorageService.getUserEmail();
      passwordController.text = StorageService.getUserPass();
      agreed = true;
    }
    update();
  }

  void submitButtonClicked(ProgressLoader pl) async {
    appController.closeKeyboard();
    if (selectedTab == 0) {
      if (formKeyEmailNPasssword.currentState?.validate() == true) {
        log('Email: ${emailController.text} \nPassword: ${passwordController.text}');
        FirebaseEvents.setFirebaseEvent('login_button_click', {
          'email': emailController.text,
          'password': passwordController.text,
        });
        await loginWithEmailNPasssword(pl);
      } /*else {
        if (emailController.text.isEmpty) {
          showSnackBar(
            title: 'Login!',
            message:    'Please enter your email address',bgColor : AppColors.red);
        } else {
          showSnackBar(
              title: 'Login!',
              message:    'Please enter password',bgColor : AppColors.red);

        }
      }*/
    } else {
      if (phoneNumberController.text.length >= 10 == true) {
        if (formKeyPhoneNumber.currentState?.validate() == false) return;
        log('Phone: ${phoneNumberController.text}');
        await loginWithPhoneNumberNPasssword(pl);
      } else {
        showSnackBar(
            title: 'Login!',
            message: 'Please enter your valid phone number',
            bgColor: AppColors.red);
      }
    }
  }

  // HomePageController homeController = Get.put(HomePageController());
  Future<void> loginWithEmailNPasssword(ProgressLoader pl) async {
    try {
      await pl.show();

      UsersModel? res = await AuthRepository.loginWithEmail(
        email: emailController.text,
        password: passwordController.text,
      );
      // Get.back();
      StorageService.storeToken(res?.data?.token);
      StorageService.saveEmail(res?.data?.user?.email ?? '');
      StorageService.saveUserRole(res?.data?.user?.role ?? '');
      StorageService.saveWithoutIAPUsingFeatureCount(
          res?.data?.user?.withoutIAPUsingFeatureCounts ?? 0);
      StorageService.saveSelectedBusinessName(
          res?.data?.user?.businesses?.first.name);
      log('Get withoutIAPUsingFeatureCounts :- ${StorageService.getWithoutIAPUsingFeatureCount()}');
      if (agreed) {
        StorageService.saveIsRemember(true);
        StorageService.saveUserEmail(
          emailController.text,
        );
        StorageService.saveUserPass(
          passwordController.text,
        );
      } else {
        StorageService.saveIsRemember(false);
        StorageService.saveUserEmail('');
        StorageService.saveUserPass('');
      }
      // Get.snackbar('Login!', res.message ?? 'Logged in successfully!');
      appController.user = res?.data?.user;
      if (res!.data!.user!.businesses!.isNotEmpty) {
        appController.selectedBusiness = res.data!.user!.businesses!.first;
        appController.userBusinessList.addAll(res.data!.user!.businesses!);
        StorageService.saveBusinessId(res.data!.user!.businesses!.first.id!);
        if (appController.userBusinessList.isNotEmpty) {
          StorageService.saveIsBusinessCreated(true);
        }
        await pl.hide();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find();
          homeController.selectedDashboardTab = DashboardTab.invoice;
          homeController.selectedType = Types.invoice;
          homeController.selectedInvoiceFilter = InvoiceFilter.all;
          homeController.onInit();
        }
        if (res.data?.user?.isSubscribe == true) {
          FirebaseEvents.setFirebaseEvent('login_api_home_redirect', {});
          await Get.offAllNamed(Routes.HOME_PAGE);
        } else {
          if (subActive == false) {
            FirebaseEvents.setFirebaseEvent('login_api_iap_redirect', {});
            if (appController.iapScreenIndex == 0) {
              Get.offAllNamed(
                Routes.SUBSCRIPTION_PAGE,
              );
            } else if (appController.iapScreenIndex == 1) {
              await Get.offAllNamed(Routes.NEW_IAP_SCREEN, arguments: 'Login');
            } else if (appController.iapScreenIndex == 2) {
              Get.offAllNamed(Routes.SECOUND_IAP_SCREEN, arguments: 'Login');
            } else if (appController.iapScreenIndex == 3) {
              Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Login');
            } else if (appController.iapScreenIndex == 4) {
              Get.offAllNamed(Routes.FORTH_IAP_SCREEN, arguments: 'Login');
            } else {
              Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Login');
            }
          } else {
            FirebaseEvents.setFirebaseEvent('login_api_home_redirect', {});
            await Get.offAllNamed(Routes.HOME_PAGE);
          }
        }
      } else {
        await pl.hide();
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
      await pl.hide();
      // Get.back();
      showSnackBar(
          title: 'Login!',
          message: e.response != null
              ? e.response?.data['message'] ?? 'Something went wrong.'
              : 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      log('$e');
    }
    await pl.hide();
  }

  Future<void> loginWithPhoneNumberNPasssword(ProgressLoader pl) async {
    await pl.show();
    try {
      UsersModel? res = await AuthRepository.loginWithMobile(
        phoneNumber: phoneNumberController.text,
        password: passwordController.text,
      );
      Get.back();
      StorageService.storeToken(res?.data?.token);
      showSnackBar(
        title: 'Login!',
        message: 'Logged in successfully!',
      );
      appController.user = res?.data?.user;
      await pl.hide();
      Get.offAllNamed(Routes.HOME_PAGE);
    } on DioException catch (e) {
      await pl.hide();
      // Get.back();
      showSnackBar(
          title: 'Login',
          message: e.response?.data['message'],
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      // Get.back();
      log('$e');
    }
  }

  static Future<bool> signOutFromGoogle() async {
    try {
      await FirebaseAuth.instance.signOut();
      await _googleSignIn.signOut();
      return true;
    } on Exception catch (_) {
      return false;
    }
  }

  void openLocationBottomheet() async {
    Get.bottomSheet(
      const LocationBottomsheet(),
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
    );
  }

  void onGoogleClicked(ProgressLoader pl) async {
    await pl.show();
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn(scopes: [
        'https://www.googleapis.com/auth/userinfo.profile',
        'https://www.googleapis.com/auth/userinfo.email'
      ]).signIn();

      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );
      var userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      log('userCredential :- ${userCredential.credential}');
      log('email :- ${userCredential.user?.email ?? ""}');
      log('name :- ${userCredential.user?.displayName ?? ""}');
      UsersModel? res = await AuthRepository.loginWithGoogle(
        email: userCredential.user?.email ?? '',
        name: userCredential.user?.displayName ?? 'Google User',
        tokenGoogle: userCredential.credential!.token.toString(),
        deviceId: appController.deviceId ?? '',
      );
      debugPrint('Login Data === ${res?.data}');
      try {
        if (res?.status == true) {
          StorageService.storeToken(res?.data?.token);
          StorageService.saveEmail(res?.data?.user?.email ?? '');
          StorageService.saveUserRole(res?.data?.user?.role ?? '');
          StorageService.saveSelectedBusinessName(
              res?.data?.user?.businesses?.first.name);
          StorageService.saveWithoutIAPUsingFeatureCount(
              res?.data?.user?.withoutIAPUsingFeatureCounts ?? 0);
          log('Get withoutIAPUsingFeatureCounts :- ${StorageService.getWithoutIAPUsingFeatureCount()}');
          appController.user = res?.data?.user;
          if (res!.data!.user!.businesses!.isNotEmpty) {
            appController.selectedBusiness = res.data!.user!.businesses!.first;
            log('SELECTED ID - ${appController.selectedBusiness!.id}');
            log(' RES SELECTED ID - ${res.data!.user!.businesses!.first}');
            appController.userBusinessList.addAll(res.data!.user!.businesses!);
            StorageService.saveBusinessId(
                res.data!.user!.businesses!.first.id!);
            if (appController.userBusinessList.isNotEmpty) {
              StorageService.saveIsBusinessCreated(true);
            }
            await pl.hide();
            if (Get.isRegistered<HomePageController>()) {
              HomePageController homeController = Get.find();
              homeController.selectedDashboardTab = DashboardTab.invoice;
              homeController.selectedType = Types.invoice;
              homeController.selectedInvoiceFilter = InvoiceFilter.all;
              homeController.onInit();
            }
            if (res.data?.user?.isSubscribe == true) {
              subActive = true;
              StorageService.saveSubStatus(true);
              FirebaseEvents.setFirebaseEvent(
                  'login_with_google_home_redirect', {});
              // await Get.offAllNamed(Routes.HOME_PAGE);
              if (!appController.onbordingAfterSplash) {
                if (appController.isShowIntroAndIAP) {
                  Get.offAllNamed(Routes.INTRO_SCREEN);
                } else {
                  Get.offAllNamed(Routes.HOME_PAGE);
                }
              } else {
                await Get.offAllNamed(Routes.HOME_PAGE);
              }
            } else {
              if (subActive == false) {
                if (!appController.onbordingAfterSplash) {
                  if (appController.isShowIntroAndIAP) {
                    Get.offAllNamed(Routes.INTRO_SCREEN);
                  } else {
                    Get.offAllNamed(Routes.HOME_PAGE);
                  }
                } else {
                  if (appController.iapScreenIndex == 0) {
                    Get.offAllNamed(
                      Routes.SUBSCRIPTION_PAGE,
                    );
                  } else if (appController.iapScreenIndex == 1) {
                    await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
                        arguments: 'Login');
                  } else if (appController.iapScreenIndex == 2) {
                    Get.offAllNamed(Routes.SECOUND_IAP_SCREEN,
                        arguments: 'Login');
                  } else if (appController.iapScreenIndex == 3) {
                    await Get.offAllNamed(Routes.THIRD_IAP_SCREEN,
                        arguments: 'Login');
                  } else if (appController.iapScreenIndex == 4) {
                    Get.offAllNamed(Routes.FORTH_IAP_SCREEN,
                        arguments: 'Login');
                  } else {
                    Get.offAllNamed(Routes.THIRD_IAP_SCREEN,
                        arguments: 'Login');
                  }
                }
                // if (appController.isShowNewIAP == true) {
                //   await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
                //       arguments: 'Login');
                // } else {
                //   Get.toNamed(
                //     Routes.SUBSCRIPTION_PAGE,
                //   );
                // }
              } else {
                if (!appController.onbordingAfterSplash) {
                  if (appController.isShowIntroAndIAP) {
                    Get.offAllNamed(Routes.INTRO_SCREEN);
                  } else {
                    Get.offAllNamed(Routes.HOME_PAGE);
                  }
                } else {
                  await Get.offAllNamed(Routes.HOME_PAGE);
                }
              }
            }
          } else {
            await pl.hide();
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
        } else {
          await pl.hide();
          appController.showToast(res?.message ?? '');
        }
      } catch (e) {
        await pl.hide();
        GoogleSignIn().signOut();
        log('Cache Error ${e.toString()}');
        appController.showToast(res?.message ?? '');
      }
    } catch (e) {
      await pl.hide();
      log('exception->$e');
      appController.showToast('Sign In Failed');
    }
  }

  Future<void> signInWithApple(ProgressLoader pl) async {
    try {
      await pl.show();
      final userCredential =
          await SignInWithApple.getAppleIDCredential(scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ]);

      final oauthCredential = OAuthProvider('apple.com').credential(
          accessToken: userCredential.authorizationCode,
          idToken: userCredential.identityToken);

      final authUser = await FirebaseAuth.instance
          .signInWithCredential(oauthCredential)
          .then(
        (value) async {
          log('=== Firebase Apple Login === ${oauthCredential.appleFullPersonName?.givenName ?? ''} === $value');
          if (oauthCredential.idToken != null) {
            await loginWithAppleApi(pl, oauthCredential.idToken ?? '');
          }
          // PrefService.setValue(PrefService.name, userCredential.givenName??'');
        },
      );

      log('Apple User Details === $authUser $userCredential');
      await pl.hide();
    } catch (e) {
      log('Apple Login Error :===== $e');
      await pl.hide();
    }
  }

  Future<void> loginWithAppleApi(ProgressLoader pl, String token) async {
    try {
      await pl.show();

      UsersModel? res = await AuthRepository.loginWithApple(
        token: token,
        deviceId: appController.deviceId ?? '',
      );
      // Get.back();
      StorageService.storeToken(res?.data?.token);
      StorageService.saveEmail(res?.data?.user?.email ?? '');
      StorageService.saveUserRole(res?.data?.user?.role ?? '');
      StorageService.saveWithoutIAPUsingFeatureCount(
          res?.data?.user?.withoutIAPUsingFeatureCounts ?? 0);
      log('Get withoutIAPUsingFeatureCounts :- ${StorageService.getWithoutIAPUsingFeatureCount()}');

      // Get.snackbar('Login!', res.message ?? 'Logged in successfully!');
      appController.user = res?.data?.user;
      if (res!.data!.user!.businesses!.isNotEmpty) {
        appController.selectedBusiness = res.data!.user!.businesses!.first;
        log('SELECTED ID - ${appController.selectedBusiness!.id}');
        log(' RES SELECTED ID - ${res.data!.user!.businesses!.first}');
        appController.userBusinessList.addAll(res.data!.user!.businesses!);
        StorageService.saveBusinessId(res.data!.user!.businesses!.first.id!);
        if (appController.userBusinessList.isNotEmpty) {
          StorageService.saveIsBusinessCreated(true);
          StorageService.saveSelectedBusinessName(
              res.data?.user?.businesses?.first.name);
        }
        await pl.hide();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find();
          homeController.selectedDashboardTab = DashboardTab.invoice;
          homeController.selectedType = Types.invoice;
          homeController.selectedInvoiceFilter = InvoiceFilter.all;
          homeController.onInit();
        }

        if (res.data?.user?.isSubscribe == true) {
          subActive = true;
          StorageService.saveSubStatus(true);
          FirebaseEvents.setFirebaseEvent(
              'login_with_google_home_redirect', {});
          // await Get.offAllNamed(Routes.HOME_PAGE);
          if (!appController.onbordingAfterSplash) {
            if (appController.isShowIntroAndIAP) {
              Get.offAllNamed(Routes.INTRO_SCREEN);
            } else {
              Get.offAllNamed(Routes.HOME_PAGE);
            }
          } else {
            await Get.offAllNamed(Routes.HOME_PAGE);
          }
        } else {
          if (subActive == false) {
            if (!appController.onbordingAfterSplash) {
              if (appController.isShowIntroAndIAP) {
                Get.offAllNamed(Routes.INTRO_SCREEN);
              } else {
                Get.offAllNamed(Routes.HOME_PAGE);
              }
            } else {
              if (appController.iapScreenIndex == 0) {
                Get.offAllNamed(
                  Routes.SUBSCRIPTION_PAGE,
                );
              } else if (appController.iapScreenIndex == 1) {
                await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
                    arguments: 'Login');
              } else if (appController.iapScreenIndex == 2) {
                Get.offAllNamed(Routes.SECOUND_IAP_SCREEN, arguments: 'Login');
              } else if (appController.iapScreenIndex == 3) {
                await Get.offAllNamed(Routes.THIRD_IAP_SCREEN,
                    arguments: 'Login');
              } else if (appController.iapScreenIndex == 4) {
                Get.offAllNamed(Routes.FORTH_IAP_SCREEN, arguments: 'Login');
              } else {
                Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Login');
              }
            }
            // if (appController.isShowNewIAP == true) {
            //   await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
            //       arguments: 'Login');
            // } else {
            //   Get.toNamed(
            //     Routes.SUBSCRIPTION_PAGE,
            //   );
            // }
          } else {
            if (!appController.onbordingAfterSplash) {
              if (appController.isShowIntroAndIAP) {
                Get.offAllNamed(Routes.INTRO_SCREEN);
              } else {
                Get.offAllNamed(Routes.HOME_PAGE);
              }
            } else {
              await Get.offAllNamed(Routes.HOME_PAGE);
            }
          }
        }
      } else {
        await pl.hide();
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
      await pl.hide();
      // Get.back();
      showSnackBar(
          title: 'Apple Login!',
          message: e.response?.data['message'],
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      // Get.back();
      log('$e');
    }
  }

  void onForgotPasswordPressed() {
    Get.toNamed(
      Routes.FORGOT_PASSWORD_PAGE,
      arguments: {
        'fromMail': true,
        if (selectedTab == 0) 'email': emailController.text,
        if (selectedTab == 1) 'phoneNumber': phoneNumberController.text,
        if (selectedTab == 1) 'country': appController.country,
      },
    );
  }
}
